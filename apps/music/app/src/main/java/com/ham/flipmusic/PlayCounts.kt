package com.ham.flipmusic

import org.json.JSONObject

private const val LISTEN_MS = 30_000L
private const val LIST_SIZE = 100
private const val NOT_PLAYED_DAYS = 30

class Plays(val count: Int, val lastAt: Long)

/** How often and when each song was last played, by path. */
class PlayCounts(json: String? = null) {
    private val byPath = HashMap<String, Plays>()

    init {
        if (json != null) JSONObject(json).let { all ->
            for (path in all.keys()) all.getJSONObject(path).let { byPath[path] = Plays(it.getInt("count"), it.getLong("last")) }
        }
    }

    val paths: Set<String> get() = byPath.keys

    fun of(path: String) = byPath[path]
    fun count(path: String) = byPath[path]?.count ?: 0
    private fun lastAt(path: String) = byPath[path]?.lastAt ?: 0L

    /** Moves counts to new paths, adding to any counts the new path already has. */
    fun relink(moved: Map<String, String>) {
        for ((old, new) in moved) {
            val p = byPath.remove(old) ?: continue
            val have = byPath[new]
            byPath[new] = if (have == null) p else Plays(have.count + p.count, maxOf(have.lastAt, p.lastAt))
        }
    }

    fun add(path: String, now: Long) { byPath[path] = Plays(count(path) + 1, now) }

    fun mostPlayed(songs: List<Track>) = songs.filter { count(it.path) > 0 }
        .sortedWith(compareByDescending<Track> { count(it.path) }.thenByDescending { lastAt(it.path) }).take(LIST_SIZE)

    fun recentlyPlayed(songs: List<Track>) = songs.filter { count(it.path) > 0 }.sortedByDescending { lastAt(it.path) }.take(LIST_SIZE)

    /** Never played first, then the longest unplayed. */
    fun notPlayed(songs: List<Track>, now: Long) =
        songs.filter { lastAt(it.path) < now - NOT_PLAYED_DAYS * 86_400_000L }.sortedBy { lastAt(it.path) }

    fun toJson(): String = JSONObject().also { all ->
        byPath.forEach { (path, p) -> all.put(path, JSONObject().put("count", p.count).put("last", p.lastAt)) }
    }.toString()
}

/** Adds up real listening time, so skipping ahead or sitting paused never counts as a play. */
class ListenTimer {
    private var heardMs = 0L
    private var startedAt: Long? = null
    private var counted = false

    fun start(now: Long) { if (startedAt == null) startedAt = now }

    fun stop(now: Long) { heardMs = heard(now); startedAt = null }

    fun reset() { heardMs = 0; startedAt = null; counted = false }

    private fun heard(now: Long) = heardMs + (startedAt?.let { now - it } ?: 0)

    /** True once per song: after 30 seconds, or half of a shorter song. */
    fun justCounted(now: Long, durationMs: Int): Boolean {
        val needed = if (durationMs > 0) minOf(LISTEN_MS, durationMs / 2L) else LISTEN_MS
        if (counted || heard(now) < needed) return false
        counted = true
        return true
    }
}
