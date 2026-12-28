package com.ham.flipmusic

import java.util.TreeSet

/** Which of a list's [size] songs are ticked, by position, since a queue can hold a song twice. */
class SongSelection(private val size: Int, start: Int) {
    private val ticked = TreeSet(listOf(start))

    /** In list order. */
    val positions: List<Int> get() = ticked.toList()
    val all get() = ticked.size == size

    operator fun contains(i: Int) = i in ticked
    fun toggle(i: Int) { if (!ticked.remove(i)) ticked += i }
    fun toggleAll() { if (all) ticked.clear() else ticked += 0 until size }
}
