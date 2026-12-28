package com.ham.flipphonelauncher.util

import com.ham.flipphonelauncher.model.AppItem

private val byName = compareBy(String.CASE_INSENSITIVE_ORDER) { app: AppItem -> app.label.toString() }

/** Adds [new] apps to a folder in name order. A folder arranged by hand keeps its order and gets them at the end. */
fun withNewApps(saved: List<AppItem>, new: List<AppItem>): List<AppItem> {
    val untouched = saved == saved.sortedWith(byName)
    return if (untouched) (saved + new).sortedWith(byName) else saved + new.sortedWith(byName)
}
