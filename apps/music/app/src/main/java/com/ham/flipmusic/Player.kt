package com.ham.flipmusic

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.Bitmap
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.media.MediaMetadata
import android.media.MediaPlayer
import android.media.session.MediaSession
import android.media.session.PlaybackState
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.os.SystemClock
import android.util.Log
import android.view.KeyEvent
import android.widget.Toast
import java.util.concurrent.Executors

enum class Repeat(val label: String) { OFF("Off"), ALL("All"), ONE("One") }

enum class HeadsetAction { TOGGLE, NEXT, PREVIOUS, NONE }

/** Musicolet's headset clicks. From the fourth click on, each click skips forward instead. */
fun headsetAction(clicks: Int) = when (clicks) {
    1 -> HeadsetAction.TOGGLE
    2 -> HeadsetAction.NEXT
    3 -> HeadsetAction.PREVIOUS
    else -> HeadsetAction.NONE
}

/** The new level if a broadcast says the music volume really moved, else null. */
fun movedMusicVolume(stream: Int, before: Int, now: Int) = now.takeIf { stream == AudioManager.STREAM_MUSIC && it >= 0 && it != before }

/** Only turning music down to 0 pauses it, so a song can still be started while silent. */
fun volumePauses(stream: Int, before: Int, now: Int) = stream == AudioManager.STREAM_MUSIC && before > 0 && now == 0

fun volumeResumes(stream: Int, before: Int, now: Int) = stream == AudioManager.STREAM_MUSIC && before == 0 && now > 0

// Android sends this for every volume change but leaves its names out of the public API.
const val VOLUME_CHANGED = "android.media.VOLUME_CHANGED_ACTION"

/** Plays the current queue. Main thread only. */
class Player(private val app: App) {
    var book = app.store.loadQueues()
        private set
    val queue get() = book.current
    val track get() = app.library.find(queue?.current)
    var playing = false
        private set
    var repeat = app.store.repeat
        set(v) { field = v; app.store.repeat = v; changed() }
    var art: Bitmap? = null
        private set

    var onScreen: (() -> Unit)? = null
    var onService: (() -> Unit)? = null
    var onOuterScreen: (() -> Unit)? = null

    private val main = Handler(Looper.getMainLooper())
    private val audio = app.getSystemService(Context.AUDIO_SERVICE) as AudioManager
    private var media: MediaPlayer? = null
    private var prepared = false
    private var loaded: Track? = null
    private val listened = ListenTimer()
    private var hasFocus = false
    private var resumeOnFocus = false
    private var resumeOnVolume = false
    private var failures = 0
    @Volatile private var artFor: String? = null
    private val covers = ArtCache(app)
    private val artThread = Executors.newSingleThreadExecutor()
    private var clicks = 0

