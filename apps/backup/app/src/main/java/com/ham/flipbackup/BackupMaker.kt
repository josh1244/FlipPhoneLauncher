package com.ham.flipbackup

import android.content.Context
import android.util.Log

/** [missed] are the items that should have been saved but weren't. */
class BackupOutcome(val message: String, val ok: Boolean, val missed: Set<String> = emptySet())

/** Saves [items] into one new folder, unless the newest backup of the same items already matches. Slow. */
@Synchronized
fun makeBackup(context: Context, items: List<BackupItem>): BackupOutcome {
    val card = BackupCard(context)
    if (!card.hasCard) return BackupOutcome("No SD card", false, items.ids())
    if (!card.canWrite) return BackupOutcome("Needs access to the SD card", false, items.ids())
    val wanted = items.filter { it.problem(context) != AppItem.NOT_INSTALLED }
    if (wanted.isEmpty()) return BackupOutcome("Nothing chosen to back up", false)

    val files = LinkedHashMap<String, String>()
    val missed = ArrayList<BackupItem>()
    for (item in wanted) try {
        item.problem(context)?.let { throw IllegalStateException("${item.label}: $it") }
        files += item.export(context)
    } catch (e: Exception) {
        Log.e("FlipBackup", "Couldn't export ${item.label}", e)
        missed += item
    }
    val names = missed.joinToString(" or ") { it.label }
    if (files.isEmpty()) return if (missed.isEmpty()) BackupOutcome("Nothing to back up yet", true) else BackupOutcome("Couldn't back up $names", false, missed.ids())

    val saved = try {
        val same = matchesNewest(card, files)
        if (!same) card.write(backupName(System.currentTimeMillis()), files)
        !same
    } catch (e: Exception) {
        Log.e("FlipBackup", "Couldn't write the backup", e)
        return BackupOutcome("Couldn't write to the SD card", false, items.ids())
    }
    return when {
        missed.isNotEmpty() -> BackupOutcome("Saved without $names", false, missed.ids())
        saved -> BackupOutcome("Backup saved", true)
        else -> BackupOutcome("Already up to date", true)
    }
}

private fun List<BackupItem>.ids() = map { it.id }.toSet()

private fun matchesNewest(card: BackupCard, files: Map<String, String>): Boolean {
    val newest = card.backups.firstOrNull() ?: return false
    val new = PLACES.keys.mapNotNull { id -> textToSave(id, files)?.let { id to it } }.toMap()
    return newest.files.keys == new.keys && new.all { (id, text) -> sameData(newest.text(id), text) }
}
