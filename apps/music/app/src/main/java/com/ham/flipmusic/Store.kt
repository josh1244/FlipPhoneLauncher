package com.ham.flipmusic

import android.content.Context
import android.util.AtomicFile
import android.util.Log
import org.json.JSONArray
import java.io.File
import java.util.concurrent.Executors

/** Saves queues, playlists and play counts as JSON; the often-changing play positions go in preferences. */
class Store(context: Context) {
    private val prefs = context.getSharedPreferences("state", Context.MODE_PRIVATE)
    private val queueFile = AtomicFile(File(context.filesDir, "queues.json"))
    private val playlistFile = AtomicFile(File(context.filesDir, "playlists.json"))
    private val playsFile = AtomicFile(File(context.filesDir, "plays.json"))
    private val songIndexFile = AtomicFile(File(context.filesDir, "songs.json"))
    private val disk = Executors.newSingleThreadExecutor()

    var repeat: Repeat
        get() = Repeat.values().getOrElse(prefs.getInt("repeat", 0)) { Repeat.OFF }
        set(v) = prefs.edit().putInt("repeat", v.ordinal).apply()

    var pauseAtZeroVolume: Boolean
        get() = prefs.getBoolean("pause_at_zero_volume", true)
        set(v) = prefs.edit().putBoolean("pause_at_zero_volume", v).apply()

    var coverBackground: Boolean
        get() = prefs.getBoolean("cover_background", true)
        set(v) = prefs.edit().putBoolean("cover_background", v).apply()

    var outerScreen: Boolean
        get() = prefs.getBoolean("outer_screen", false)
        set(v) = prefs.edit().putBoolean("outer_screen", v).apply()

    fun order(list: SortedList): Order {
        val saved = prefs.getString("sort_${list.name}", null)
        val by = list.choices.find { it.name == saved } ?: return Order(list.choices[0])
        return Order(by, prefs.getBoolean("down_${list.name}", by.down))
    }

    fun setOrder(list: SortedList, order: Order) =
        prefs.edit().putString("sort_${list.name}", order.by.name).putBoolean("down_${list.name}", order.down).apply()

    fun loadQueues() = QueueBook(read(queueFile) { text ->
        val a = JSONArray(text)
        MutableList(a.length()) {
            val o = a.getJSONObject(it)
            val id = o.getLong("id")
            PlayQueue.fromJson(o, prefs.getInt("index_$id", 0), prefs.getInt("pos_$id", 0))
        }
    } ?: mutableListOf())

    fun loadPlaylists() = read(playlistFile) { Playlists(it) } ?: Playlists()

    private fun isPlace(key: String) = key.startsWith("index_") || key.startsWith("pos_")

    /** Every preference except queue positions, which a backup keeps with their queue. */
    fun settings(): Map<String, Any> = prefs.all.filterKeys { !isPlace(it) }.mapNotNull { (k, v) -> v?.let { k to it } }.toMap()

    fun restoreSettings(settings: Map<String, Any>) {
        val edit = prefs.edit()
        prefs.all.keys.filterNot { isPlace(it) }.forEach { edit.remove(it) }
        settings.forEach { (key, value) ->
            when (value) {
                is Int -> edit.putInt(key, value)
                is Boolean -> edit.putBoolean(key, value)
                is String -> edit.putString(key, value)
            }
        }
        edit.apply()
    }

    fun loadPlays() = read(playsFile) { PlayCounts(it) } ?: PlayCounts()

    fun loadSongIndex() = read(songIndexFile) { SongIndex(it) } ?: SongIndex()

    fun saveSongIndex(index: SongIndex) = write(songIndexFile, index.toJson())

    fun saveQueues(book: QueueBook) {
        val text = JSONArray(book.queues.map { it.toJson() }).toString()
        val live = book.queues.map { it.id.toString() }.toSet()
        val edit = prefs.edit()
        prefs.all.keys.filter { isPlace(it) && it.substringAfter('_') !in live }
            .forEach { edit.remove(it) }
        book.queues.forEach { edit.putInt("index_${it.id}", it.index).putInt("pos_${it.id}", it.positionMs) }
        edit.apply()
        write(queueFile, text)
    }

    fun savePosition(q: PlayQueue) =
        prefs.edit().putInt("index_${q.id}", q.index).putInt("pos_${q.id}", q.positionMs).apply()

    fun savePlaylists(p: Playlists) = write(playlistFile, p.toJson())

    fun savePlays(p: PlayCounts) = write(playsFile, p.toJson())

    private fun <T> read(file: AtomicFile, parse: (String) -> T): T? = try {
        if (file.baseFile.exists()) parse(String(file.readFully())) else null
    } catch (e: Exception) {
        Log.e("FlipMusic", "Couldn't read ${file.baseFile.name}", e)
        // Keep the unreadable copy rather than overwriting it on the next save.
        file.baseFile.copyTo(File(file.baseFile.path + ".bad"), overwrite = true)
        null
    }

    private fun write(file: AtomicFile, text: String) = disk.execute {
        try {
            val out = file.startWrite()
            try { out.write(text.toByteArray()); file.finishWrite(out) } catch (e: Exception) { file.failWrite(out); throw e }
        } catch (e: Exception) {
            Log.e("FlipMusic", "Couldn't save ${file.baseFile.name}", e)
        }
    }
}
