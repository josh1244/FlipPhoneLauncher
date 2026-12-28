package com.ham.flipbackup

import java.io.File
import java.text.ParseException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

const val CONTACTS = "contacts"
const val CALLS = "calls"
const val CALENDAR = "calendar"
const val LAUNCHER = "launcher"
const val MUSIC = "music"

/** Where each item is in a backup folder. Everything outside "Flip apps" is for other apps and phones to use. */
val PLACES = mapOf(
    CONTACTS to "contacts.vcf", CALLS to "calls.xml", CALENDAR to "calendar.ics",
    LAUNCHER to "Flip apps/launcher.json", MUSIC to "Flip apps/flip-music.json",
)

/** One backup on the card. [files] are the items it holds. */
class SavedBackup(val time: Long, val files: Map<String, File>)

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
        places.filterValues { it.isFile }.takeIf { it.isNotEmpty() }?.let { SavedBackup(time, it) }
    }
    val whole = list().filter { it.name != unfinished }.mapNotNull { dir ->
        one(dir.name, mapOf(MUSIC to File(dir, "backup.json")).filterValues { it.isFile } + PLACES.mapValues { File(dir, it.value) }.filterValues { it.isFile })
    }
    val launcher = list("Launcher").mapNotNull { one(it.name, mapOf(LAUNCHER to File(it, "backup.json"))) }
    val contacts = list("Contacts").mapNotNull { if (it.extension == "vcf") one(it.nameWithoutExtension, mapOf(CONTACTS to it)) else null }
    return (whole + launcher + contacts).sortedByDescending { it.time }
}

private val MADE_AT = Regex(""""made":\s*\d+""")

/** Whether two saved copies hold the same data. Flip Music notes when each was made, which doesn't count. */
fun sameData(a: String, b: String) = a.replace(MADE_AT, "") == b.replace(MADE_AT, "")
