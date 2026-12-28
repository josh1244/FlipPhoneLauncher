package com.ham.flipmusic

import android.app.Activity
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.content.res.ColorStateList
import android.graphics.Bitmap
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.media.AudioManager
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.text.TextUtils
import android.text.format.DateFormat
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.widget.EditText
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView
import android.widget.Toast
import java.util.Date


/** Draws the current screen and routes every key. The phone has no touchscreen, so nothing takes focus. */
class MainActivity : Activity() {
    /** What the text box is asking for; [action] labels its left soft key. */
    private class TextPrompt(val title: String, val action: String, val ifEmpty: String, val done: (String) -> Unit)
    private class RowView(val box: LinearLayout, val label: TextView, val detail: TextView)

    private val player get() = app.player
    private val main = Handler(Looper.getMainLooper())
    private val audio by lazy { getSystemService(Context.AUDIO_SERVICE) as AudioManager }
    private lateinit var menus: Menus
    private lateinit var stack: ScreenStack
    private val screen get() = stack.current
    private val rowViews = ArrayList<RowView>()

    private var volumeUntil = 0L
    private var started = false
    private var tintedFor: Bitmap? = null
    private var okHeld = false
    private var skipArmed = false
    private var numberHeld = -1
    private var searchHeld = false
    private var asking = false
    private var naming: TextPrompt? = null

    private val title by lazy { findViewById<TextView>(R.id.title) }
    private val clock by lazy { findViewById<TextView>(R.id.clock) }
    private val rowBox by lazy { findViewById<LinearLayout>(R.id.rows) }
    private val empty by lazy { findViewById<TextView>(R.id.empty) }
    private val letter by lazy { findViewById<TextView>(R.id.letter) }
    private val playing by lazy { findViewById<View>(R.id.playing) }
    private val song by lazy { findViewById<TextView>(R.id.song) }
    private val art by lazy { findViewById<ImageView>(R.id.art) }
    private val progress by lazy { findViewById<ProgressBar>(R.id.progress) }
    private val nameEdit by lazy { findViewById<EditText>(R.id.name_edit) }

