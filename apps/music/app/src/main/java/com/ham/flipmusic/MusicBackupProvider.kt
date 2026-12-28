package com.ham.flipmusic

import java.util.concurrent.FutureTask
import java.util.concurrent.TimeUnit

private const val WAIT_SECONDS = 20L

/** Flip Music's queues, playlists, play counts and settings, for Flip Backup. */
class MusicBackupProvider : BackupSharing() {
    override fun export(): Map<String, String> {
        val app = context!!.app
        // The song list gives playlist files their titles, but isn't there without the storage permission.
        val task = FutureTask { app.backupFiles() }
        app.onMain { if (app.hasPermission()) app.whenReady { task.run() } else task.run() }
        return task.get(WAIT_SECONDS, TimeUnit.SECONDS)
    }

    override fun describe(data: String) = Backup.fromJson(data).summary()

    override fun restore(data: String) {
        val app = context!!.app
        val backup = Backup.fromJson(data)
        val task = FutureTask { app.restore(backup) }
        app.onMain { task.run() }
        task.get(WAIT_SECONDS, TimeUnit.SECONDS)
    }
}
