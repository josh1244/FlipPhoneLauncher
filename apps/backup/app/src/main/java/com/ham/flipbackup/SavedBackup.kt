package com.ham.flipbackup

import java.io.File
import java.text.ParseException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

const val CONTACTS = "contacts"
const val CALLS = "calls"
const val CALENDAR = "calendar"
const val NOTES = "notes"
const val LAUNCHER = "launcher"
const val MUSIC = "music"

/** Where each item is in a backup folder. Notes are a folder of text files. Everything outside "Flip apps" is for other apps and phones to use. */
val PLACES = mapOf(
    CONTACTS to "contacts.vcf", CALLS to "calls.xml", CALENDAR to "calendar.ics", NOTES to "Notes",
    LAUNCHER to "Flip apps/launcher.json", MUSIC to "Flip apps/flip-music.json",
)

/** One backup on the card. [files] are the items it holds. */
class SavedBackup(val time: Long, val files: Map<String, File>) {
    fun text(id: String): String = files.getValue(id).let { if (it.isDirectory) joinNotes(notesIn(it.listFiles().orEmpty())) else it.readText() }
}

/** The same text for an item that's about to be saved, or null if [files] doesn't have it. */
fun textToSave(id: String, files: Map<String, String>): String? {
    val place = PLACES.getValue(id)
    if (id != NOTES) return files[place]
    val notes = files.filterKeys { it.startsWith("$place/") }.map { (path, text) -> Note(text).apply { name = path.removePrefix("$place/") } }
    return if (notes.isEmpty()) null else joinNotes(notes.sortedBy { it.name })
}

private fun nameDate() = SimpleDateFormat("yyyy-MM-dd HH-mm-ss", Locale.US)

/** Sorts by date and is safe on any card, which can't have colons in names. */
fun backupName(ms: Long): String = nameDate().format(Date(ms))

/** Null unless [name] is exactly a date. */
fun backupTime(name: String): Long? =
    try { nameDate().parse(name)?.time?.takeIf { backupName(it) == name } } catch (e: ParseException) { null }

/** Every backup in [folder] but [unfinished], newest first, including those made by the launcher and Flip Music themselves. */
fun findBackups(folder: File, unfinished: String? = null): List<SavedBackup> {
    fun list(name: String = "") = File(folder, name).listFiles().orEmpty().asList()
    fun one(name: String, places: Map<String, File>) = backupTime(name)?.let { time ->
        places.filterValues { it.exists() }.takeIf { it.isNotEmpty() }?.let { SavedBackup(time, it) }
    }
    val whole = list().filter { it.name != unfinished }.mapNotNull { dir ->
        one(dir.name, mapOf(MUSIC to File(dir, "backup.json")).filterValues { it.isFile } + PLACES.mapValues { File(dir, it.value) }.filterValues { it.isFile || !it.list().isNullOrEmpty() })
    }
    val launcher = list("Launcher").mapNotNull { one(it.name, mapOf(LAUNCHER to File(it, "backup.json"))) }
    val contacts = list("Contacts").mapNotNull { if (it.extension == "vcf") one(it.nameWithoutExtension, mapOf(CONTACTS to it)) else null }
    return (whole + launcher + contacts).sortedByDescending { it.time }
}

private val MADE_AT = Regex(""""made":\s*\d+""")

/** Whether two saved copies hold the same data. Flip Music notes when each was made, which doesn't count. */
fun sameData(a: String, b: String) = a.replace(MADE_AT, "") == b.replace(MADE_AT, "")
