package com.ham.flipphonelauncher.settings

import org.json.JSONObject
import java.text.ParseException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

private const val FORMAT = 1

/** The App Menu layout, list or grid, and the Home direction keys. Apps and Android permissions aren't in it. */
class LauncherBackup(val layout: String, val gridMode: Boolean, val directionKeys: Map<String, String>) {
    fun toJson(): String = JSONObject()
        .put("flip_launcher_backup", FORMAT)
        .put("layout", JSONObject(layout)).put("grid_mode", gridMode).put("direction_keys", JSONObject(directionKeys))
        .toString(2)

    companion object {
        /** Throws unless the whole file is usable, so a bad one never replaces anything. */
        fun fromJson(text: String): LauncherBackup {
            val all = JSONObject(text)
            val format = all.optInt("flip_launcher_backup")
            require(format == FORMAT) { "Backup format is $format, expected $FORMAT" }
            val layout = all.getJSONObject("layout")
            val folders = layout.getJSONObject("folders")
            require(folders.length() > 0) { "Backup has 0 folders, expected at least 1" }
            for (id in folders.keys()) {
                requireNotNull(id.toIntOrNull()) { "Folder id is \"$id\", expected a number" }
                val apps = folders.getJSONObject(id).getJSONArray("apps")
                for (i in 0 until apps.length()) apps.getJSONObject(i).getString("key")
            }
            val keys = all.getJSONObject("direction_keys")
            return LauncherBackup(layout.toString(), all.getBoolean("grid_mode"), keys.keys().asSequence().associateWith { keys.getString(it) })
        }
    }
}

private fun folderDate() = SimpleDateFormat("yyyy-MM-dd HH-mm-ss", Locale.US)

/** Sorts by date and is safe on any card, which can't have colons in names. */
fun backupName(ms: Long): String = folderDate().format(Date(ms))

fun backupTime(name: String): Long? = try { folderDate().parse(name)?.time } catch (e: ParseException) { null }
