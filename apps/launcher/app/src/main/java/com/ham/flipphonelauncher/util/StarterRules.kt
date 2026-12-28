package com.ham.flipphonelauncher.util

/**
 * Which apps start out hidden. [hidden] maps an app's key to the package that replaces it, or to ""
 * if it's always hidden. Each rule acts once, so anything put back by hand stays visible.
 */
class StarterRules(private val hidden: Map<String, String>) {
    /** For an app seen for the first time. */
    fun hidesNew(key: String, installed: Set<String>): Boolean {
        val replacement = hidden[key] ?: return false
        return replacement.isEmpty() || replacement in installed
    }

    /** For an app already in the layout, when [newPackages] have just turned up. */
    fun hidesSaved(key: String, newPackages: Set<String>) = hidden[key] in newPackages
}
