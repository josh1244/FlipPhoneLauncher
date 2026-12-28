package com.ham.flipbackup

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Rule
import org.junit.Test
import org.junit.rules.TemporaryFolder
import java.io.File

class SavedBackupTest {
    @get:Rule val card = TemporaryFolder()

    private fun save(path: String) = File(card.root, path).apply { parentFile!!.mkdirs(); writeText("x") }

    @Test fun findsNewBackupsAndThoseTheAppsMadeThemselves() {
        save("2026-12-28 15-00-00/contacts.vcf"); save("2026-12-28 15-00-00/Flip apps/launcher.json"); save("2026-12-28 15-00-00/Flip apps/flip-music.json")
        save("2026-12-28 12-41-50/backup.json")
        save("Launcher/2026-12-28 13-41-04/backup.json")
        save("Contacts/2026-12-28 14-20-26.vcf")
        val found = findBackups(card.root)
        assertEquals(listOf(setOf(MUSIC, CONTACTS, LAUNCHER), setOf(CONTACTS), setOf(LAUNCHER), setOf(MUSIC)), found.map { it.files.keys })
        assertEquals("flip-music.json", found[0].files.getValue(MUSIC).name)
        assertEquals("2026-12-28 14-20-26", backupName(found[1].time))
    }

    @Test fun aFolderOfNotesIsOneItem() {
        save("2026-12-28 15-00-00/Notes/b.txt"); save("2026-12-28 15-00-00/Notes/a.txt"); File(card.root, "2026-12-28 16-00-00/Notes").mkdirs()
        val found = findBackups(card.root).single()
        assertEquals(setOf(NOTES), found.files.keys)
        assertEquals(textToSave(NOTES, mapOf("Notes/b.txt" to "x", "Notes/a.txt" to "x", "contacts.vcf" to "y")), found.text(NOTES))
        assertNull(textToSave(NOTES, mapOf("contacts.vcf" to "y")))
    }

    @Test fun unfinishedAndUnrelatedFoldersAreNotBackups() {
        save("2026-12-28 15-00-00/contacts.vcf"); save("2026-12-28 16-00-00/.nomedia"); save("Photos/contacts.vcf"); save("notes.txt")
        assertEquals(0, findBackups(card.root, unfinished = "2026-12-28 15-00-00").size)
        assertEquals(1, findBackups(card.root).size)
        assertEquals(0, findBackups(File(card.root, "nowhere")).size)
    }

    @Test fun backupNamesReadBackOnlyWhenExact() {
        assertEquals(1_798_480_000_000, backupTime(backupName(1_798_480_000_000)))
        assertNull(backupTime("2026-12-28 15-00-00 unfinished")); assertNull(backupTime("contacts_old"))
    }

    @Test fun onlyRealChangesMakeANewBackup() {
        assertTrue(sameData("""{"made":1,"queues":[]}""", """{"made":2,"queues":[]}"""))
        assertFalse(sameData("""{"made":1,"queues":[]}""", """{"made":1,"queues":[1]}"""))
    }
}
