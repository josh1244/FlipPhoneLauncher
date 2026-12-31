package com.ham.flipmusic

import org.json.JSONObject
import kotlin.math.abs

// Android can report a slightly different length for the same song after a rescan.
private const val LENGTH_SLACK_MS = 2000

/** What still identifies a song after its file moves. */
data class SongTags(val title: String, val artist: String, val album: String, val durationMs: Int) {
    fun matches(t: Track) = t.title == title && t.artist == artist && t.album == album && abs(t.durationMs - durationMs) <= LENGTH_SLACK_MS

    fun toJson(): JSONObject = JSONObject().put("title", title).put("artist", artist).put("album", album).put("length", durationMs)
}

fun Track.tags() = SongTags(title, artist, album, durationMs)

/** The tags of every saved song, by path, so a song that moved can be found again. */
class SongIndex(json: String? = null) {
    private val byPath = HashMap<String, SongTags>()

    init {
        if (json != null) JSONObject(json).let { all ->
            for (path in all.keys()) all.getJSONObject(path).let {
                byPath[path] = SongTags(it.getString("title"), it.getString("artist"), it.getString("album"), it.getInt("length"))
            }
        }
    }

    fun tags(path: String) = byPath[path]

    /** Records the songs Android lists and forgets paths nothing saves. Missing songs keep their tags. Returns true if anything changed. */
    fun remember(saved: Set<String>, library: Library): Boolean {
        val before = HashMap(byPath)
        byPath.keys.retainAll(saved)
        for (path in saved) library.find(path)?.let { byPath[path] = it.tags() }
        return byPath != before
    }

    fun toJson(): String = JSONObject().also { all -> byPath.forEach { (path, t) -> all.put(path, t.toJson()) } }.toString()
}

/** New paths for saved songs Android no longer lists: matched by tags, or by file name for songs saved before tags were kept. */
fun movedSongs(saved: Collection<String>, index: SongIndex, library: Library): Map<String, String> {
    val moved = HashMap<String, String>()
    for (path in saved.toSet()) {
        if (library.find(path) != null) continue
        val tags = index.tags(path)
        val match = if (tags != null) byTags(path, tags, library) else byFileName(path, library)
        match?.let { moved[path] = it.path }
    }
    return moved
}

private fun fileName(path: String) = path.substringAfterLast('/')
private fun folderName(path: String) = path.substringBeforeLast('/').substringAfterLast('/')

/** Of identical copies, the one with the same file name wins. */
private fun byTags(path: String, tags: SongTags, library: Library): Track? {
    val found = library.tracks.filter { tags.matches(it) }
    return found.find { fileName(it.path) == fileName(path) } ?: found.firstOrNull()
}

/** Only a match that is certain: one song with that file name, or one in a folder of the same name. */
private fun byFileName(path: String, library: Library): Track? {
    val found = library.tracks.filter { fileName(it.path) == fileName(path) }
    found.singleOrNull()?.let { return it }
    return found.filter { folderName(it.path) == folderName(path) }.singleOrNull()
}
