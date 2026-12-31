package com.ham.flipmusic

import org.json.JSONArray
import org.json.JSONObject

class Playlist(val id: Long, var name: String, val songs: MutableList<String>) {
    /** Points moved songs at their new paths; a song already listed at its new path isn't listed twice. */
    fun relink(moved: Map<String, String>) {
        val now = songs.map { moved[it] ?: it }.distinct()
        songs.clear()
        songs.addAll(now)
    }
}

/** The user's own playlists. Favorites is always first and can't be renamed or deleted. */
class Playlists(json: String? = null) {
    val all = mutableListOf<Playlist>()
    val favorites get() = all[0]

    init {
        if (json != null) {
            val a = JSONArray(json)
            for (i in 0 until a.length()) a.getJSONObject(i).let {
                all += Playlist(it.getLong("id"), it.getString("name"), it.getJSONArray("songs").strings().toMutableList())
            }
        }
        if (all.none { it.id == 0L }) all.add(0, Playlist(0, "Favorites", mutableListOf()))
    }

    fun create(name: String) = Playlist(all.maxOf { it.id } + 1, name, mutableListOf()).also { all += it }

    fun toJson(): String = JSONArray(all.map {
        JSONObject().put("id", it.id).put("name", it.name).put("songs", JSONArray(it.songs))
    }).toString()
}
