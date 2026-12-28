package com.ham.flipmusic

/** A folder with music somewhere inside it. [tracks] are the songs directly in it. */
class Folder(val path: String, val folders: List<Folder>, val tracks: List<Track>) {
    val name get() = folderLabel(path)

    /** Every song below here, subfolders first as listed. Voice memos join in only when there's nothing else. */
    fun allTracks(order: Order): List<Track> {
        val all = everything(order)
        return all.filterNot { isRecording(it.path) }.ifEmpty { all }
    }

    private fun everything(order: Order): List<Track> = folders.flatMap { it.everything(order) } + sortTracks(tracks, order)

    fun find(path: String): Folder? =
        if (path == this.path) this else folders.firstNotNullOfOrNull { it.find(path) }
}

private val VOLUME = Regex("^/storage/(emulated/\\d+|[^/]+)|^/[^/]+")

/** One tree per storage volume, such as the phone and the SD card. */
fun folderTrees(tracks: List<Track>): List<Folder> {
    val direct = tracks.groupBy { it.folder }
    val children = HashMap<String, MutableSet<String>>()
    val volumes = sortedSetOf<String>()
    for (folder in direct.keys) {
        val volume = VOLUME.find(folder)?.value ?: folder
        volumes += volume
        var at = folder
        while (at.length > volume.length) {
            val parent = at.substringBeforeLast('/')
            children.getOrPut(parent) { mutableSetOf() } += at
            at = parent
        }
    }
    fun build(path: String): Folder =
        Folder(path, children[path].orEmpty().map(::build).sortedBy { sortKey(it.name) }, direct[path].orEmpty())
    return volumes.map(::build)
}
