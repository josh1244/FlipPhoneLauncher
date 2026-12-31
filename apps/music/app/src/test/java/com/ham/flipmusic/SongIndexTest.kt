package com.ham.flipmusic

import org.junit.Assert.*
import org.junit.Test

class SongIndexTest {
    private fun song(path: String, title: String = path.substringAfterLast('/'), album: String = "Album", length: Int = 1000) =
        Track(path.hashCode().toLong(), path, title, "Artist", album, 1, 0, length, 0)

    @Test fun songOnANewCardIsFoundByItsTags() {
        val old = song("/storage/8801-1923/Music/DISC 01/Mabe.mp3")
        val index = SongIndex().apply { remember(setOf(old.path), Library(listOf(old))) }
        val now = Library(listOf(song("/storage/FD5B-1D06/Music/Mabe Village.mp3", title = old.title, length = 1500)))
        assertEquals(mapOf(old.path to "/storage/FD5B-1D06/Music/Mabe Village.mp3"), movedSongs(listOf(old.path), index, now))
    }

    @Test fun differentTagsDontMatch() {
        val old = song("/a/Mabe.mp3")
        val index = SongIndex().apply { remember(setOf(old.path), Library(listOf(old))) }
        val now = Library(listOf(song("/b/Mabe.mp3", album = "Other album")))
        assertEquals(emptyMap<String, String>(), movedSongs(listOf(old.path), index, now))
    }

    @Test fun songSavedWithoutTagsIsFoundByAUniqueFileName() {
        val now = Library(listOf(song("/storage/FD5B-1D06/Music/Zelda/Mabe.mp3"), song("/storage/FD5B-1D06/Music/Zelda/Other.mp3")))
        val old = "/storage/8801-1923/Music/Zelda/DISC 01/Mabe.mp3"
        assertEquals(mapOf(old to "/storage/FD5B-1D06/Music/Zelda/Mabe.mp3"), movedSongs(listOf(old), SongIndex(), now))
    }

    @Test fun sharedFileNameNeedsTheSameFolderName() {
        val now = Library(listOf(song("/new/DISC 01/Intro.mp3"), song("/new/DISC 02/Intro.mp3")))
        assertEquals("/new/DISC 02/Intro.mp3", movedSongs(listOf("/old/DISC 02/Intro.mp3"), SongIndex(), now)["/old/DISC 02/Intro.mp3"])
        assertNull(movedSongs(listOf("/old/Other/Intro.mp3"), SongIndex(), now)["/old/Other/Intro.mp3"])
    }

    @Test fun missingSongsKeepTheirTagsAndUnsavedOnesAreForgotten() {
        val a = song("/a.mp3"); val b = song("/b.mp3")
        val index = SongIndex().apply { remember(setOf(a.path, b.path), Library(listOf(a, b))) }
        index.remember(setOf(a.path), Library())
        val back = SongIndex(index.toJson())
        assertEquals(a.tags(), back.tags(a.path)); assertNull(back.tags(b.path))
    }

    @Test fun relinkedPlaylistDoesntListASongTwice() {
        val p = Playlist(0, "Favorites", mutableListOf("/old/a.mp3", "/new/a.mp3", "/b.mp3"))
        p.relink(mapOf("/old/a.mp3" to "/new/a.mp3"))
        assertEquals(listOf("/new/a.mp3", "/b.mp3"), p.songs)
    }

    @Test fun relinkedPlayCountsAddUp() {
        val plays = PlayCounts().apply { add("/old/a.mp3", 10); add("/old/a.mp3", 20); add("/new/a.mp3", 15) }
        plays.relink(mapOf("/old/a.mp3" to "/new/a.mp3"))
        assertEquals(3, plays.count("/new/a.mp3")); assertEquals(20L, plays.of("/new/a.mp3")!!.lastAt); assertNull(plays.of("/old/a.mp3"))
    }

    @Test fun relinkedQueueKeepsItsPlace() {
        val q = PlayQueue(1, "Q", "album:1", listOf("/old/a.mp3", "/b.mp3"), 1)
        q.relink(mapOf("/old/a.mp3" to "/new/a.mp3"))
        assertEquals(listOf("/new/a.mp3", "/b.mp3"), q.songs); assertEquals("/b.mp3", q.current); assertEquals("album:1", q.source)
    }

    @Test fun albumSongsStartInTrackOrderAndCanSortByTitle() {
        assertEquals(Sort.TRACK, SortedList.ALBUM_SONGS.choices[0])
        assertTrue(Sort.TITLE in SortedList.ALBUM_SONGS.choices)
        assertEquals(Sort.ALBUM, SortedList.ARTIST_SONGS.choices[0])
        val songs = listOf(song("/b.mp3", "Beta").copy(number = 1002), song("/a.mp3", "Alpha").copy(number = 2001), song("/c.mp3", "Gamma").copy(number = 1001))
        assertEquals(listOf("Gamma", "Beta", "Alpha"), sortTracks(songs, Order(Sort.TRACK)).map { it.title })
        assertEquals(listOf("Alpha", "Beta", "Gamma"), sortTracks(songs, Order(Sort.TITLE)).map { it.title })
    }
}
