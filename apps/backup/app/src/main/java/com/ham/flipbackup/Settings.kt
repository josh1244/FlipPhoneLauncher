package com.ham.flipbackup

import android.annotation.SuppressLint
import android.content.Context

/** What to back up, and how often to do it automatically. */
class Settings(context: Context) {
    private val prefs = context.getSharedPreferences("settings", Context.MODE_PRIVATE)

    var schedule: Schedule
        get() = Schedule.values().find { it.name == prefs.getString("schedule", null) } ?: Schedule.DAILY
        set(v) = prefs.edit().putString("schedule", v.name).apply()

    /** The folder being written, so one cut short is never offered. Saved at once, in case the battery comes out. */
    var writing: String?
        get() = prefs.getString("writing", null)
        @SuppressLint("ApplySharedPref")
        set(v) { prefs.edit().putString("writing", v).commit() }

    /** Stored as what's off, so an item added in a later version starts on. */
    fun isOn(item: BackupItem) = !prefs.getBoolean("skip_${item.id}", false)
    fun setOn(item: BackupItem, on: Boolean) = prefs.edit().putBoolean("skip_${item.id}", !on).apply()
}
