package com.ham.flipbackup

import android.Manifest
import android.content.Context
import android.media.MediaScannerConnection
import android.os.Environment
import java.io.File
import java.io.IOException

/** What the phone's Note app shows: the text files in Note on the phone itself. */
object NotesItem : ListItem<Note>(NOTES, "Notes", "note", "notes") {
    override val permissions = listOf(Manifest.permission.READ_EXTERNAL_STORAGE, Manifest.permission.WRITE_EXTERNAL_STORAGE)

    @Suppress("DEPRECATION")
    private val folder get() = File(Environment.getExternalStorageDirectory(), "Note")

    override fun read(context: Context): List<Note> {
        if (!folder.exists()) return emptyList()
        return notesIn(folder.listFiles() ?: throw IOException("Couldn't list ${folder.path}"))
    }

    override fun export(context: Context) = read(context).associate { "${PLACES.getValue(NOTES)}/${it.name}" to it.text }
    override fun parse(saved: String) = splitNotes(saved)
    override fun join(all: List<Note>) = joinNotes(all)

    override fun restore(context: Context, saved: String): String {
        val notes = missing(context, saved)
        if (!folder.isDirectory && !folder.mkdirs()) throw IOException("Couldn't create ${folder.path}")
        val paths = notes.map { note ->
            val file = File(folder, freeName(note.name, folder.list().orEmpty().toSet()))
            file.writeText(note.text)
            file.path
        }
        // The Note app only lists files Android has indexed as text.
        if (paths.isNotEmpty()) MediaScannerConnection.scanFile(context.applicationContext, paths.toTypedArray(), Array(paths.size) { "text/plain" }, null)
        val left = missing(context, saved).size
        if (left > 0) throw IOException("$left of ${notes.size} notes weren't added")
        return "added ${notes.size}"
    }
}
