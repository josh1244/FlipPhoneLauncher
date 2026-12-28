package com.ham.flipbackup

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent

private const val CHANNEL = "problems"
private const val NOTICE = 1

/** Says so when an automatic backup can't be made, and clears itself once one works. */
object FailureNotice {
    fun update(context: Context, outcome: BackupOutcome) {
        val manager = context.getSystemService(NotificationManager::class.java)
        if (outcome.ok) return manager.cancel(NOTICE)
        manager.createNotificationChannel(NotificationChannel(CHANNEL, "Backup problems", NotificationManager.IMPORTANCE_LOW))
        val open = PendingIntent.getActivity(context, 0, Intent(context, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE)
        manager.notify(NOTICE, Notification.Builder(context, CHANNEL).setSmallIcon(R.drawable.ic_notice)
            .setContentTitle("Backup incomplete").setContentText(outcome.message).setContentIntent(open).setAutoCancel(true).build())
    }
}
