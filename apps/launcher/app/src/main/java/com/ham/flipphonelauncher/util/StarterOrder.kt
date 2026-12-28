package com.ham.flipphonelauncher.util

import com.ham.flipphonelauncher.model.AppItem

/**
 * Adds [new] apps to a folder in name order, after any whose keys are in [first], which go in that order.
 * A folder arranged by hand keeps its order and gets them at the end.
 */
fun withNewApps(saved: List<AppItem>, new: List<AppItem>, first: List<String> = emptyList()): List<AppItem> {
    val starterOrder = compareBy<AppItem> { app -> first.indexOf(app.key).let { if (it < 0) first.size else it } }.thenBy(String.CASE_INSENSITIVE_ORDER) { it.label.toString() }
    val untouched = saved == saved.sortedWith(starterOrder)
    return if (untouched) (saved + new).sortedWith(starterOrder) else saved + new.sortedWith(starterOrder)
}
