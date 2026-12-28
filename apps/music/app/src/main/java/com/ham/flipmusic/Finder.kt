package com.ham.flipmusic

import android.content.Context
import android.media.MediaScannerConnection
import android.provider.MediaStore
import android.util.Log
import java.io.File

private val AUDIO = setOf("mp3", "m4a", "aac", "flac", "ogg", "oga", "opus", "wav", "mka", "mid")

/** Every audio file under [root], skipping hidden folders, app data and anything marked .nomedia. */
fun findAudio(root: File): List<String> = root.walkTopDown()
    .onEnter { it == root || !(it.name.startsWith(".") || (it.name == "Android" && it.parentFile == root) || File(it, ".nomedia").exists()) }
    .filter { it.extension.lowercase() in AUDIO && !it.name.startsWith(".") && it.isFile }
    .map { it.path }.toList()

/**
 * Asks Android to index songs it missed. Files synced over USB can be listed as plain files,
 * not audio, which hides them from every music app.
 */
class Finder(private val context: Context) {
    // A file Android refuses to index is tried once per run, unless it changes.
    private val tried = HashSet<String>()

    fun findMissed() {
        val known = HashSet<String>()
        context.contentResolver.query(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, arrayOf("_data"), null, null, null)?.use {
            while (it.moveToNext()) it.getString(0)?.let(known::add)
        }
        val roots = context.getExternalFilesDirs(null).filterNotNull().map { File(it.path.substringBefore("/Android/")) }
        val missed = roots.flatMap(::findAudio).filter { it !in known && tried.add("$it ${File(it).lastModified()}") }
        if (missed.isEmpty()) return
        Log.i("FlipMusic", "Indexing ${missed.size} songs")
        // The library's content observer picks up the results.
        MediaScannerConnection.scanFile(context, missed.toTypedArray(), null, null)
    }
}
