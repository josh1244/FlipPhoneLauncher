package com.ham.flipbackup

import org.junit.Assert.assertEquals
import org.junit.Rule
import org.junit.Test
import org.junit.rules.TemporaryFolder
import java.io.File

class NoteFilesTest {
    @get:Rule val folder = TemporaryFolder()

    private fun note(name: String, text: String) = Note(text).apply { this.name = name }
    private fun save(name: String, bytes: ByteArray) = File(folder.root, name).writeBytes(bytes)

    @Test fun onlyTextFilesAreNotesAndOldEncodingsAreRead() {
        save("b.txt", "誕生日\nmilk".toByteArray()); save("a.TXT", "caf\u00e9".toByteArray(Charsets.ISO_8859_1)); save("photo.jpg", byteArrayOf(1))
        val notes = notesIn(folder.root.listFiles()!!)
        assertEquals(listOf("a.TXT", "b.txt"), notes.map { it.name })
        assertEquals(listOf("caf\u00e9", "誕生日\nmilk"), notes.map { it.text })
    }

    @Test fun notesReadBackEvenWhenEmpty() {
        val notes = listOf(note("a.txt", "x\n\ny"), note("b.txt", ""))
        assertEquals(notes, splitNotes(joinNotes(notes)))
        assertEquals(listOf("a.txt", "b.txt"), splitNotes(joinNotes(notes)).map { it.name })
        assertEquals(emptyList<Note>(), splitNotes(joinNotes(emptyList())))
    }

    @Test fun aRestoredNoteNeverReplacesAnother() {
        assertEquals("List (3).txt", freeName("List.txt", setOf("list.txt", "List (2).txt")))
        assertEquals("a note restored under another name isn't missing", emptyList<Note>(), missingFrom(listOf(note("List.txt", "x")), listOf(note("List (2).txt", "x"))))
    }
}
