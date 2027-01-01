package com.ham.flipmusic

import android.content.ContentUris
import android.content.Context
import android.net.Uri
import android.provider.MediaStore
import android.util.Log
import java.io.File

data class Track(
    val id: Long, val path: String, val title: String, val artist: String, val album: String,
    val albumId: Long, val number: Int, val durationMs: Int, val added: Long,
    val year: Int = 0, val albumArtist: String = "",
) {
    val folder: String get() = path.substringBeforeLast('/')
    val uri: Uri get() = ContentUris.withAppendedId(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, id)
}

/** A named set of songs: an artist, album, folder or playlist. */
class Group(val key: String, val name: String, val tracks: List<Track>)

/** Sorts like an iPod: ignores case and a leading article. */
fun sortKey(s: String): String {
    val t = s.trim().lowercase()
    for (a in listOf("the ", "a ", "an ")) if (t.length > a.length && t.startsWith(a)) return t.substring(a.length)
    return t
}

private val RECORDER_FOLDERS = setOf("sound recorder", "soundrecorder", "voice recorder", "recordings", "call recordings")

private val CARD_ID = Regex("[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}")

/** Android names loose files' folder and album after the card's ID, or "0" for the phone. */
fun folderLabel(path: String): String {
    val name = path.substringAfterLast('/')
    return if (CARD_ID.matches(name)) "SD card" else if (path == "/storage/emulated/0") "Phone" else name
}

fun isRecording(path: String) = path.lowercase().split('/').any { it in RECORDER_FOLDERS }

private val ALERT_FOLDERS = setOf("ringtones", "notifications", "alarms")

fun isAlertSound(path: String) = path.lowercase().split('/').any { it in ALERT_FOLDERS }

/** A ringtone, alarm or notification sound Android knows about. */
class AlertSound(val title: String, val durationMs: Int)

/** Copies of alert sounds outside those folders count as music to Android, e.g. "Ahead (Alarm)". */
fun isAlertCopy(title: String, durationMs: Int, alerts: List<AlertSound>) =
    alerts.any { it.durationMs == durationMs && title.startsWith(it.title, ignoreCase = true) }

class Library(all: List<Track> = emptyList(), val systemPlaylists: List<Group> = emptyList()) {
    private val byPath = all.associateBy { it.path }

    // Voice memos stay reachable under Folders but never land in Songs or Shuffle.
    val songs = all.filterNot { isRecording(it.path) }.sortedBy { sortKey(it.title) }
    val artists = songs.groupBy { it.artist }.map { (n, t) -> Group("artist:$n", n, t) }.sortedBy { sortKey(it.name) }
    val albums = albumsOf(songs)
    val folders = folderTrees(all)
    val recent = songs.sortedByDescending { it.added }.take(100)

    // Lists redraw often, so each order is worked out once.
    private val songOrders = HashMap<Order, List<Track>>()
    fun songsBy(order: Order) = songOrders.getOrPut(order) { sortTracks(songs, order) }

    fun folder(path: String) = folders.firstNotNullOfOrNull { it.find(path) }

    /** Tells same-named folders apart in Queues, e.g. "CD1 (Jazz)". */
    fun folderTitle(path: String): String {
        val name = folderLabel(path)
        val twins = byPath.values.map { it.folder }.distinct().count { folderLabel(it) == name }
        return if (twins > 1) "$name (${folderLabel(path.substringBeforeLast('/'))})" else name
    }

    /** Every song Android lists, voice memos included. */
    val tracks: Collection<Track> get() = byPath.values

    fun find(path: String?) = byPath[path]
    fun findAll(paths: List<String>) = paths.mapNotNull { byPath[it] }

    companion object {
        fun albumsOf(tracks: List<Track>) = tracks.groupBy { it.albumId }.map { (id, t) ->
            Group("album:$id", t[0].album, t.sortedWith(compareBy({ it.number }, { sortKey(it.title) })))
        }.sortedBy { sortKey(it.name) }

        fun load(context: Context): Library {
            val found = ArrayList<Track>()
            val alerts = loadAlerts(context)
            val m = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI
            val cols = arrayOf("_id", "_data", "title", "artist", "album", "album_id", "track", "duration", "date_added", "year", "album_artist")
            // is_music is blank, not 1, for files Android first saw as plain files over USB.
            context.contentResolver.query(m, cols + "is_music", "is_music != 0 OR is_music IS NULL", null, null)?.use { c ->
                while (c.moveToNext()) {
                    val path = c.getString(1) ?: continue
                    val title = c.getString(2) ?: File(path).name
                    if (c.isNull(11) && isAlertSound(path) || isAlertCopy(title, c.getInt(7), alerts)) continue
                    found += Track(
                        c.getLong(0), path, title,
                        known(c.getString(3), "Unknown artist"), folderLabel(known(c.getString(4), "Unknown album")),
                        c.getLong(5), c.getInt(6), c.getInt(7), c.getLong(8), c.getInt(9), c.getString(10) ?: ""
                    )
                }
            }
            val tracks = joinSplitAlbums(found)
            return Library(tracks, loadPlaylists(context, tracks.associateBy { it.id }))
        }

        private fun loadAlerts(context: Context): List<AlertSound> {
            val sounds = ArrayList<AlertSound>()
            for (uri in listOf(MediaStore.Audio.Media.INTERNAL_CONTENT_URI, MediaStore.Audio.Media.EXTERNAL_CONTENT_URI)) {
                context.contentResolver.query(uri, arrayOf("title", "duration"), "is_music = 0 AND (is_alarm != 0 OR is_ringtone != 0 OR is_notification != 0)", null, null)?.use { c ->
                    while (c.moveToNext()) if (!c.getString(0).isNullOrBlank() && c.getInt(1) > 0) sounds += AlertSound(c.getString(0), c.getInt(1))
                }
            }
            return sounds
        }

        private fun known(s: String?, fallback: String) = if (s.isNullOrBlank() || s == "<unknown>") fallback else s

        /** Playlists Android already knows about, including .m3u files it scanned. */
        @Suppress("DEPRECATION")
        private fun loadPlaylists(context: Context, byId: Map<Long, Track>): List<Group> = try {
            val out = ArrayList<Group>()
            val r = context.contentResolver
            r.query(MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI, arrayOf("_id", "name"), null, null, "name")?.use { p ->
                while (p.moveToNext()) {
                    val members = ArrayList<Track>()
                    val uri = MediaStore.Audio.Playlists.Members.getContentUri("external", p.getLong(0))
                    r.query(uri, arrayOf("audio_id"), null, null, "play_order")?.use { c ->
                        while (c.moveToNext()) byId[c.getLong(0)]?.let { members += it }
                    }
                    if (members.isNotEmpty()) out += Group("system:${p.getLong(0)}", p.getString(1) ?: "Playlist", members)
                }
            }
            out
        } catch (e: Exception) {
            Log.w("FlipMusic", "Couldn't read system playlists", e)
            emptyList()
        }
    }
}
