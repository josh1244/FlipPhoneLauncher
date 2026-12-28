package com.ham.flipphonelauncher.settings

import com.ham.flipphonelauncher.util.AppMenuStorage
import kotlinx.coroutines.runBlocking

/** The launcher's layout and shortcuts, for Flip Backup. */
class LauncherBackupProvider : BackupSharing() {
    override fun export(): Map<String, String> {
        // Saves the starting layout if the App Menu has never been opened.
        runBlocking { AppMenuStorage.loadApplications(context!!) }
        val backup = checkNotNull(LauncherData.collect(context!!)) { "No saved layout, expected launcher_config.json" }
        return mapOf(DATA to backup.toJson())
    }

    override fun describe(data: String) = LauncherBackup.fromJson(data).summary()

    override fun restore(data: String) {
        check(LauncherData.restore(context!!, LauncherBackup.fromJson(data))) { "Couldn't save the layout" }
    }
}
