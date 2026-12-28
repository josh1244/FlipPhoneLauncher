package com.ham.flipbackup

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.os.Bundle
import android.os.ParcelFileDescriptor
import org.json.JSONObject
import java.io.File
import java.io.IOException

/** What restoring an item would do. Without an [action] there is nothing to choose. */
class RestoreQuestion(val headline: String, val detail: String, val action: String? = null, val summary: String = "")

/** One thing that can be backed up. Its slow calls belong off the main thread. */
sealed class BackupItem(val id: String, val label: String) {
    /** Null when it can be backed up. */
    abstract fun problem(context: Context): String?

    /** Files by path in the backup folder. Empty if there is nothing to save. */
    abstract fun export(context: Context): Map<String, String>
    abstract fun question(context: Context, saved: String): RestoreQuestion
}

object ContactsItem : BackupItem(CONTACTS, "Contacts") {
    override fun problem(context: Context) = if (hasPermission(context, Manifest.permission.READ_CONTACTS)) null else "Not allowed"

    override fun export(context: Context): Map<String, String> {
        val cards = readContacts(context)
        return if (cards.isEmpty()) emptyMap() else mapOf(PLACES.getValue(CONTACTS) to joinVCards(cards))
    }

    fun missing(context: Context, saved: String) = missingVCards(splitVCards(saved), readContacts(context))

    override fun question(context: Context, saved: String): RestoreQuestion {
        val total = splitVCards(saved).size
        val headline = "This backup has ${if (total == 1) "1 contact" else "$total contacts"}."
        if (total == 0) return RestoreQuestion("No contacts in this file.", "It may be damaged.")
        val missing = missing(context, saved).size
        if (missing == 0) return RestoreQuestion(headline, "They’re all on your phone already, so there’s nothing to add.")
        val verb = if (missing == 1) "isn’t on your phone, or has" else "aren’t on your phone, or have"
        return RestoreQuestion(headline, "$missing $verb changed since. Nothing is deleted.", "Add $missing", "add $missing")
    }
}

/** An app of ours that shares its own data. It checks that the asker really is this app. */
class AppItem(id: String, label: String, private val packageName: String, private val replaces: String) : BackupItem(id, label) {
    private val authority = "$packageName.backup"

    override fun problem(context: Context): String? {
        val manager = context.packageManager
        try {
            manager.getPackageInfo(packageName, 0)
        } catch (e: PackageManager.NameNotFoundException) {
            return NOT_INSTALLED
        }
        return if (manager.resolveContentProvider(authority, 0) == null) "Needs update" else null
    }

    override fun export(context: Context): Map<String, String> {
        @Suppress("DEPRECATION")
        val file = ask(context, "export", null).getParcelable<ParcelFileDescriptor>("file") ?: throw IOException("$label sent no file")
        val files = JSONObject(ParcelFileDescriptor.AutoCloseInputStream(file).use { String(it.readBytes()) })
        return files.keys().asSequence().associate { (if (it == "data") PLACES.getValue(id) else it) to files.getString(it) }
    }

    override fun question(context: Context, saved: String): RestoreQuestion {
        problem(context)?.let { return RestoreQuestion("$label can’t be restored.", if (it == NOT_INSTALLED) "It isn’t installed." else "Update it first.") }
        val holds = try { ask(context, "describe", saved).getString("text").orEmpty() } catch (e: IOException) {
            return RestoreQuestion("$label can’t be restored.", "This copy is damaged.")
        }
        return RestoreQuestion(replaces, "The backup has $holds", "Replace", "replace")
    }

    fun restore(context: Context, saved: String) { ask(context, "restore", saved) }

    private fun ask(context: Context, method: String, data: String?): Bundle {
        val client = context.contentResolver.acquireUnstableContentProviderClient(authority) ?: throw IOException("$label isn't sharing its data")
        client.use {
            val file = data?.let { sendable(context, it) }
            val answer = file.use { client.call(method, null, file?.let { Bundle().apply { putParcelable("file", it) } }) }
                ?: throw IOException("$label gave no answer to $method")
            answer.getString("error")?.let { throw IOException("$label couldn't $method: $it") }
            return answer
        }
    }

    private fun sendable(context: Context, text: String): ParcelFileDescriptor {
        val file = File.createTempFile("restore", null, context.cacheDir)
        try {
            file.writeText(text)
            return ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY)
        } finally {
            file.delete()
        }
    }

    companion object {
        const val NOT_INSTALLED = "Not installed"
    }
}

/** In the order they're listed and asked about. */
fun backupItems(context: Context): List<BackupItem> = listOf(
    ContactsItem,
    AppItem(LAUNCHER, "Launcher", context.getString(R.string.launcher_package), "Replaces your current layout."),
    AppItem(MUSIC, "Flip Music", "com.ham.flipmusic", "Replaces what Flip Music has. Songs aren’t touched."),
)

fun hasPermission(context: Context, name: String) = context.checkSelfPermission(name) == PackageManager.PERMISSION_GRANTED
