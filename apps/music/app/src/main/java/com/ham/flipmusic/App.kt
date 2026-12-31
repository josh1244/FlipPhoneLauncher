package com.ham.flipmusic

import android.Manifest
import android.app.Activity
import android.app.Application
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.database.ContentObserver
import android.os.Build
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.os.storage.StorageManager
import android.provider.MediaStore
import android.util.Log
import java.util.concurrent.Executors

/** The launcher asks this when the phone opens. RESULT_OK means a song is playing. */
private const val IS_PLAYING = "com.ham.flipmusic.IS_PLAYING"

/** Holds the library, playlists and player, which outlive any screen. */
class App : Application() {
    lateinit var store: Store
    lateinit var playlists: Playlists
    lateinit var plays: PlayCounts
    private lateinit var songIndex: SongIndex
    lateinit var player: Player
    lateinit var outerScreen: OuterScreen
    var library = Library()
        private set
    var libraryReady = false
        private set
    var onLibraryChanged: (() -> Unit)? = null

    private val main = Handler(Looper.getMainLooper())
    private val background = Executors.newSingleThreadExecutor()
    private val searching = Executors.newSingleThreadExecutor()
    private val waiting = mutableListOf<() -> Unit>()
    private val reload = Runnable { load() }
    private var observing = false
    private val finder by lazy { Finder(this) }

    private val playingAsked = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            if (isOrderedBroadcast && player.playing) resultCode = Activity.RESULT_OK
        }
    }

    override fun onCreate() {
        super.onCreate()
        store = Store(this)
        playlists = store.loadPlaylists()
        plays = store.loadPlays()
        songIndex = store.loadSongIndex()
        player = Player(this)
        outerScreen = OuterScreen(this)
        player.onOuterScreen = outerScreen::update
        if (Build.VERSION.SDK_INT >= 33) registerReceiver(playingAsked, IntentFilter(IS_PLAYING), RECEIVER_EXPORTED)
        else registerReceiver(playingAsked, IntentFilter(IS_PLAYING))
        load()
        // Earlier versions wrote their own backups and kept access to the SD card.
        contentResolver.persistedUriPermissions.forEach {
            contentResolver.releasePersistableUriPermission(it.uri, Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
        }
    }

    fun hasPermission() = checkSelfPermission(musicPermission) == PackageManager.PERMISSION_GRANTED

    fun load() {
        if (!hasPermission()) return
        if (!observing) {
            observing = true
            contentResolver.registerContentObserver(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, true, object : ContentObserver(main) {
                // A scan fires many changes; reload once it settles.
                override fun onChange(selfChange: Boolean) { main.removeCallbacks(reload); main.postDelayed(reload, 1500) }
            })
        }
        background.execute {
            val loaded = try { Library.load(this) } catch (e: Exception) { Log.e("FlipMusic", "Library load failed", e); null }
            main.post {
                if (loaded != null) { library = loaded; relinkSongs() }
                libraryReady = true
                waiting.toList().also { waiting.clear() }.forEach { it() }
                // Titles and cover art for a restored queue only resolve now.
                player.changed()
                onLibraryChanged?.invoke()
            }
        }
    }

    /** Playlists and queues as files other players can open. */
    private fun listFiles(): Map<String, List<Pair<String, String>>> {
        val card = getSystemService(StorageManager::class.java).storageVolumes
            .find { !it.isPrimary && it.uuid != null && it.state == Environment.MEDIA_MOUNTED }?.let { "/storage/${it.uuid}" }
        fun files(lists: List<Pair<String, List<String>>>) = lists.filter { it.second.isNotEmpty() }
            .map { (name, songs) -> "$name.m3u8" to playlistFile(songs, card, library::find) }
        return mapOf(
            "Playlists" to files(playlists.all.map { it.name to it.songs.toList() }),
            "Queues" to files(player.book.queues.map { it.name to it.songs.toList() }),
        )
    }

    /** Everything for Flip Backup, by path. Call it on the main thread. */
    fun backupFiles(): Map<String, String> = buildMap {
        player.savePosition()
        put(BackupSharing.DATA, Backup(System.currentTimeMillis(), player.book, playlists, plays, store.settings()).toJson())
        for ((folder, files) in listFiles()) for ((name, text) in files) put(freePath(folder, name, keys), text)
        if (plays.paths.isNotEmpty()) put("play-counts.csv", playCountsCsv(plays, library::find))
    }

    fun restore(b: Backup) {
        store.restoreSettings(b.settings)
        player.replaceQueues(b.queues)
        playlists = b.playlists
        plays = b.plays
        store.savePlaylists(playlists)
        store.savePlays(plays)
        if (libraryReady) relinkSongs()
        outerScreen.update()
    }

    private fun savedPaths(): Set<String> = buildSet {
        playlists.all.forEach { addAll(it.songs) }
        player.book.queues.forEach { addAll(it.songs) }
        addAll(plays.paths)
    }

    /** Follows saved songs that moved, e.g. to a new SD card or folder, and keeps the tags that find them. */
    private fun relinkSongs() {
        val moved = movedSongs(savedPaths(), songIndex, library)
        if (moved.isNotEmpty()) {
            Log.i("FlipMusic", "Found ${moved.size} moved songs")
            playlists.all.forEach { it.relink(moved) }
            player.book.queues.forEach { it.relink(moved) }
            plays.relink(moved)
            store.savePlaylists(playlists)
            store.saveQueues(player.book)
            store.savePlays(plays)
        }
        if (songIndex.remember(savedPaths(), library)) store.saveSongIndex(songIndex)
    }

    /** Looks for songs Android hasn't indexed, on its own thread so nothing waits for it. */
    fun findMissedSongs() {
        if (hasPermission()) searching.execute {
            try { finder.findMissed() } catch (e: Exception) { Log.w("FlipMusic", "Song search failed", e) }
        }
    }

    fun whenReady(action: () -> Unit) { if (libraryReady) action() else waiting += action }

    fun onMain(work: () -> Unit) { main.post(work) }

    companion object {
        val musicPermission =
            if (Build.VERSION.SDK_INT >= 33) Manifest.permission.READ_MEDIA_AUDIO else Manifest.permission.READ_EXTERNAL_STORAGE
    }
}

val Context.app get() = applicationContext as App
