package com.ham.flipphonelauncher.settings

import android.content.Context
import com.ham.flipphonelauncher.util.AppMenuStorage

/** Collects and puts back what a [LauncherBackup] holds. */
object LauncherData {
    fun collect(context: Context): LauncherBackup? {
        val layout = AppMenuStorage.savedLayout(context) ?: return null
        @Suppress("UNCHECKED_CAST")
        val keys = directionKeys(context).all.filterValues { it is String } as Map<String, String>
        return LauncherBackup(layout, menuPrefs(context).getBoolean("grid_mode", false), keys)
    }

    fun restore(context: Context, backup: LauncherBackup): Boolean {
        if (!AppMenuStorage.replaceLayout(context, backup.layout)) return false
        menuPrefs(context).edit().putBoolean("grid_mode", backup.gridMode).apply()
        directionKeys(context).edit().clear().apply { backup.directionKeys.forEach { (key, app) -> putString(key, app) } }.apply()
        return true
    }

    private fun menuPrefs(context: Context) = context.getSharedPreferences("launcher_prefs", Context.MODE_PRIVATE)
    private fun directionKeys(context: Context) = context.getSharedPreferences("dpad_shortcuts", Context.MODE_PRIVATE)
}
