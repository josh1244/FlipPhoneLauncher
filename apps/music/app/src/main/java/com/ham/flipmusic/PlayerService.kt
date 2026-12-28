package com.ham.flipmusic

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.graphics.drawable.Icon
import android.os.IBinder
import android.view.KeyEvent

/** Keeps the app alive while music plays and shows the playback notification. */
class PlayerService : Service() {
    private val player get() = app.player
    private val manager get() = getSystemService(NotificationManager::class.java)
    private var foreground = false

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        manager.createNotificationChannel(
            NotificationChannel(CHANNEL, "Playback", NotificationManager.IMPORTANCE_LOW).apply { setShowBadge(false) })
        player.onService = ::update
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        // Android requires this after every startForegroundService, even if playback stopped meanwhile.
        startForeground(1, notification())
        foreground = true
        when (intent?.action) {
            TOGGLE -> player.toggle()
            NEXT -> player.next()
            PREVIOUS -> player.previous()
        }
        update()
        return START_NOT_STICKY
    }

    private fun update() {
        if (player.playing && foreground) manager.notify(1, notification())
        else if (foreground) {
            // Paused: leave a dismissible notification behind.
            stopForeground(STOP_FOREGROUND_DETACH)
            foreground = false
            manager.notify(1, notification())
        } else if (manager.activeNotifications.any { it.id == 1 }) manager.notify(1, notification())
    }

    private fun notification(): Notification {
        val t = player.track
        val open = PendingIntent.getActivity(this, 0,
            Intent(this, MainActivity::class.java).setAction(MainActivity.SHOW_PLAYING), FLAGS)
        return Notification.Builder(this, CHANNEL)
            .setSmallIcon(if (player.playing) R.drawable.ic_play else R.drawable.ic_pause)
            .setContentTitle(t?.title ?: getString(R.string.app_name))
            .setContentText(t?.artist)
            .setLargeIcon(player.art)
            .setContentIntent(open)
            .setShowWhen(false)
            .setOngoing(player.playing)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .addAction(action(R.drawable.ic_prev, "Previous", PREVIOUS))
            .addAction(if (player.playing) action(R.drawable.ic_pause, "Pause", TOGGLE) else action(R.drawable.ic_play, "Play", TOGGLE))
            .addAction(action(R.drawable.ic_next, "Next", NEXT))
            .setStyle(Notification.MediaStyle().setMediaSession(player.session.sessionToken).setShowActionsInCompactView(0, 1, 2))
            .build()
    }

    private fun action(icon: Int, label: String, name: String) = Notification.Action.Builder(
        Icon.createWithResource(this, icon), label,
        PendingIntent.getForegroundService(this, 0, Intent(this, PlayerService::class.java).setAction(name), FLAGS)).build()

    override fun onTaskRemoved(rootIntent: Intent?) {
        player.savePosition()
        if (!player.playing) stopSelf()
    }

    override fun onDestroy() {
        player.onService = null
        manager.cancel(1)
    }

    companion object {
        private const val CHANNEL = "playback"
        private const val TOGGLE = "toggle"
        private const val NEXT = "next"
        private const val PREVIOUS = "previous"
        private const val FLAGS = PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
    }
}

class MediaButtonReceiver : BroadcastReceiver() {
    @Suppress("DEPRECATION")
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Intent.ACTION_MEDIA_BUTTON) return
        intent.getParcelableExtra<KeyEvent>(Intent.EXTRA_KEY_EVENT)?.let { context.app.player.mediaKey(it) }
    }
}
