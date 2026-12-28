package com.ham.flipmusic

import org.json.JSONArray
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

private const val FORMAT = 1

/** Everything Flip Music saves, as one file. The songs themselves aren't in it. */
class Backup(val madeAt: Long, val queues: QueueBook, val playlists: Playlists, val plays: PlayCounts, val settings: Map<String, Any>) {
    fun toJson(): String = JSONObject()
        .put("flip_music_backup", FORMAT).put("made", madeAt)
        .put("queues", JSONArray(queues.queues.map { it.toJson().put("index", it.index).put("position", it.positionMs) }))
        .put("playlists", JSONArray(playlists.toJson())).put("plays", JSONObject(plays.toJson())).put("settings", JSONObject(settings))
        .toString()

    companion object {
        /** Throws unless the whole file is readable, so a bad one never replaces anything. */
        fun fromJson(text: String): Backup {
            val all = JSONObject(text)
            val format = all.optInt("flip_music_backup")
            require(format == FORMAT) { "Backup format is $format, expected $FORMAT" }
            val queues = all.getJSONArray("queues")
            val settings = all.getJSONObject("settings")
            return Backup(
                all.getLong("made"),
                QueueBook(MutableList(queues.length()) { i ->
                    queues.getJSONObject(i).let { PlayQueue.fromJson(it, it.getInt("index"), it.getInt("position")) }
                }),
                Playlists(all.getJSONArray("playlists").toString()), PlayCounts(all.getJSONObject("plays").toString()),
                settings.keys().asSequence().associateWith { settings.get(it) },
            )
        }
    }
}

private fun folderDate() = SimpleDateFormat("yyyy-MM-dd HH-mm-ss", Locale.US)

/** Sorts by date and is safe on any card, which can't have colons in names. */
fun backupName(ms: Long): String = folderDate().format(Date(ms))

fun backupTime(name: String): Long? = try { folderDate().parse(name)?.time } catch (e: java.text.ParseException) { null }

/** Playlist files sit three folders deep on the card, so songs on it are listed relative to that and play on a computer too. */
fun playlistFile(songs: List<String>, card: String, find: (String) -> Track?) = buildString {
    append("#EXTM3U\n")
    for (path in songs) {
        find(path)?.let { append("#EXTINF:${it.durationMs / 1000},${it.artist} - ${it.title}\n") }
        append(if (path.startsWith("$card/")) "../../../" + path.removePrefix("$card/") else path).append('\n')
    }
}
