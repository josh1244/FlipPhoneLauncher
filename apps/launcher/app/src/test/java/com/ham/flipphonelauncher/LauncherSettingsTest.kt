package com.ham.flipphonelauncher

import com.ham.flipphonelauncher.model.AppItem
import com.ham.flipphonelauncher.model.FolderItem
import com.ham.flipphonelauncher.settings.LauncherBackup
import com.ham.flipphonelauncher.settings.LauncherSettingsActivity
import com.ham.flipphonelauncher.settings.screenLabels
import com.ham.flipphonelauncher.settings.screenName
import com.ham.flipphonelauncher.util.LayoutEdits
import com.ham.flipphonelauncher.util.StarterRules
import com.ham.flipphonelauncher.util.withNewApps
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test

class LauncherSettingsTest {
    private fun app(name: String, folder: Int, hidden: Boolean = false, added: Boolean = false) =
        AppItem(name, "p.$name", "Main", folder, hidden, isAdded = added)

    private val folders = listOf(
        FolderItem(1, "Tools", mutableListOf(app("a", 1), app("b", 1, hidden = true), app("c", 1))),
        FolderItem(2, "Media", mutableListOf(app("d", 2))),
    )

    private fun names(i: Int) = folders[i].apps.joinToString("") { it.label }

    @Test fun movingSkipsHiddenApps() {
        assertTrue(LayoutEdits.move(folders, "p.c/Main", -1))
        assertEquals("cba", names(0))
    }

    @Test fun movingStopsAtTheEnds() {
        assertFalse(LayoutEdits.move(folders, "p.a/Main", -1))
        assertFalse(LayoutEdits.move(folders, "p.c/Main", 1))
        assertFalse(LayoutEdits.move(folders, "p.missing/Main", 1))
        assertEquals("abc", names(0))
    }

    @Test fun movingToAFolderGoesLastAndUpdatesTheApp() {
        assertTrue(LayoutEdits.moveToFolder(folders, "p.a/Main", 2))
        assertEquals("bc", names(0))
        assertEquals("da", names(1))
        assertEquals(2, folders[1].apps[1].folderId)
        assertFalse(LayoutEdits.moveToFolder(folders, "p.a/Main", 2))
        assertFalse(LayoutEdits.moveToFolder(folders, "p.a/Main", 7))
    }

    @Test fun renamingTrimsAndRefusesBlankNames() {
        assertTrue(LayoutEdits.rename(folders, 1, " Work "))
        assertEquals("Work", folders[0].name)
        assertFalse(LayoutEdits.rename(folders, 1, "  "))
        assertFalse(LayoutEdits.rename(folders, 1, "Work"))
        assertFalse(LayoutEdits.rename(folders, 7, "Play"))
        assertEquals("Work", folders[0].name)
    }

    @Test fun hidingKeepsThePlace() {
        assertTrue(LayoutEdits.setHidden(folders, "p.a/Main", true))
        assertFalse(LayoutEdits.setHidden(folders, "p.a/Main", true))
        assertEquals("abc", names(0))
        assertTrue(folders[0].apps[0].isHidden)
    }

    @Test fun aScreenIsAddedOnceAndOnlyAddedOnesAreRemoved() {
        val wifi = app("wifi", 0, added = true)
        assertTrue(LayoutEdits.add(folders, 2, wifi))
        assertFalse(LayoutEdits.add(folders, 1, wifi))
        assertEquals(2, folders[1].apps.last().folderId)
        assertFalse(LayoutEdits.remove(folders, "p.d/Main"))
        assertTrue(LayoutEdits.remove(folders, wifi.key))
        assertEquals("d", names(1))
    }

    @Test fun theLaunchersOwnIconsStartInFolders1And9() {
        val folders = org.json.JSONObject(java.io.File("src/main/assets/starter_config.json").readText()).getJSONObject("folders")
        fun apps(id: String) = folders.getJSONObject(id).getJSONArray("apps").toList()
        assertEquals(listOf("com.ham.flipphonelauncher/${RecentAppsActivity::class.java.name}"), apps("1"))
        assertTrue("com.ham.flipphonelauncher/${LauncherSettingsActivity::class.java.name}" in apps("9"))
        assertTrue("com.ham.flipbackup/com.ham.flipbackup.MainActivity" in apps("9"))
    }