    private val attributes = AudioAttributes.Builder()
        .setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_MUSIC).build()

    private val focus = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN).setAudioAttributes(attributes)
        .setOnAudioFocusChangeListener({ change ->
            when (change) {
                AudioManager.AUDIOFOCUS_LOSS -> { hasFocus = false; pause() }
                // Calls and alarms: pick up again afterwards. Short beeps are ducked by the system.
                AudioManager.AUDIOFOCUS_LOSS_TRANSIENT -> {
                    hasFocus = false
                    if (playing) { pause(); resumeOnFocus = true }
                }
                AudioManager.AUDIOFOCUS_GAIN -> { hasFocus = true; if (resumeOnFocus) play() }
            }
        }, main).build()

    private val unplugged = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) = pause()
    }

    private val volumeChanged = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            val stream = intent.getIntExtra("android.media.EXTRA_VOLUME_STREAM_TYPE", -1)
            val before = intent.getIntExtra("android.media.EXTRA_PREV_VOLUME_STREAM_VALUE", -1)
            val now = intent.getIntExtra("android.media.EXTRA_VOLUME_STREAM_VALUE", -1)
            if (!app.store.pauseAtZeroVolume) return
            if (playing && volumePauses(stream, before, now)) { pause(); resumeOnVolume = true }
            // Without focus a call or another app has the sound, so stay quiet.
            else if (resumeOnVolume && hasFocus && volumeResumes(stream, before, now)) play()
        }
    }

    val session = MediaSession(app, "FlipMusic")

    private val saveTick = object : Runnable {
        override fun run() { savePosition(); countPlay(); onOuterScreen?.invoke(); main.postDelayed(this, 10_000) }
    }
    private val finishClicks = Runnable {
        val action = headsetAction(clicks)
        clicks = 0
        when (action) {
            HeadsetAction.TOGGLE -> toggle()
            HeadsetAction.NEXT -> next()
            HeadsetAction.PREVIOUS -> previous()
            HeadsetAction.NONE -> {}
        }
    }

    init {
        val receiver = ComponentName(app, MediaButtonReceiver::class.java)
        session.setMediaButtonReceiver(PendingIntent.getBroadcast(
            app, 0, Intent(Intent.ACTION_MEDIA_BUTTON).setComponent(receiver),
            if (android.os.Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0))
        session.setCallback(object : MediaSession.Callback() {
            override fun onMediaButtonEvent(intent: Intent): Boolean {
                @Suppress("DEPRECATION")
                val event = intent.getParcelableExtra<KeyEvent>(Intent.EXTRA_KEY_EVENT) ?: return false
                return mediaKey(event)
            }
            override fun onPlay() = play()
            override fun onPause() = pause()
            override fun onStop() = pause()
            override fun onSkipToNext() = next()
            override fun onSkipToPrevious() = previous()
            override fun onSeekTo(pos: Long) = seekTo(pos.toInt())
        }, main)
        app.registerReceiver(unplugged, IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY))
        app.registerReceiver(volumeChanged, IntentFilter(VOLUME_CHANGED))
    }

    val durationMs get() = if (prepared) media!!.duration else track?.durationMs ?: 0
    val positionMs get() = if (prepared) media!!.currentPosition else queue?.positionMs ?: 0

    /** Starts [songs] at [start], reusing the queue made from the same place if there is one. */
    fun open(source: String, name: String, songs: List<Track>, start: Int, shuffle: Boolean = false) {
        if (songs.isEmpty()) return
        savePosition()
        val before = queue
        val songBefore = before?.current
        val q = book.open(source, name, songs.map { it.path }, start)
        if (shuffle) { q.setShuffle(false); q.jumpTo(songs.indices.random()); q.setShuffle(true) }
        // Reselecting the song that's already loaded keeps it going, like an iPod.
        if (shuffle || q !== before || q.current != songBefore) unload()
        app.store.saveQueues(book)
        play()
    }

    fun switchTo(q: PlayQueue) {
        if (q !== queue) {
            savePosition()
            unload()
            book.select(q)
            app.store.saveQueues(book)
        }
        play()
    }

    fun removeQueue(q: PlayQueue) {
        val wasCurrent = q === queue
        if (wasCurrent) { pause(); unload() }
        book.queues.remove(q)
        app.store.saveQueues(book)
        if (wasCurrent && queue == null) app.stopService(Intent(app, PlayerService::class.java))
        changed()
    }

    fun replaceQueues(restored: QueueBook) {
        pause()
        unload()
        book = restored
        app.store.saveQueues(book)
        if (queue == null) app.stopService(Intent(app, PlayerService::class.java))
        repeat = app.store.repeat
    }

    fun removeSongs(q: PlayQueue, positions: Collection<Int>) {
        val removedCurrent = q.removeAll(positions)
        if (q.songs.isEmpty()) return removeQueue(q)
        if (removedCurrent && q === queue) {
            val resume = playing
            unload()
            if (resume) play()
        }
        app.store.saveQueues(book)
        changed()
    }

    /** Call after adding songs to a queue. */
    fun edited() { app.store.saveQueues(book); changed() }

    fun toggle() = if (playing) pause() else play()

    fun play() {
        resumeOnFocus = false
        resumeOnVolume = false
        if (queue == null) return
        if (!hasFocus) {
            hasFocus = audio.requestAudioFocus(focus) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED
            if (!hasFocus) return
        }
        playing = true
        failures = 0
        session.isActive = true
        app.startForegroundService(Intent(app, PlayerService::class.java))
        main.removeCallbacks(saveTick)
        main.postDelayed(saveTick, 10_000)
        if (prepared) startMedia() else if (media == null) app.whenReady { load() }
        changed()
    }

    fun pause() {
        resumeOnFocus = false
        resumeOnVolume = false
        if (!playing) return
        playing = false
        if (prepared) media!!.pause()
        countPlay()
        listened.stop(SystemClock.elapsedRealtime())
        main.removeCallbacks(saveTick)
        savePosition()
        changed()
    }

    fun next() = skip(1)

    fun previous() { if (positionMs > 3000) seekTo(0) else skip(-1) }

    fun jumpTo(index: Int) {
        queue?.jumpTo(index)
        reload()
        play()
    }

    private fun skip(step: Int) {
        val q = queue ?: return
        q.move(step)
        reload()
    }

    /** Loads the newly chosen song, playing it only if music was already playing. */
    private fun reload() {
        resumeOnVolume = false
        unload()
        queue?.let { app.store.savePosition(it) }
        if (playing) app.whenReady { load() }
        changed()
    }

    fun seekTo(ms: Int) {
        val q = queue ?: return
        q.positionMs = ms.coerceIn(0, maxOf(0, durationMs - 500))
        if (prepared) media!!.seekTo(q.positionMs)
        changed()
    }

    fun seekBy(ms: Int) = seekTo(positionMs + ms)

    fun setShuffle(on: Boolean) {
        queue?.setShuffle(on)
        app.store.saveQueues(book)
        changed()
    }

    fun mediaKey(event: KeyEvent): Boolean {
        val first = event.action == KeyEvent.ACTION_DOWN && event.repeatCount == 0
        when (event.keyCode) {
            KeyEvent.KEYCODE_HEADSETHOOK, KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE -> if (first) {
                clicks++
                if (clicks > 3) seekBy(10_000)
                main.removeCallbacks(finishClicks)
                main.postDelayed(finishClicks, 450)
            }
            KeyEvent.KEYCODE_MEDIA_PLAY -> if (first) play()
            KeyEvent.KEYCODE_MEDIA_PAUSE, KeyEvent.KEYCODE_MEDIA_STOP -> if (first) pause()
            KeyEvent.KEYCODE_MEDIA_NEXT -> if (first) next()
            KeyEvent.KEYCODE_MEDIA_PREVIOUS -> if (first) previous()
            else -> return false
        }
        return true
    }

    private fun load() {
        // A pause or skip may have landed while the library was loading.
        if (!playing || media != null) return
        val t = track ?: return failed("Can't find this song")
        val mp = MediaPlayer()
        media = mp
        loaded = t
        mp.setAudioAttributes(attributes)
        mp.setWakeMode(app, PowerManager.PARTIAL_WAKE_LOCK)
        mp.setOnPreparedListener {
            if (media !== mp) return@setOnPreparedListener
            prepared = true
            failures = 0
            val at = queue?.positionMs ?: 0
            if (at > 0) mp.seekTo(at)
            if (playing) startMedia()
            changed()
        }
        mp.setOnCompletionListener { if (media === mp && prepared) finished() }
        mp.setOnErrorListener { _, what, extra ->
            Log.w("FlipMusic", "Playback error $what/$extra")
            if (media === mp) failed("Can't play ${t.title}")
            true
        }
        try {
            mp.setDataSource(app, t.uri)
            mp.prepareAsync()
        } catch (e: Exception) {
            Log.w("FlipMusic", "Couldn't open song", e)
            failed("Can't play ${t.title}")
        }
    }

    private fun finished() {
        val q = queue ?: return
        if (repeat == Repeat.ONE) {
            countPlay()
            listened.reset()
            q.positionMs = 0
            media!!.seekTo(0)
            startMedia()
            return changed()
        }
        val more = q.move(1)
        if (!more && repeat == Repeat.OFF) pauseAtStart() else reload()
    }

    private fun pauseAtStart() {
        unload()
        pause()
    }

    /** Skips a missing or broken song, giving up once the whole queue has failed. */
    private fun failed(message: String) {
        Toast.makeText(app, message, Toast.LENGTH_SHORT).show()
        val q = queue ?: return
        failures++
        unload()
        if (failures >= q.songs.size || failures >= 10) { q.move(1); return pause() }
        q.move(1)
        main.post { load() }
        changed()
    }

    private fun startMedia() {
        media!!.start()
        listened.start(SystemClock.elapsedRealtime())
    }

    /** Uses the loaded song, because the queue may already have moved on. */
    private fun countPlay() {
        val t = loaded ?: return
        if (!listened.justCounted(SystemClock.elapsedRealtime(), t.durationMs)) return
        app.plays.add(t.path, System.currentTimeMillis())
        app.store.savePlays(app.plays)
    }

    private fun unload() {
        countPlay()
        listened.reset()
        loaded = null
        prepared = false
        media?.release()
        media = null
    }

    fun savePosition() {
        val q = queue ?: return
        if (prepared) q.positionMs = media!!.currentPosition
        app.store.savePosition(q)
    }

    fun changed() {
        loadArt()
        updateSession()
        onScreen?.invoke()
        onService?.invoke()
        onOuterScreen?.invoke()
    }

    private fun updateSession() {
        val t = track
        session.setPlaybackState(PlaybackState.Builder()
            .setActions(PlaybackState.ACTION_PLAY or PlaybackState.ACTION_PAUSE or PlaybackState.ACTION_PLAY_PAUSE or
                PlaybackState.ACTION_SKIP_TO_NEXT or PlaybackState.ACTION_SKIP_TO_PREVIOUS or PlaybackState.ACTION_SEEK_TO)
            .setState(if (playing) PlaybackState.STATE_PLAYING else PlaybackState.STATE_PAUSED, positionMs.toLong(), if (playing) 1f else 0f)
            .build())
        session.setMetadata(MediaMetadata.Builder()
            .putString(MediaMetadata.METADATA_KEY_TITLE, t?.title)
            .putString(MediaMetadata.METADATA_KEY_ARTIST, t?.artist)
            .putString(MediaMetadata.METADATA_KEY_ALBUM, t?.album)
            .putLong(MediaMetadata.METADATA_KEY_DURATION, durationMs.toLong())
            .putBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART, art)
            .build())
    }

    /** Keeps the old cover up until the new one is ready, so skipping doesn't flash. */
    private fun loadArt() {
        val t = track
        if (artFor == t?.path) return
        artFor = t?.path
        if (t == null) { art = null; return }
        val ready = covers.peek(t.path)
        if (ready != null || covers.hasNone(t.path)) art = ready
        else artThread.execute {
            val loaded = covers.load(t)
            app.onMain { if (artFor == t.path && art !== loaded) { art = loaded; changed() } }
        }
        val q = queue ?: return
        for (step in listOf(1, -1)) {
            val near = app.library.find(q.songs[Math.floorMod(q.index + step, q.songs.size)]) ?: continue
            // Skip preloading if the user has already moved on.
            artThread.execute { if (artFor == t.path) covers.load(near) }
        }
    }
}
