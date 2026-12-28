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

    fun summary(): String {
        fun count(n: Int, one: String) = if (n == 1) "1 $one" else "$n ${one}s"
        return "${count(playlists.all.size, "playlist")}, ${count(queues.queues.size, "queue")}, play counts for ${count(plays.paths.size, "song")}, and settings."
    }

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

/** Songs on the card are listed from its Music folder, so the file works on any device once it is put in there. */
fun playlistFile(songs: List<String>, card: String?, find: (String) -> Track?) = buildString {
    append("#EXTM3U\n")
    for (path in songs) {
        find(path)?.let { append("#EXTINF:${it.durationMs / 1000},${it.artist} - ${it.title}\n") }
        append(songPath(path, card)).append('\n')
    }
}

private fun songPath(path: String, card: String?) = when {
    card == null || !path.startsWith("$card/") -> path
    path.startsWith("$card/Music/") -> path.removePrefix("$card/Music/")
    else -> "../" + path.removePrefix("$card/")
}

/** A path the card can hold and that isn't [taken]. Two queues can share a name, and names can have any character. */
fun freePath(folder: String, name: String, taken: Set<String>): String {
    val safe = name.replace(Regex("""[\\/:*?"<>|\p{Cntrl}]"""), "_")
    val base = safe.substringBeforeLast('.')
    val end = safe.removePrefix(base)
    val used = taken.map { it.lowercase() }
    return generateSequence(1) { it + 1 }.map { if (it == 1) "$folder/$safe" else "$folder/$base ($it)$end" }.first { it.lowercase() !in used }
}

/** Play counts as a spreadsheet, most played first. */
fun playCountsCsv(plays: PlayCounts, find: (String) -> Track?): String {
    fun cell(text: String) = "\"" + text.replace("\"", "\"\"") + "\""
    val date = SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US)
    return "Title,Artist,Plays,Last played,File\n" + plays.paths.sortedWith(compareBy({ -plays.count(it) }, { it })).joinToString("") { path ->
        val song = find(path)
        val last = date.format(Date(plays.of(path)!!.lastAt))
        "${cell(song?.title ?: path.substringAfterLast('/'))},${cell(song?.artist.orEmpty())},${plays.count(path)},$last,${cell(path)}\n"
    }
}
