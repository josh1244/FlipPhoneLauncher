package com.ham.flipbackup

import android.content.Context
import android.util.Log

/** An item that is a list of separate things. Restoring adds the ones the phone lacks and deletes nothing. */
sealed class ListItem<T>(id: String, label: String, private val one: String, private val many: String) : BackupItem(id, label) {
    abstract fun read(context: Context): List<T>

    /** Throws if [saved] is damaged. */
    abstract fun parse(saved: String): List<T>
    abstract fun join(all: List<T>): String

    override fun problem(context: Context) = if (permissions.all { hasPermission(context, it) }) null else "Not allowed"

    override fun export(context: Context): Map<String, String> {
        val all = read(context)
        return if (all.isEmpty()) emptyMap() else mapOf(PLACES.getValue(id) to join(all))
    }

    fun missing(context: Context, saved: String) = missingFrom(parse(saved), read(context))

    override fun question(context: Context, saved: String): RestoreQuestion {
        if (problem(context) != null) return RestoreQuestion("$label needs access first.", "Turn it on in Settings, under What to back up.")
        val total = try { parse(saved).size } catch (e: Exception) {
            Log.e("FlipBackup", "Unreadable $label backup", e)
            0
        }
        if (total == 0) return RestoreQuestion("No $many in this file.", "It may be damaged.")
        val headline = "This backup has ${if (total == 1) "1 $one" else "$total $many"}."
        val missing = missing(context, saved).size
        if (missing == 0) return RestoreQuestion(headline, "They’re all on your phone already, so there’s nothing to add.")
        val verb = if (missing == 1) "isn’t on your phone, or has" else "aren’t on your phone, or have"
        return RestoreQuestion(headline, "$missing $verb changed since. Nothing is deleted.", "Add $missing", "add $missing")
    }
}

/** What's in [backup] with no exact copy in [current], so restoring doesn't duplicate the rest. */
fun <T> missingFrom(backup: List<T>, current: List<T>): List<T> {
    val left = current.groupingBy { it }.eachCount().toMutableMap()
    return backup.filter { one ->
        val copies = left[one] ?: 0
        if (copies > 0) left[one] = copies - 1
        copies == 0
    }
}