    @Test fun systemStartsWithSettingsThenLauncherSettingsThenFlipBackup() {
        val json = org.json.JSONObject(java.io.File("src/main/assets/starter_config.json").readText())
        val first = json.getJSONArray("first").toList().map { it.toString() }
        assertTrue(json.getJSONObject("folders").getJSONObject("9").getJSONArray("apps").toList().containsAll(first))
        fun app(label: String, key: String) = AppItem(label, key.substringBefore('/'), key.substringAfter('/'), 9)
        val settings = app("Settings", "com.android.settings/com.android.settings.Settings")
        val launcher = app("Launcher settings", "com.ham.flipphonelauncher/${LauncherSettingsActivity::class.java.name}")
        val backup = app("Flip Backup", "com.ham.flipbackup/com.ham.flipbackup.MainActivity")
        val tt9 = app("TT9", "p/tt9"); val clock = app("Clock", "p/clock")
        val expected = listOf(settings, launcher, backup, clock, tt9)
        assertEquals(expected, withNewApps(emptyList(), listOf(tt9, backup, clock, launcher, settings), first))
        assertEquals("installed later", expected, withNewApps(listOf(settings, launcher, clock, tt9), listOf(backup), first))
        assertEquals("arranged by hand", listOf(tt9, settings, backup), withNewApps(listOf(tt9, settings), listOf(backup), first))
    }

    @Test fun newAppsStartInNameOrderUnlessTheFolderWasArranged() {
        fun apps(vararg names: String) = names.map { AppItem(it, "pkg", it, 7) }
        fun names(saved: List<AppItem>, new: List<AppItem>) = withNewApps(saved, new).map { it.label.toString() }
        assertEquals(listOf("Camera", "Flip Music", "gallery"), names(emptyList(), apps("gallery", "Flip Music", "Camera")))
        assertEquals(listOf("Camera", "Flip Music", "Gallery"), names(apps("Camera", "Gallery"), apps("Flip Music")))
        assertEquals(listOf("Gallery", "Camera", "Browser", "Zoo"), names(apps("Gallery", "Camera"), apps("Zoo", "Browser")))
    }

    @Test fun theOldMusicAppHidesOnlyWhenFlipMusicIsInstalled() {
        val rules = StarterRules(mapOf("old/Music" to "flip", "me/Home" to ""))
        assertTrue(rules.hidesNew("old/Music", setOf("old", "flip")))
        assertFalse(rules.hidesNew("old/Music", setOf("old")))
        assertTrue(rules.hidesSaved("old/Music", setOf("flip")))
        assertFalse("put back by hand, so it stays", rules.hidesSaved("old/Music", emptySet()))
        assertTrue(rules.hidesNew("me/Home", setOf("me")))
        assertFalse(rules.hidesSaved("me/Home", setOf("flip")))
        assertFalse(rules.hidesNew("other/App", setOf("flip")))
    }

    private val layout = """{"folders":{"1":{"name":"Tools","apps":[{"key":"p.a/Main","label":"a","hidden":true,"added":true}]}}}"""

    @Test fun backupKeepsEverything() {
        val copy = LauncherBackup.fromJson(LauncherBackup(layout, true, mapOf("up" to "p.a")).toJson())
        assertTrue(org.json.JSONObject(layout).similar(org.json.JSONObject(copy.layout)))
        assertTrue(copy.gridMode)
        assertEquals(mapOf("up" to "p.a"), copy.directionKeys)
    }

    @Test fun summaryCountsFoldersAndApps() {
        val layout = """{"folders":{"1":{"apps":[{"key":"a/b"}]},"2":{"apps":[{"key":"c/d"},{"key":"e/f"}]}}}"""
        assertEquals("2 folders with 3 apps, and the direction key shortcuts.", LauncherBackup(layout, false, emptyMap()).summary())
    }

    @Test fun damagedBackupsAreRefused() {
        val good = LauncherBackup(layout, false, emptyMap()).toJson()
        val bad = listOf(
            "", "{}", good.dropLast(5), good.replace("\"flip_launcher_backup\": 1", "\"flip_launcher_backup\": 2"),
            good.replace("\"1\":", "\"one\":"), good.replace("\"key\"", "\"kee\""),
            LauncherBackup("""{"folders":{}}""", false, emptyMap()).toJson(),
        )
        for (text in bad) assertThrows(text, Exception::class.java) { LauncherBackup.fromJson(text) }
    }

    @Test fun screensWithoutATitleGetAReadableName() {
        assertEquals("Data Usage Summary", screenName("com.android.settings.Settings\$DataUsageSummaryActivity"))
        assertEquals("APN Editor", screenName("com.x.APNEditor"))
        assertEquals("Activity", screenName("com.x.Activity"))
    }

    @Test fun blankAndSharedTitlesStillGetTheirOwnName() {
        val screens = listOf(" " to "s.WifiPicker", "Settings" to "s.Sim", "Battery" to "s.PowerUse", "Battery" to "s.PowerSaver", "Date" to "s.Date")
        assertEquals(
            listOf("Wifi Picker", "Sim", "Battery (Power Use)", "Battery (Power Saver)", "Date"),
            screenLabels("Settings", screens),
        )
    }
}
