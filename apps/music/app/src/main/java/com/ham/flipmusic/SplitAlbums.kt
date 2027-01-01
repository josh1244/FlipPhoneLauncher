package com.ham.flipmusic

/** Android can give one album two IDs when its songs were copied over USB at different times. */
fun joinSplitAlbums(tracks: List<Track>): List<Track> {
    val joined = HashMap<Long, Long>()
    fun sharedId(id: Long): Long {
        var shared = id
        while (true) shared = joined[shared] ?: return shared
    }
    // The album artist keeps two different "Greatest Hits" in one folder apart.
    for (album in tracks.groupBy { Triple(it.album, it.albumArtist, it.folder) }.values) {
        val ids = album.map { sharedId(it.albumId) }.distinct().sorted()
        for (id in ids.drop(1)) joined[id] = ids[0]
    }
    return tracks.map { t -> sharedId(t.albumId).let { if (it == t.albumId) t else t.copy(albumId = it) } }
}
