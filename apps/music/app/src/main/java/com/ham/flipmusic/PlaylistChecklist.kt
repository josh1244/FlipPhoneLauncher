package com.ham.flipmusic

enum class Tick { OFF, ON, SOME }

/** Which playlists hold [paths]. Ticks change nothing until [save], so leaving early cancels them. */
class PlaylistChecklist(private val playlists: Playlists, paths: List<String>) {
    private val paths = paths.distinct()

    /** [playlist] is null for a new one, which is only created by [save]. */
    inner class Box(val name: String, val playlist: Playlist?) {
        private val was = tickFor(playlist)
        var tick = if (playlist == null) Tick.ON else was
            private set
        val changed get() = tick != was

        /** A playlist with only some of the songs can go back to that, which leaves it alone. */
        fun press() {
            tick = when (tick) {
                Tick.SOME -> Tick.ON
                Tick.ON -> Tick.OFF
                Tick.OFF -> if (was == Tick.SOME) Tick.SOME else Tick.ON
            }
        }
    }

    private fun tickFor(playlist: Playlist?): Tick {
        val songs = playlist?.songs?.toSet().orEmpty()
        return when (paths.count { it in songs }) { 0 -> Tick.OFF; paths.size -> Tick.ON; else -> Tick.SOME }
    }

    val boxes = playlists.all.mapTo(ArrayList()) { Box(it.name, it) }

    fun addNew(name: String) { boxes += Box(name, null) }

    /** Returns false if there was nothing to change. */
    fun save(): Boolean {
        val changes = boxes.filter { it.changed }
        for (box in changes) {
            val songs = (box.playlist ?: playlists.create(box.name)).songs
            if (box.tick == Tick.ON) songs += paths.filterNot { it in songs } else songs.removeAll(paths.toSet())
        }
        return changes.isNotEmpty()
    }
}
