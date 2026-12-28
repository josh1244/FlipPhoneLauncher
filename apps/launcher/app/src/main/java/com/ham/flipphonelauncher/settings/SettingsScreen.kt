package com.ham.flipphonelauncher.settings

/** One line in Launcher settings. [opens] marks lines that lead to another list, shown with an arrow. */
class SettingsRow(val label: String, val detail: String = "", val opens: Boolean = false, val action: () -> Unit)

/** [rows] is asked again on every draw, so a list always shows what is saved. */
class SettingsScreen(val title: () -> String, val empty: String = "Nothing here", val rows: () -> List<SettingsRow>) {
    var selected = 0
}
