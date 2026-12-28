package com.ham.flipphonelauncher

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.util.Log
import android.widget.Toast

private const val SYSTEM_UI = "com.android.systemui"

/** The App Menu's Recent apps icon. Opens Alcatel's keypad list, or Android's own cards on other phones. */
class RecentAppsActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val opened = listOf("ListRecentsActivity", "RecentsActivity").any { open("$SYSTEM_UI.recents.$it") }
        if (!opened) Toast.makeText(this, "This phone won't open recent apps", Toast.LENGTH_SHORT).show()
        finish()
    }

    private fun open(screen: String): Boolean = try {
        // Without TASK_ON_HOME, Back can uncover Android's cards screen left open behind the list.
        startActivity(Intent().setClassName(SYSTEM_UI, screen).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_TASK_ON_HOME))
        true
    } catch (e: Exception) {
        Log.w("RecentApps", "Couldn't open $screen", e)
        false
    }
}
