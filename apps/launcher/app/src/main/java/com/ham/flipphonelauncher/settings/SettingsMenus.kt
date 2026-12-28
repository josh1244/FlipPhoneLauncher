package com.ham.flipphonelauncher.settings

import androidx.lifecycle.lifecycleScope
import com.ham.flipphonelauncher.model.AppItem
import com.ham.flipphonelauncher.model.FolderItem
import com.ham.flipphonelauncher.util.AppMenuStorage
import com.ham.flipphonelauncher.util.LayoutEdits
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** What each list in Launcher settings holds. */
class SettingsMenus(private val ui: LauncherSettingsActivity) {
    private var scanned: List<ScannedApp>? = null

    private fun folders() = AppMenuStorage.allFolders()
    private fun visible(folder: FolderItem) = folder.apps.filter { !it.isHidden }
    private fun hidden() = folders().flatMap { it.apps }.filter { it.isHidden }.sortedBy { it.label.toString().lowercase() }
    private fun edit(change: (List<FolderItem>) -> Boolean) = AppMenuStorage.edit(ui, change)

    fun main() = SettingsScreen({ "Launcher settings" }) {
        val backups = ui.card.backups
        listOfNotNull(
            SettingsRow("Arrange apps", opens = true) { ui.open(arrange()) },
            SettingsRow("Hidden apps", "${hidden().size}", opens = true) { ui.open(hiddenApps()) },
            SettingsRow("Add a screen", opens = true) { addScreen() },
            SettingsRow("Back up to SD card") { ui.backUp() },
            if (backups.isEmpty()) null else SettingsRow("Restore backup", "${backups.size}", opens = true) { ui.open(restoreList()) },
            SettingsRow("Launcher app info") { ui.openAppInfo(ui.packageName) },
        )
    }

    private fun arrange() = SettingsScreen({ "Arrange apps" }) {
        folders().map { folder ->
            SettingsRow(folder.name, "${visible(folder).size}", opens = true) { ui.open(folderApps(folder.id)) }
        }
    }

    private fun folder(id: Int) = folders().first { it.id == id }

    /** Renaming goes last, so each app keeps the number it has in the App Menu. */
    private fun folderApps(id: Int) = SettingsScreen({ folder(id).name }) {
        visible(folder(id)).map { app -> SettingsRow(app.label.toString(), opens = true) { ui.open(appActions(app)) } } +
            SettingsRow("Rename folder") { ui.askName("Folder name", folder(id).name) { name -> edit { LayoutEdits.rename(it, id, name) } } }
    }

    private fun appActions(app: AppItem): SettingsScreen {
        fun home() = folders().first { folder -> folder.apps.any { it.key == app.key } }
        fun step(by: Int) { if (edit { LayoutEdits.move(it, app.key, by) }) ui.draw() else ui.say(if (by < 0) "Already first" else "Already last") }
        return SettingsScreen({ app.label.toString() }) {
            val apps = visible(home())
            listOfNotNull(
                SettingsRow("Move up", "${apps.indexOfFirst { it.key == app.key } + 1} of ${apps.size}") { step(-1) },
                SettingsRow("Move down") { step(1) },
                SettingsRow("Move to folder", home().name, opens = true) {
                    ui.open(pickFolder(home().id) { id -> edit { LayoutEdits.moveToFolder(it, app.key, id) }; ui.back(2) })
                },
                // Hidden apps are listed only in here, so hiding this would leave no way back.
                if (app.activityName == LauncherSettingsActivity::class.java.name) null
                else SettingsRow("Hide") { edit { LayoutEdits.setHidden(it, app.key, true) }; ui.say("Hidden"); ui.back() },
                if (app.isAdded) SettingsRow("Remove") { edit { LayoutEdits.remove(it, app.key) }; ui.back() } else null,
                SettingsRow("App info") { ui.openAppInfo(app.packageName) },
            )
        }
    }

    private fun pickFolder(current: Int?, done: (Int) -> Unit) = SettingsScreen({ "Choose a folder" }) {
        folders().map { folder ->
            SettingsRow(folder.name, if (folder.id == current) "Here now" else "") { done(folder.id) }
        }
    }

    private fun hiddenApps() = SettingsScreen({ "Hidden apps" }, "No hidden apps") {
        hidden().map { app -> SettingsRow(app.label.toString(), opens = true) { ui.open(hiddenActions(app)) } }
    }

    private fun hiddenActions(app: AppItem) = SettingsScreen({ app.label.toString() }) {
        listOf(
            SettingsRow("Open") { ui.openApp(app.packageName, app.activityName) },
            SettingsRow("Show in App Menu", folder(app.folderId).name) { edit { LayoutEdits.setHidden(it, app.key, false) }; ui.back() },
        )
    }

    private fun addScreen() {
        scanned?.let { return ui.open(scannedApps(it)) }
        ui.say("Looking through your apps")
        ui.lifecycleScope.launch {
            val found = withContext(Dispatchers.IO) { ScreenScanner(ui).scan() }
            // A second press while scanning mustn't open the list twice.
            if (scanned == null) { scanned = found; ui.open(scannedApps(found)) }
        }
    }

    private fun scannedApps(apps: List<ScannedApp>) = SettingsScreen({ "Add a screen" }) {
        apps.map { app -> SettingsRow(app.label, "${app.screens.size}", opens = true) { ui.open(appScreens(app)) } }
    }

    private fun appScreens(app: ScannedApp) = SettingsScreen({ app.label }) {
        val already = folders().flatMap { it.apps }.map { it.key }.toSet()
        app.screens.map { screen ->
            SettingsRow(screen.label.toString(), if (screen.key in already) "Added" else "", opens = true) { ui.open(screenActions(screen)) }
        }
    }

    private fun screenActions(screen: AppItem) = SettingsScreen({ screen.label.toString() }) {
        listOf(
            SettingsRow("Try it") { ui.openApp(screen.packageName, screen.activityName) },
            SettingsRow("Add to App Menu", opens = true) {
                ui.open(pickFolder(null) { id ->
                    ui.say(if (edit { LayoutEdits.add(it, id, screen) }) "Added to ${folder(id).name}" else "Already in the App Menu")
                    ui.back(2)
                })
            },
        )
    }

    private fun date(ms: Long) = SimpleDateFormat("MMM d yyyy, h:mm a", Locale.getDefault()).format(Date(ms))

    private fun restoreList() = SettingsScreen({ "Restore backup" }) {
        ui.card.backups.map { file ->
            val name = file.parentFile!!.name
            val label = backupTime(name)?.let(::date) ?: name
            SettingsRow(label, opens = true) { ui.open(confirmRestore(label) { ui.restore(file.readText()) }) }
        }
    }

    private fun confirmRestore(label: String, restore: () -> Unit) = SettingsScreen({ "Replace the layout?" }) {
        listOf(SettingsRow("No, go back") { ui.back() }, SettingsRow("Use $label") { restore() })
    }
}
