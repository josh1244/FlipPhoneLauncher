package com.ham.flipmusic

/** One line in a list. [options] fills the menu the right soft key opens, as does holding OK unless [hold] is set; [jump] is the name fast scrolling shows a letter for. [checked] draws a box. */
class Row(
    val label: String,
    val detail: String = "",
    val opens: Boolean = false,
    val options: (() -> List<Row>)? = null,
    val jump: String? = null,
    val checked: Tick? = null,
    val hold: (() -> Unit)? = null,
    val action: () -> Unit,
)

/** The right soft key on a checklist. */
class RightKey(val label: String, val press: () -> Unit)

/** A list screen, or Now playing when [nowPlaying] is set. Rows are rebuilt after [stale]. */
class Screen(
    val title: String,
    val empty: String = "Nothing here yet",
    val sorting: SortedList? = null,
    val isOption: Boolean = false,
    val isDetails: Boolean = false,
    val nowPlaying: Boolean = false,
    val showsPosition: Boolean = false,
    /** What was searched for, on a results screen. */
    val query: String? = null,
    /** Set on a checklist, where the left soft key is Cancel. */
    val rightKey: RightKey? = null,
    private val liveTitle: (() -> String)? = null,
    private val build: () -> List<Row> = { emptyList() },
) {
    var selected = 0
    var top = 0
    private var cache: List<Row>? = null
    val rows get() = cache ?: build().also {
        cache = it
        selected = selected.coerceIn(0, maxOf(0, it.size - 1))
    }

    /** The title, with the selected row's place in the list if [showsPosition], e.g. "Songs 12/119". */
    val heading get() = liveTitle?.invoke() ?: if (showsPosition && rows.isNotEmpty()) "$title ${selected + 1}/${rows.size}" else title

    fun stale() { cache = null }

    /** Steps by [step]. Single steps wrap around; fast ones stop at the ends. */
    fun move(step: Int, wrap: Boolean) {
        val n = rows.size
        if (n == 0) return
        val to = selected + step
        selected = if (wrap) Math.floorMod(to, n) else to.coerceIn(0, n - 1)
    }

    /** Keeps the selection on screen when [visible] rows fit. */
    fun scroll(visible: Int) {
        if (selected < top) top = selected
        if (selected >= top + visible) top = selected - visible + 1
        top = top.coerceIn(0, maxOf(0, rows.size - visible))
    }
}

/** Rows to move per key repeat while Up or Down is held. */
fun scrollStep(repeats: Int, size: Int) = when {
    repeats < 12 -> 1
    repeats < 30 -> 3
    else -> maxOf(5, size / 60)
}

/** Milliseconds to seek per key repeat while Left or Right is held. */
fun seekStep(repeats: Int) = when {
    repeats < 20 -> 1000
    repeats < 60 -> 2500
    else -> 5000
}

/** Paused, nothing on Now playing changes by itself except the volume readout, which has to clear. */
fun progressKeepsMoving(playing: Boolean, showingVolume: Boolean) = playing || showingVolume

fun formatTime(ms: Int): String {
    val s = maxOf(0, ms) / 1000
    return if (s >= 3600) "%d:%02d:%02d".format(s / 3600, s / 60 % 60, s % 60) else "%d:%02d".format(s / 60, s % 60)
}
