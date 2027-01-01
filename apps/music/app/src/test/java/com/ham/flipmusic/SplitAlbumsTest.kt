package com.ham.flipmusic

import org.junit.Assert.*
import org.junit.Test

class SplitAlbumsTest {
    private fun track(number: Int, albumId: Long, folder: String = "/sd/Zelda", album: String = "Zelda", albumArtist: String = "") =
        Track(albumId * 1000 + number, "$folder/$number.mp3", "Song $number", "X", album, albumId, number, 1000, 0, albumArtist = albumArtist)

    private fun albums(vararg t: Track) = Library(joinSplitAlbums(t.toList())).albums

    @Test fun oneFolderWithTwoAlbumIdsIsOneAlbumInTrackOrder() {
        val album = albums(track(1, 14), track(4, 24), track(2, 14), track(3, 24)).single()
        assertEquals(listOf(1, 2, 3, 4), album.tracks.map { it.number })
        assertEquals("album:14", album.key)
    }

    @Test fun sortingSongsByAlbumKeepsASplitAlbumInTrackOrder() {
        val songs = joinSplitAlbums(listOf(track(1, 24), track(2, 14), track(3, 24)))
        assertEquals(listOf(1, 2, 3), sortTracks(songs, Order(Sort.ALBUM, false)).map { it.number })
    }

    @Test fun sameNameInAnotherFolderStaysSeparate() =
        assertEquals(2, albums(track(1, 14), track(1, 24, folder = "/sd/Other")).size)

    @Test fun differentAlbumArtistsInOneFolderStaySeparate() =
        assertEquals(2, albums(track(1, 14, albumArtist = "Queen"), track(2, 24, albumArtist = "ABBA")).size)

    @Test fun differentAlbumsInOneFolderStaySeparate() =
        assertEquals(2, albums(track(1, 14), track(2, 24, album = "Tunic")).size)

    @Test fun anAlbumAcrossDiscFoldersJoinsItsSplitSongs() =
        assertEquals(3, albums(track(1, 24, folder = "/sd/CD1"), track(2, 24, folder = "/sd/CD2"), track(3, 14, folder = "/sd/CD2")).single().tracks.size)
}
