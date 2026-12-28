package com.ham.flipphonelauncher

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log

private const val MUSIC_APP = "com.ham.flipmusic"

/**
 * Closing the phone always goes home, so this returns to Flip Music on opening if it is playing.
 * The launcher does it because Android delays apps that open themselves just after going home.
 */
class ReopenMusic : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        // No answer, from an app that is missing or not running, leaves RESULT_CANCELED.
        context.sendOrderedBroadcast(
            Intent("$MUSIC_APP.IS_PLAYING").setPackage(MUSIC_APP).addFlags(Intent.FLAG_RECEIVER_FOREGROUND),
            null, PlayingAnswer(), null, Activity.RESULT_CANCELED, null, null
        )
    }

    private class PlayingAnswer : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            if (resultCode != Activity.RESULT_OK) return
            val show = Intent("$MUSIC_APP.SHOW_PLAYING").setClassName(MUSIC_APP, "$MUSIC_APP.MainActivity")
            try {
                context.startActivity(show.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
            } catch (e: ActivityNotFoundException) {
                Log.w("ReopenMusic", "Can't open ${show.component}, expected Flip Music's main screen", e)
            }
        }
    }

    companion object {
        /** This flip phone sends it when opened; it isn't part of Android itself. */
        const val PHONE_OPENED = "android.intent.action.CLAMSHELL_UP"
    }
}
