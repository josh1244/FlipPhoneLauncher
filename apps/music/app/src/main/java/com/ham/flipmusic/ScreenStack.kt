package com.ham.flipmusic

/**
 * The open screens, main menu first. Now playing, search results and options sit on top of the menu
 * they were opened from, so Back closes them and then climbs the menus instead of retracing history.
 */
class ScreenStack(root: Screen) {
    private val screens = arrayListOf(root)

    val current get() = screens.last()
    val atTop get() = screens.size == 1

    fun push(s: Screen) { screens += s }

    fun back() { if (!atTop) screens.removeAt(screens.lastIndex) }

    fun closeOptions() { while (!atTop && current.isOption) back() }

    fun openPlaying(s: Screen) {
        closeTemporary()
        screens.removeAll { it.nowPlaying }
        push(s)
    }

    /** A queue belongs under the Queues list, wherever it was opened from. */
    fun openQueue(queues: Screen, queue: Screen) {
        screens.subList(1, screens.size).clear()
        // Back to the main menu should land on Queues, not on the list visited before.
        val main = current
        main.rows.indexOfFirst { it.label == queues.title }.let { if (it >= 0) main.selected = it }
        push(queues)
        push(queue)
    }

    /** A new search replaces the last one and anything opened from it. */
    fun openResults(s: Screen) {
        closeTemporary()
        val last = screens.indexOfFirst { it.query != null }
        if (last > 0) screens.subList(last, screens.size).clear()
        push(s)
    }

    fun markStale() = screens.forEach { it.stale() }

    private fun closeTemporary() { screens.removeAll { it.isOption || it.isDetails } }
}
