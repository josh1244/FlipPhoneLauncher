package com.ham.flipmusic

import org.json.JSONArray
import org.json.JSONObject
import kotlin.random.Random

/** One queue. [songs] holds file paths in play order; paths survive a media rescan, ids don't. */
class PlayQueue(
    val id: Long,
    val name: String,
    source: String,
    songs: List<String>,
    index: Int = 0,
    var positionMs: Int = 0,
) {
    /** Where the queue came from, e.g. "album:12". Blank once edited, so replaying the source won't overwrite it. */
    var source = source
        private set
    val songs = songs.toMutableList()
    var index = index.coerceIn(0, maxOf(0, songs.size - 1))
        private set

    /** The unshuffled order, kept only while shuffled. */
    private var original: MutableList<String>? = null

    val shuffled get() = original != null
    val current get() = songs.getOrNull(index)

    fun jumpTo(i: Int) {
        if (i in songs.indices) { index = i; positionMs = 0 }
    }

    /** Moves by [step], wrapping. Returns false if it wrapped past the end. */
    fun move(step: Int): Boolean {
        if (songs.isEmpty()) return false
        val next = index + step
        index = Math.floorMod(next, songs.size)
        positionMs = 0
        return next < songs.size
    }

    /** Shuffling keeps the current song playing and puts it first; unshuffling restores the order. */
    fun setShuffle(on: Boolean, random: Random = Random.Default) {
        val now = current ?: return
        if (on == shuffled) return
        if (on) {
            original = songs.toMutableList()
            songs.removeAt(index)
            songs.shuffle(random)
            songs.add(0, now)
            index = 0
        } else {
            val restored = original!!
            original = null
            songs.clear()
            songs.addAll(restored)
            index = maxOf(0, songs.indexOf(now))
        }
    }

    fun add(paths: List<String>) = insert(songs.size, paths)
    fun playNext(paths: List<String>) = insert(if (songs.isEmpty()) 0 else index + 1, paths)

    private fun insert(at: Int, paths: List<String>) {
        songs.addAll(at, paths)
        original?.addAll(paths)
        source = ""
    }

    /** Returns true if the current song was the one removed. */
    fun removeAt(i: Int): Boolean {
        if (i !in songs.indices) return false
        val removed = songs.removeAt(i)
        original?.remove(removed)
        source = ""
        val wasCurrent = i == index
        if (i < index) index--
        if (index >= songs.size) index = 0
        if (wasCurrent) positionMs = 0
        return wasCurrent
    }

    /** Removes several at once. Returns true if the current song was one of them. */
    fun removeAll(positions: Collection<Int>): Boolean {
        val removesCurrent = index in positions
        // From the end, so the positions still to go don't shift.
        positions.sortedDescending().forEach { removeAt(it) }
        return removesCurrent
    }

    fun relink(moved: Map<String, String>) {
        songs.replaceAll { moved[it] ?: it }
        original?.replaceAll { moved[it] ?: it }
    }

    fun holds(paths: List<String>) = (original ?: songs) == paths

    fun toJson(): JSONObject = JSONObject()
        .put("id", id).put("name", name).put("source", source).put("songs", JSONArray(songs))
        .apply { original?.let { put("original", JSONArray(it)) } }

    companion object {
        fun fromJson(o: JSONObject, index: Int, positionMs: Int) = PlayQueue(
            o.getLong("id"), o.getString("name"), o.getString("source"), o.getJSONArray("songs").strings(), index, positionMs
        ).apply { original = o.optJSONArray("original")?.strings()?.toMutableList() }
    }
}

fun JSONArray.strings(): List<String> = List(length()) { getString(it) }

/** All queues, most recently used first, so the first one is the current one. */
class QueueBook(val queues: MutableList<PlayQueue> = mutableListOf()) {
    val current get() = queues.firstOrNull()

    fun select(q: PlayQueue) {
        if (queues.remove(q)) queues.add(0, q)
    }

    /** Reuses the queue made from the same source, otherwise adds one and drops the least recently used. */
    fun open(source: String, name: String, songs: List<String>, start: Int): PlayQueue {
        val old = queues.find { it.source == source }
        if (old != null && old.holds(songs)) {
            val song = songs[start]
            // Picking the song that queue is already on resumes it.
            if (old.current != song) old.jumpTo(if (old.shuffled) old.songs.indexOf(song) else start)
            select(old)
            return old
        }
        if (old != null) queues.remove(old)
        while (queues.size >= MAX) queues.removeAt(queues.lastIndex)
        val id = (queues.maxOfOrNull { it.id } ?: 0L) + 1
        return PlayQueue(id, name, source, songs, start).also { queues.add(0, it) }
    }

    companion object { const val MAX = 20 }
}
