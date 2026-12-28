package com.ham.flipphonelauncher.util

import com.ham.flipphonelauncher.model.AppItem
import com.ham.flipphonelauncher.model.FolderItem

/** Changes to the App Menu layout. Each returns false when there was nothing to change. */
object LayoutEdits {
    /** Swaps with the next visible app that way, so a hidden one never makes a press look dead. */
    fun move(folders: List<FolderItem>, key: String, step: Int): Boolean {
        val apps = folders.find { it.holds(key) }?.apps ?: return false
        val from = apps.indexOfFirst { it.key == key }
        var to = from + step
        while (to in apps.indices && apps[to].isHidden) to += step
        if (to !in apps.indices) return false
        val app = apps[from]
        apps[from] = apps[to]
        apps[to] = app
        return true
    }

    fun moveToFolder(folders: List<FolderItem>, key: String, folderId: Int): Boolean {
        val from = folders.find { it.holds(key) } ?: return false
        val to = folders.find { it.id == folderId } ?: return false
        if (from === to) return false
        val app = from.apps.first { it.key == key }
        from.apps.remove(app)
        app.folderId = folderId
        to.apps.add(app)
        return true
    }

    fun setHidden(folders: List<FolderItem>, key: String, hidden: Boolean): Boolean {
        val app = folders.flatMap { it.apps }.find { it.key == key } ?: return false
        if (app.isHidden == hidden) return false
        app.isHidden = hidden
        return true
    }

    fun add(folders: List<FolderItem>, folderId: Int, app: AppItem): Boolean {
        val folder = folders.find { it.id == folderId } ?: return false
        if (folders.any { it.holds(app.key) }) return false
        folder.apps.add(app.copy(folderId = folderId))
        return true
    }

    fun rename(folders: List<FolderItem>, folderId: Int, name: String): Boolean {
        val folder = folders.find { it.id == folderId } ?: return false
        val trimmed = name.trim()
        if (trimmed.isEmpty() || trimmed == folder.name) return false
        folder.name = trimmed
        return true
    }

    /** Only added screens: a real app would come straight back on the next load. */
    fun remove(folders: List<FolderItem>, key: String): Boolean =
        folders.any { folder -> folder.apps.removeAll { it.key == key && it.isAdded } }

    private fun FolderItem.holds(key: String) = apps.any { it.key == key }
}