    private val progressTick = Runnable { if (screen.nowPlaying) drawProgress() }
    private val hideLetter = Runnable { letter.visibility = View.GONE }
    private val timeChanged = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) = drawClock()
    }

    override fun onCreate(state: Bundle?) {
        super.onCreate(state)
        setContentView(R.layout.activity_main)
        volumeControlStream = AudioManager.STREAM_MUSIC
        menus = Menus(app, this)
        stack = ScreenStack(menus.root())
        nameEdit.setOnEditorActionListener { _, action, _ ->
            if (action == EditorInfo.IME_ACTION_DONE) { finishNaming(true); true } else false
        }
        rowBox.addOnLayoutChangeListener { _, _, t, _, b, _, ot, _, ob -> if (b - t != ob - ot) rowBox.post { makeRows(); draw() } }
        if (!app.hasPermission()) askPermission()
        if (intent.action == SHOW_PLAYING) showPlaying()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        if (intent.action == SHOW_PLAYING) showPlaying()
    }

    override fun onStart() {
        super.onStart()
        started = true
        player.onScreen = ::refresh
        app.onLibraryChanged = ::refresh
        registerReceiver(timeChanged, IntentFilter().apply {
            addAction(Intent.ACTION_TIME_TICK); addAction(Intent.ACTION_TIME_CHANGED); addAction(Intent.ACTION_BATTERY_CHANGED)
        })
        if (app.hasPermission() && !app.libraryReady) app.load()
        app.findMissedSongs()
        refresh()
        drawClock()
    }

    override fun onStop() {
        super.onStop()
        started = false
        player.onScreen = null
        app.onLibraryChanged = null
        unregisterReceiver(timeChanged)
        main.removeCallbacks(progressTick)
        player.savePosition()
    }

    private fun askPermission() {
        if (asking) return
        asking = true
        requestPermissions(arrayOf(App.musicPermission), 1)
    }

    override fun onRequestPermissionsResult(code: Int, names: Array<String>, results: IntArray) {
        asking = false
        if (results.firstOrNull() == PackageManager.PERMISSION_GRANTED) { app.load(); app.findMissedSongs() }
        refresh()
    }

    /** Backups are made by Flip Backup, which asks this app for its data. */
    fun openBackup() {
        val app = packageManager.getLaunchIntentForPackage("com.ham.flipbackup") ?: return say("Install Flip Backup first")
        startActivity(app)
    }

    // Navigation

    fun push(s: Screen) { stack.push(s); draw() }

    fun showPlaying() {
        if (player.queue == null) return say("Nothing is playing")
        stack.openPlaying(Screen("Now playing", nowPlaying = true))
        draw()
    }

    private fun openQueue() {
        openInMenu(menus.queues(), menus.queueSongs(player.queue ?: return))
    }

    fun openInMenu(list: Screen, item: Screen) { stack.openInMenu(list, item); draw() }

    fun closeOptions() {
        stack.closeOptions()
        refresh()
    }

    /** Closes the sort choices and starts the reordered list from the top. */
    fun sorted() { closeOptions(); screen.selected = 0; draw() }

    fun back() {
        if (stack.atTop) moveTaskToBack(true) else { stack.back(); draw() }
    }

    /** The options for the selected item, or null where there are none. */
    private fun optionsFor(s: Screen): (() -> List<Row>)? {
        if (s.isOption) return null
        val own = s.rows.getOrNull(s.selected)?.options
        val build = when {
            s.nowPlaying -> menus::playingOptions
            s.sorting != null -> { -> own?.invoke().orEmpty() + menus.sortRow(s.sorting) }
            else -> own ?: return null
        }
        return { inMenuOrder(build()) }
    }

    private fun openOptions() {
        push(Screen("Options", isOption = true, build = optionsFor(screen) ?: return))
    }

    fun say(message: String) = Toast.makeText(this, message, Toast.LENGTH_SHORT).show()

    fun cycleRepeat() { player.repeat = Repeat.values()[(player.repeat.ordinal + 1) % 3] }

    // Keys

    override fun dispatchKeyEvent(e: KeyEvent): Boolean {
        if (naming != null) return nameKey(e)
        if (e.action == KeyEvent.ACTION_DOWN) { if (keyDown(e.keyCode, e.repeatCount)) return true }
        else if (e.action == KeyEvent.ACTION_UP) { if (keyUp(e)) return true }
        return super.dispatchKeyEvent(e)
    }

    private fun keyDown(code: Int, repeats: Int): Boolean {
        val s = screen
        when (code) {
            KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER -> {
                // A short press acts on release, so holding can do something else.
                if (repeats == 0) okHeld = true else if (okHeld) { okHeld = false; s.rows.getOrNull(s.selected)?.hold?.invoke() ?: openOptions() }
            }
            KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN -> {
                val step = if (code == KeyEvent.KEYCODE_DPAD_UP) -1 else 1
                if (s.nowPlaying) changeVolume(-step) else {
                    s.move(step * scrollStep(repeats, s.rows.size), repeats == 0)
                    if (repeats >= 12) showLetter(s)
                    draw()
                }
            }
            KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT -> {
                val right = code == KeyEvent.KEYCODE_DPAD_RIGHT
                skipArmed = repeats == 0 && s.nowPlaying
                if (s.nowPlaying) { if (repeats > 0) player.seekBy(if (right) seekStep(repeats) else -seekStep(repeats)) }
                else if (repeats == 0) { if (!right) { if (!stack.atTop) back() } else select(onlyIfOpens = true) }
            }
            KeyEvent.KEYCODE_SOFT_LEFT, KeyEvent.KEYCODE_MENU -> if (repeats == 0) when {
                s.rightKey != null -> back()
                s.nowPlaying -> openQueue()
                !s.isOption -> showPlaying()
            }
            KeyEvent.KEYCODE_SOFT_RIGHT -> if (repeats == 0) { s.rightKey?.press?.invoke() ?: openOptions() }
            KeyEvent.KEYCODE_BACK -> if (repeats == 0) back()
            KeyEvent.KEYCODE_POUND -> if (repeats == 0) { if (s.nowPlaying) cycleRepeat() else if (!s.isOption) searchHeld = true }
            KeyEvent.KEYCODE_STAR -> if (repeats == 0) {
                if (s.nowPlaying) player.track?.let { menus.toggleFavorite(it) } else s.sorting?.let { push(menus.pickSort(it)) }
            }
            in KeyEvent.KEYCODE_0..KeyEvent.KEYCODE_9 -> if (repeats == 0) numberHeld = code
            else -> return false
        }
        return true
    }

    private fun keyUp(e: KeyEvent): Boolean {
        when (e.keyCode) {
            KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER -> if (okHeld) { okHeld = false; select() }
            KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT -> {
                // Skip only on a tap that began here; a longer hold was a seek.
                if (screen.nowPlaying && skipArmed)
                    if (e.keyCode == KeyEvent.KEYCODE_DPAD_RIGHT) player.next() else player.previous()
            }
            KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_SOFT_LEFT, KeyEvent.KEYCODE_SOFT_RIGHT,
            KeyEvent.KEYCODE_MENU, KeyEvent.KEYCODE_BACK, KeyEvent.KEYCODE_STAR -> {}
            // On release, so the same press can't also type into the text box.
            KeyEvent.KEYCODE_POUND -> if (searchHeld) { searchHeld = false; askSearch(screen.query ?: "") }
            in KeyEvent.KEYCODE_0..KeyEvent.KEYCODE_9 -> if (numberHeld == e.keyCode) number(e.keyCode - KeyEvent.KEYCODE_0)
            else -> return false
        }
        return true
    }

    private fun select(onlyIfOpens: Boolean = false) {
        if (screen.nowPlaying) return player.toggle()
        val row = screen.rows.getOrNull(screen.selected) ?: return
        if (!onlyIfOpens || row.opens) row.action()
    }

    private fun number(n: Int) {
        if (screen.nowPlaying) return player.seekTo((player.durationMs / 10L * n).toInt())
        if (n !in 1..screen.rows.size) return
        screen.selected = n - 1
        draw()
        select()
    }

    private fun changeVolume(step: Int) {
        audio.adjustStreamVolume(AudioManager.STREAM_MUSIC, if (step > 0) AudioManager.ADJUST_RAISE else AudioManager.ADJUST_LOWER, 0)
        volumeUntil = System.currentTimeMillis() + 1500
        drawProgress()
    }

    // Typing a playlist name or a search

    fun askName(start: String, done: (String) -> Unit) = askText(start, TextPrompt("Playlist name", "Save", "Enter a name", done))

    fun askSearch(start: String) = askText(start, TextPrompt("Search", "Search", "Type something to find") { query ->
        stack.openResults(menus.results(query))
    })

    private fun askText(start: String, prompt: TextPrompt) {
        naming = prompt
        nameEdit.hint = prompt.title
        nameEdit.setText(start)
        nameEdit.setSelection(start.length)
        nameEdit.visibility = View.VISIBLE
        nameEdit.requestFocus()
        draw()
        nameEdit.post { getSystemService(InputMethodManager::class.java).showSoftInput(nameEdit, InputMethodManager.SHOW_IMPLICIT) }
    }

    private fun nameKey(e: KeyEvent): Boolean {
        val down = e.action == KeyEvent.ACTION_DOWN && e.repeatCount == 0
        when (e.keyCode) {
            KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER, KeyEvent.KEYCODE_SOFT_LEFT -> if (down) finishNaming(true)
            KeyEvent.KEYCODE_SOFT_RIGHT -> if (down) finishNaming(false)
            // The Clear key arrives as Back: delete a letter, and only leave once the box is empty.
            KeyEvent.KEYCODE_BACK -> if (e.action == KeyEvent.ACTION_DOWN) {
                if (nameEdit.text.isEmpty()) { if (down) finishNaming(false) }
                else nameEdit.dispatchKeyEvent(KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_DEL))
            }
            else -> return super.dispatchKeyEvent(e)
        }
        return true
    }

    private fun finishNaming(save: Boolean) {
        val prompt = naming ?: return
        val name = nameEdit.text.toString().trim()
        if (save && name.isEmpty()) return say(prompt.ifEmpty)
        naming = null
        getSystemService(InputMethodManager::class.java).hideSoftInputFromWindow(nameEdit.windowToken, 0)
        nameEdit.clearFocus()
        nameEdit.visibility = View.GONE
        if (save) prompt.done(name)
        refresh()
    }

    // Drawing

    /** Rebuilds the lists after music, queues or playlists change. */
    fun refresh() { stack.markStale(); draw() }

    private fun makeRows() {
        rowBox.removeAllViews()
        rowViews.clear()
        val d = resources.displayMetrics.density
        val count = maxOf(1, (rowBox.height / (32 * d)).toInt())
        repeat(count) {
            val label = TextView(this).apply {
                textSize = 16f; isSingleLine = true; marqueeRepeatLimit = -1
                layoutParams = LinearLayout.LayoutParams(0, -2, 1f)
            }
            val detail = TextView(this).apply { textSize = 13f; isSingleLine = true; setPadding((8 * d).toInt(), 0, 0, 0); compoundDrawablePadding = (6 * d).toInt() }
            val box = LinearLayout(this).apply {
                gravity = Gravity.CENTER_VERTICAL
                setPadding((8 * d).toInt(), 0, (8 * d).toInt(), 0)
                layoutParams = LinearLayout.LayoutParams(-1, 0, 1f)
                addView(label); addView(detail)
            }
            rowBox.addView(box)
            rowViews += RowView(box, label, detail)
        }
    }

    private fun draw() {
        if (rowViews.isEmpty()) return
        val s = screen
        val isNaming = naming != null
        tintFrom(if (s.nowPlaying && !isNaming && app.store.coverBackground) player.art else null)
        title.text = naming?.title ?: s.heading
        // Shortens a long queue name in the middle so its position still shows.
        title.ellipsize = if (s.showsPosition) TextUtils.TruncateAt.MIDDLE else TextUtils.TruncateAt.END
        findViewById<ImageView>(R.id.state).setImageResource(
            if (player.queue == null) 0 else if (player.playing) R.drawable.ic_play else R.drawable.ic_pause)
        playing.visibility = if (s.nowPlaying && !isNaming) View.VISIBLE else View.GONE
        rowBox.visibility = if (s.nowPlaying || isNaming) View.INVISIBLE else View.VISIBLE
        empty.visibility = View.GONE
        when {
            isNaming -> soft(naming!!.action, "", "Cancel")
            s.nowPlaying -> {
                if (player.queue == null) return back()
                drawPlaying()
                soft("Queue", if (player.playing) "Pause" else "Play", "Options")
            }
            s.rightKey != null -> { drawRows(s); soft("Cancel", "Select", s.rightKey.label) }
            else -> {
                drawRows(s)
                soft(if (s.isOption) "" else "Playing", if (s.rows.isEmpty()) "" else "Select", if (optionsFor(s) != null) "Options" else "")
            }
        }
    }

    private fun soft(left: String, middle: String, right: String) {
        findViewById<TextView>(R.id.soft_left).text = left
        findViewById<TextView>(R.id.soft_mid).text = middle
        findViewById<TextView>(R.id.soft_right).text = right
    }

    private fun drawRows(s: Screen) {
        s.scroll(rowViews.size)
        val rows = s.rows
        if (rows.isEmpty()) {
            empty.visibility = View.VISIBLE
            empty.text = when {
                !app.hasPermission() -> "Flip Music needs storage access to find your songs. Turn it on in Settings, Apps."
                !app.libraryReady -> "Loading music\u2026"
                else -> s.empty
            }
        }
        rowViews.forEachIndexed { i, v ->
            val row = rows.getOrNull(s.top + i)
            val on = row != null && s.top + i == s.selected
            val ink = getColor(if (on) R.color.screen else R.color.ink)
            // Resetting identical text would restart the scrolling title.
            val text = row?.label ?: ""
            if (v.label.text.toString() != text) v.label.text = text
            v.label.ellipsize = if (on) TextUtils.TruncateAt.MARQUEE else TextUtils.TruncateAt.END
            v.label.isSelected = on
            v.label.setTextColor(ink)
            v.label.typeface = if (on) Typeface.DEFAULT_BOLD else Typeface.DEFAULT
            v.detail.text = (row?.detail ?: "") + if (row?.opens == true) "  \u203A" else ""
            v.detail.setTextColor(if (on) ink else getColor(R.color.ink_soft))
            val box = when (row?.checked) {
                null -> 0
                Tick.ON -> R.drawable.ic_checked
                Tick.OFF -> R.drawable.ic_unchecked
                Tick.SOME -> R.drawable.ic_partly_checked
            }
            v.detail.setCompoundDrawablesRelativeWithIntrinsicBounds(0, 0, box, 0)
            v.detail.compoundDrawableTintList = v.detail.textColors
            v.box.setBackgroundColor(getColor(if (on) R.color.select else R.color.screen))
        }
    }

    private fun showLetter(s: Screen) {
        val first = sortKey(s.rows.getOrNull(s.selected)?.jump ?: return).firstOrNull() ?: return
        letter.text = if (first.isLetter()) first.uppercase() else "#"
        letter.visibility = View.VISIBLE
        main.removeCallbacks(hideLetter)
        main.postDelayed(hideLetter, 600)
    }

    private fun drawPlaying() {
        val q = player.queue ?: return
        val t = player.track
        val name = t?.title ?: q.current?.substringAfterLast('/') ?: ""
        setIfChanged(song, name)
        // Long titles scroll only while selected, and scrolling redraws constantly.
        song.isSelected = player.playing
        findViewById<TextView>(R.id.artist).text = listOfNotNull(t?.artist, t?.album).joinToString(" \u00B7 ")
        val picture = player.art
        val soft = if (tintedFor != null) R.color.screen else R.color.ink_soft
        val isFavorite = q.current in app.playlists.favorites.songs
        icon(R.id.shuffle, if (q.shuffled) R.drawable.ic_shuffle else 0, soft)
        icon(R.id.repeat, when (player.repeat) {
            Repeat.OFF -> 0; Repeat.ALL -> R.drawable.ic_repeat; Repeat.ONE -> R.drawable.ic_repeat_one
        }, soft)
        icon(R.id.favorite, if (isFavorite) R.drawable.ic_heart else R.drawable.ic_heart_outline,
            if (isFavorite && tintedFor == null) R.color.select else soft)
        if (picture != null) { art.setBackgroundColor(0); art.setImageBitmap(picture) }
        else { art.setImageResource(R.drawable.ic_note); art.setBackgroundColor(getColor(R.color.art_bg)) }
        drawProgress()
    }

    /** Hides the icon when [image] is 0. */
    private fun icon(id: Int, image: Int, color: Int) = findViewById<ImageView>(id).run {
        visibility = if (image == 0) View.GONE else View.VISIBLE
        setImageResource(image)
        imageTintList = ColorStateList.valueOf(getColor(color))
    }

    /** Colors the whole screen, bars included, from the cover; null restores the plain look. */
    private fun tintFrom(cover: Bitmap?) {
        if (cover === tintedFor) return
        tintedFor = cover
        val root = findViewById<View>(R.id.root)
        if (cover == null) root.setBackgroundColor(getColor(R.color.screen)) else {
            val pixels = IntArray(16 * 16)
            Bitmap.createScaledBitmap(cover, 16, 16, true).getPixels(pixels, 0, 16, 0, 0, 16, 16)
            root.background = GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, coverTint(pixels))
        }
        val bar = if (cover == null) getColor(R.color.bar) else 0
        for (id in listOf(R.id.top_bar, R.id.bottom_bar)) findViewById<View>(id).setBackgroundColor(bar)
        val ink = getColor(if (cover == null) R.color.ink else R.color.screen)
        for (id in listOf(R.id.title, R.id.clock, R.id.soft_left, R.id.soft_mid, R.id.soft_right, R.id.song, R.id.elapsed, R.id.total))
            findViewById<TextView>(id).setTextColor(ink)
        findViewById<TextView>(R.id.artist).setTextColor(if (cover == null) getColor(R.color.ink_soft) else ink)
        findViewById<ImageView>(R.id.state).imageTintList = if (cover == null) null else ColorStateList.valueOf(ink)
    }

    private fun drawProgress() {
        val left = findViewById<TextView>(R.id.elapsed)
        val right = findViewById<TextView>(R.id.total)
        val showingVolume = System.currentTimeMillis() < volumeUntil
        main.removeCallbacks(progressTick)
        if (started && progressKeepsMoving(player.playing, showingVolume)) main.postDelayed(progressTick, 500)
        if (showingVolume) {
            val max = audio.getStreamMaxVolume(AudioManager.STREAM_MUSIC)
            val now = audio.getStreamVolume(AudioManager.STREAM_MUSIC)
            progress.progress = 1000 * now / max
            left.text = "Volume"
            right.text = "$now of $max"
            return
        }
        val total = player.durationMs
        val at = player.positionMs
        progress.progress = if (total > 0) (1000L * at / total).toInt() else 0
        setIfChanged(left, formatTime(at))
        setIfChanged(right, formatTime(total))
    }

    /** Setting even identical text lays the screen out again. */
    private fun setIfChanged(view: TextView, text: String) { if (view.text.toString() != text) view.text = text }

    private fun drawClock() {
        val level = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))?.getIntExtra("level", -1) ?: -1
        clock.text = DateFormat.getTimeFormat(this).format(Date()) + if (level >= 0) "  $level%" else ""
    }

    companion object {
        const val SHOW_PLAYING = "com.ham.flipmusic.SHOW_PLAYING"
    }
}
