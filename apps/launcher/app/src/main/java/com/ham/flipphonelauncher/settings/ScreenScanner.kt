package com.ham.flipphonelauncher.settings

import android.content.Context
import android.content.pm.ActivityInfo
import android.content.pm.PackageManager
import com.ham.flipphonelauncher.model.AppItem

class ScannedApp(val label: String, val screens: List<AppItem>)

/** Finds the screens inside installed apps that another app is allowed to open. */
class ScreenScanner(private val context: Context) {
    private val pm = context.packageManager

    /** Slow: reads every installed app. Settings goes first, as the likeliest place to look. */
    fun scan(): List<ScannedApp> = pm.getInstalledApplications(0).filter { it.enabled && it.packageName != context.packageName }
        .mapNotNull { app ->
            // One app at a time, since all of them together can be too big for Android to send.
            val activities = try {
                pm.getPackageInfo(app.packageName, PackageManager.GET_ACTIVITIES).activities.orEmpty()
            } catch (e: Exception) {
                return@mapNotNull null
            }
            val appLabel = app.loadLabel(pm).toString()
            val open = activities.filter(::canOpen)
            val names = screenLabels(appLabel, open.map { it.loadLabel(pm).toString() to it.name })
            val screens = open.mapIndexed { i, a -> AppItem(names[i], a.packageName, a.name, 0, isAdded = true) }
            if (screens.isEmpty()) null else ScannedApp(appLabel, screens.sortedBy { it.label.toString().lowercase() })
        }.sortedWith(compareBy({ it.screens[0].packageName != "com.android.settings" }, { it.label.lowercase() }))

    private fun canOpen(a: ActivityInfo) = a.exported && a.enabled &&
        (a.permission == null || context.checkSelfPermission(a.permission) == PackageManager.PERMISSION_GRANTED)
}

/** Names for one app's screens, given (title, class name). Many have no title of their own, and some share one. */
fun screenLabels(appLabel: String, screens: List<Pair<String, String>>): List<String> {
    val names = screens.map { (title, className) ->
        if (title.isBlank() || title == appLabel || title == className) screenName(className) else title.trim()
    }
    val shared = names.groupingBy { it }.eachCount().filterValues { it > 1 }.keys
    return names.mapIndexed { i, name ->
        val own = screenName(screens[i].second)
        if (name in shared && name != own) "$name ($own)" else name
    }
}

/** "com.android.settings.Settings$DataUsageSummaryActivity" -> "Data Usage Summary", for screens with no title of their own. */
fun screenName(className: String): String {
    val short = className.substringAfterLast('.').substringAfterLast('$')
    val spaced = short.removeSuffix("Activity").ifEmpty { short }.replace('_', ' ')
    return spaced.replace(Regex("(?<=[a-z0-9])(?=[A-Z])|(?<=[A-Z])(?=[A-Z][a-z])"), " ").trim()
}
