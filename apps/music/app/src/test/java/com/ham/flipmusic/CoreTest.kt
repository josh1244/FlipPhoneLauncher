package com.ham.flipmusic

import org.json.JSONObject
import org.junit.Assert.*
import org.junit.Test
import kotlin.random.Random

class CoreTest {
    private fun queue(vararg s: String, index: Int = 0) = PlayQueue(1, "Q", "src", s.toList(), index)
    private fun track(id: Long, title: String, artist: String = "X", albumId: Long = 1, number: Int = 0, folder: String = "/sd/Music", added: Long = id) =
        Track(id, "$folder/$title.mp3", title, artist, "Album $albumId", albumId, number, 1000, added)

    @Test fun moveWrapsAndReportsTheEnd() {
        val q = queue("a", "b", index = 0).apply { positionMs = 500 }
        assertTrue(q.move(1)); assertEquals("b", q.current); assertEquals(0, q.positionMs)
        assertFalse(q.move(1)); assertEquals("a", q.current)
        q.move(-1); assertEquals("b", q.current)
    }

    @Test fun shuffleKeepsCurrentSongAndRestoresOrder() {
        val q = queue("a", "b", "c", "d", index = 2)
        q.setShuffle(true, Random(1))
        assertEquals("c", q.current); assertEquals(0, q.index)
        assertEquals(setOf("a", "b", "c", "d"), q.songs.toSet())
        q.move(1)
        val now = q.current
        q.setShuffle(false)
        assertEquals(listOf("a", "b", "c", "d"), q.songs); assertEquals(now, q.current)
    }

    @Test fun shuffleSurvivesSaving() {
        val q = queue("a", "b", "c").apply { setShuffle(true, Random(2)); move(1) }
        val back = PlayQueue.fromJson(JSONObject(q.toJson().toString()), q.index, 1234)
        assertEquals(q.songs, back.songs); assertEquals(q.current, back.current); assertEquals(1234, back.positionMs)
        back.setShuffle(false)
        assertEquals(listOf("a", "b", "c"), back.songs)
    }

    @Test fun savedIndexPastTheEndIsClamped() = assertEquals("b", queue("a", "b", index = 9).current)

    @Test fun removingSongsTracksTheCurrentOne() {
        val q = queue("a", "b", "c", index = 1)
        assertFalse(q.removeAt(0)); assertEquals("b", q.current)
        assertTrue(q.removeAt(0)); assertEquals("c", q.current)
        assertTrue(q.removeAt(0)); assertNull(q.current)
    }

    @Test fun playNextGoesRightAfterCurrentEvenShuffled() {
        val q = queue("a", "b", "c").apply { setShuffle(true, Random(3)); playNext(listOf("x")) }
        q.move(1); assertEquals("x", q.current)
        q.setShuffle(false)
        assertEquals(listOf("a", "b", "c", "x"), q.songs)
    }

    @Test fun reopeningAQueueKeepsItsPlace() {
        val book = QueueBook()
        val a = book.open("album:1", "A", listOf("a", "b"), 1).apply { positionMs = 700 }
        book.open("album:2", "B", listOf("c"), 0)
        assertSame(a, book.open("album:1", "A", listOf("a", "b"), 1)); assertEquals(700, a.positionMs)
        assertSame(a, book.current); assertEquals(2, book.queues.size)
        book.open("album:1", "A", listOf("a", "b"), 0); assertEquals("a", a.current); assertEquals(0, a.positionMs)
    }

    @Test fun editedQueueIsNotOverwritten() {
        val book = QueueBook()
        val a = book.open("album:1", "A", listOf("a"), 0).apply { add(listOf("z")) }
        assertNotSame(a, book.open("album:1", "A", listOf("a"), 0)); assertTrue(a in book.queues)
    }

    @Test fun oldestQueueIsDroppedAtTheLimit() {
        val book = QueueBook()
        repeat(21) { book.open("album:$it", "$it", listOf("a"), 0) }
        assertEquals(20, book.queues.size)
        assertFalse(book.queues.any { it.name == "0" })
        assertEquals(20, book.queues.map { it.id }.toSet().size)
    }

    @Test fun recordingsStayOutOfSongs() {
        val lib = Library(listOf(track(1, "Memo", folder = "/sd/Sound Recorder"), track(2, "Song")))
        assertEquals(listOf("Song"), lib.songs.map { it.title })
        assertEquals(listOf("Music", "Sound Recorder"), lib.folders.single().folders.map { it.name })
        assertEquals(listOf("Song"), lib.folders.single().allTracks(Order(Sort.FILE)).map { it.title })
        assertEquals(listOf("Memo"), lib.folder("/sd/Sound Recorder")!!.allTracks(Order(Sort.FILE)).map { it.title })
    }

    @Test fun librarySorting() {
        val lib = Library(listOf(track(1, "The Zoo", number = 1), track(2, "apple", number = 2), track(3, "Mid", number = 3)))
        assertEquals(listOf("apple", "Mid", "The Zoo"), lib.songs.map { it.title })
        assertEquals(listOf("The Zoo", "apple", "Mid"), lib.albums[0].tracks.map { it.title })
        assertEquals("Mid", lib.recent[0].title)
    }

    @Test fun sameNamedFoldersShowTheirParent() {
        val lib = Library(listOf(track(1, "a", folder = "/x/Rock/CD1"), track(2, "b", folder = "/x/Jazz/CD1")))
        assertEquals("CD1 (Jazz)", lib.folderTitle("/x/Jazz/CD1")); assertEquals("Rock", lib.folderTitle("/x/Rock"))
    }

    @Test fun foldersNest() {
        val card = "/storage/8801-1923"
        val lib = Library(listOf(
            track(1, "b", folder = "$card/Music/Zelda/CD 1"), track(2, "a", folder = "$card/Music/Zelda/CD 2"),
            track(3, "loose", folder = "$card/Music"), track(4, "p", folder = "/storage/emulated/0"),
        ))
        assertEquals(listOf("SD card", "Phone"), lib.folders.map { it.name })
        val music = lib.folders[0].folders.single()
        assertEquals("Music", music.name); assertEquals(listOf("loose"), music.tracks.map { it.title })
        assertEquals(listOf("CD 1", "CD 2"), music.folders.single().folders.map { it.name })
        assertEquals(listOf("b", "a", "loose"), music.allTracks(Order(Sort.FILE)).map { it.title })
        assertNull(lib.folder("$card/Gone"))
    }

    @Test fun sortChoices() {
        val a = track(1, "Zed", "Abba", 2, 2); val b = track(2, "The Ant", "Cure", 1, 1); val c = track(3, "Moo", "Abba", 2, 1)
        fun by(s: Sort) = sortTracks(listOf(a, b, c), Order(s)).map { it.title }
        assertEquals(listOf("The Ant", "Moo", "Zed"), by(Sort.TITLE)); assertEquals(listOf("Moo", "Zed", "The Ant"), by(Sort.ARTIST))
        assertEquals(listOf("The Ant", "Moo", "Zed"), by(Sort.ALBUM)); assertEquals(listOf("Moo", "The Ant", "Zed"), by(Sort.NEWEST))
        assertEquals(listOf("Zed", "The Ant", "Moo"), by(Sort.LISTED))
        val albums = Library.albumsOf(listOf(a.copy(year = 1980), b.copy(year = 1990), c))
        assertEquals(listOf("Album 1", "Album 2"), sortGroups(albums, Order(Sort.YEAR)).map { it.name })
        assertEquals(listOf("Album 2", "Album 1"), sortGroups(albums, Order(Sort.COUNT)).map { it.name })
        assertEquals(listOf("Album 2", "Album 1"), sortGroups(albums, Order(Sort.ARTIST)).map { it.name })
    }

    @Test fun playlistsRoundTrip() {
        val p = Playlists().apply { create("Gym").songs += "a"; favorites.songs += "b" }
        val back = Playlists(p.toJson())
        assertEquals(listOf("Favorites", "Gym"), back.all.map { it.name }); assertEquals(listOf("a"), back.all[1].songs)
    }

    @Test fun listMovement() {
        val s = Screen("t") { List(20) { Row("$it") {} } }
        s.move(-1, true); assertEquals(19, s.selected)
        s.scroll(8); assertEquals(12, s.top)
        s.move(5, false); assertEquals(19, s.selected)
        s.move(1, true); s.scroll(8); assertEquals(0, s.top)
    }

    @Test fun headsetClicksAndTimes() {
        assertEquals(listOf(HeadsetAction.TOGGLE, HeadsetAction.NEXT, HeadsetAction.PREVIOUS, HeadsetAction.NONE), (1..4).map(::headsetAction))
        assertEquals("1:05", formatTime(65_000)); assertEquals("1:01:01", formatTime(3_661_000)); assertEquals("0:00", formatTime(-5))
    }

    @Test fun findsAudioButSkipsHiddenPlaces() {
        val root = java.nio.file.Files.createTempDirectory("music").toFile()
        try {
            for (f in listOf("Music/Disc 1/a.MP3", "b.flac", "Music/cover.jpg", "Android/data/c.mp3", ".trash/d.mp3", "Memes/e.mp3", "Memes/.nomedia"))
                java.io.File(root, f).apply { parentFile!!.mkdirs(); writeText("x") }
            assertEquals(setOf("a.MP3", "b.flac"), findAudio(root).map { java.io.File(it).name }.toSet())
        } finally { root.deleteRecursively() }
    }

    @Test fun storageRootsGetReadableNames() {
        assertEquals("SD card", folderLabel("/storage/8801-1923")); assertEquals("Phone", folderLabel("/storage/emulated/0"))
        assertEquals("Music", folderLabel("/storage/8801-1923/Music")); assertTrue(isRecording("/storage/x/SoundRecorder/a.amr"))
        assertTrue(isAlertSound("/storage/x/Notifications/a.mp3")); assertFalse(isAlertSound("/storage/x/Music/Alarms Song.mp3"))
    }

    @Test fun trackNumberDurationAndReverse() {
        val a = track(1, "a", number = 2001).copy(durationMs = 30); val b = track(2, "b", number = 2).copy(durationMs = 10)
        val c = track(3, "c").copy(durationMs = 20); val d = track(4, "d", number = 1).copy(durationMs = 40)
        fun by(o: Order) = sortTracks(listOf(a, b, c, d), o).joinToString("") { it.title }
        assertEquals("dbac", by(Order(Sort.TRACK))); assertEquals("abdc", by(Order(Sort.TRACK, true)))
        assertEquals("dacb", by(Order(Sort.DURATION))); assertEquals("bcad", by(Order(Sort.DURATION, false)))
        assertEquals("dcba", by(Order(Sort.TITLE, true))); assertEquals("dcba", by(Order(Sort.LISTED, true)))
        // Reversing by artist leaves each album in track order.
        assertEquals("cdba", by(Order(Sort.ARTIST, true)))
        assertEquals(Order(Sort.TITLE, true), Order(Sort.TITLE).pick(Sort.TITLE)); assertEquals(Order(Sort.DURATION, true), Order(Sort.TITLE).pick(Sort.DURATION))
        val albums = Library.albumsOf(listOf(a.copy(albumId = 1, year = 1980), b.copy(albumId = 2, year = 1990), c.copy(albumId = 3)))
        assertEquals(listOf(1L, 2L, 3L), sortGroups(albums, Order(Sort.YEAR, false)).map { it.tracks[0].albumId })
    }

    @Test fun progressRefreshStopsWhilePaused() {
        assertFalse(progressKeepsMoving(playing = false, showingVolume = false))
        assertTrue(progressKeepsMoving(playing = true, showingVolume = false))
        // A volume change while paused still needs one more redraw to clear the readout.
        assertTrue(progressKeepsMoving(playing = false, showingVolume = true))
    }

    @Test fun coverTintKeepsItsHueAndStaysReadable() {
        fun cover(top: Long, bottom: Long) = IntArray(256) { (if (it < 128) top else bottom).toInt() }
        for (c in listOf(0xFFFFFFFF, 0xFF000000, 0xFFFFFF00, 0xFF00FFFF, 0xFF808080))
            coverTint(cover(c, c)).forEach { assertTrue(contrastWithWhite(it) >= 7) }
        val (top, bottom) = coverTint(cover(0xFFFF2020, 0xFF2020FF))
        assertTrue((top shr 16 and 255) > (top and 255)); assertTrue((bottom and 255) > (bottom shr 16 and 255))
    }

    @Test fun volumeZeroPausesAndTurningUpResumes() {
        val music = android.media.AudioManager.STREAM_MUSIC
        assertTrue(volumePauses(music, before = 1, now = 0))
        assertFalse(volumePauses(music, before = 0, now = 0)); assertFalse(volumePauses(music, before = 2, now = 1))
        assertFalse(volumePauses(android.media.AudioManager.STREAM_RING, before = 1, now = 0))
        assertTrue(volumeResumes(music, before = 0, now = 1)); assertFalse(volumeResumes(music, before = 1, now = 2))
        assertFalse(volumeResumes(android.media.AudioManager.STREAM_RING, before = 0, now = 1))
    }

    @Test fun headingFollowsTheSelectedRow() {
        val rows = List(3) { Row("$it") {} }
        val queue = Screen("Songs", showsPosition = true) { rows }
        assertEquals("Songs 1/3", queue.heading)
        queue.move(-1, wrap = true); assertEquals("Songs 3/3", queue.heading)
        assertEquals("Songs", Screen("Songs") { rows }.heading); assertEquals("Songs", Screen("Songs", showsPosition = true).heading)
    }

    @Test fun searchMatchesWordsAcrossFieldsIgnoringCaseAndAccents() {
        val lib = Library(listOf(track(1, "Fishing Game", artist = "Beyonc\u00E9"), track(2, "Halo", artist = "Beyonc\u00E9"), track(3, "Fisherman", albumId = 2)))
        fun songs(q: String) = searchLibrary(lib, q).songs.map { it.title }
        assertEquals(listOf("Fisherman", "Fishing Game"), songs("FISH")); assertEquals(listOf("Fishing Game"), songs("fish beyonce"))
        // An artist's name finds the artist, not every song of theirs.
        assertEquals(emptyList<String>(), songs("beyonce")); assertEquals(listOf("Beyonc\u00E9"), searchLibrary(lib, "beyonce").artists.map { it.name })
        assertEquals(listOf("Album 2"), searchLibrary(lib, "album 2").albums.map { it.name })
        assertEquals(listOf("Fishing Game"), songs("fishing ")); assertEquals(emptyList<String>(), songs("zzz")); assertEquals(emptyList<String>(), songs("  "))
    }

    /** Presses Back until the main menu, listing each screen reached. */
    private fun ScreenStack.backPath() = generateSequence { if (atTop) null else { back(); current.title } }.joinToString(" ")
    private fun playing() = Screen("Playing", nowPlaying = true)

    @Test fun backClosesNowPlayingThenClimbsTheMenus() {
        val s = ScreenStack(Screen("Main")).apply { push(Screen("Albums")); push(Screen("Album")); openPlaying(playing()) }
        assertEquals("Album Albums Main", s.backPath())
        s.push(Screen("Songs")); s.push(Screen("Details", isDetails = true)); s.openPlaying(playing())
        assertEquals("Songs Main", s.backPath())
    }

    @Test fun backFromAQueueGoesToQueuesWhereverItWasOpened() {
        val s = ScreenStack(Screen("Main")).apply { push(Screen("Albums")); push(Screen("Album")) }
        // Switching between the two must not pile up screens.
        repeat(3) { s.openPlaying(playing()); s.openInMenu(Screen("Queues"), Screen("Queue")) }
        assertEquals("Queues Main", s.backPath())
    }

    @Test fun mainMenuHighlightsQueuesAfterLeavingAQueue() {
        val main = Screen("Main") { listOf("Playing", "Queues", "Albums").map { Row(it) {} } }.apply { rows; selected = 2 }
        val s = ScreenStack(main).apply { push(Screen("Albums")); openPlaying(playing()); openInMenu(Screen("Queues"), Screen("Queue")) }
        s.backPath()
        assertEquals("Queues", main.rows[main.selected].label)
    }

    @Test fun backClosesSearchAndOptions() {
        val s = ScreenStack(Screen("Main")).apply { push(Screen("Songs")); openResults(Screen("One", query = "one")); push(Screen("Artist")) }
        s.openResults(Screen("Two", query = "two")); assertEquals("Songs Main", s.backPath())
        s.openResults(Screen("Two", query = "two")); s.push(Screen("Options", isOption = true)); s.openPlaying(playing())
        assertEquals("Two Main", s.backPath())
    }

    @Test fun outerScreenTitleAndBackdrop() {
        assertEquals("Fishing Game Hit", shortTitle("Fishing Game Hit\uFF0F\u3064\u308A")); assertEquals("AC/DC", shortTitle("AC/DC"))
        assertEquals("\uFF0F", shortTitle("\uFF0F"))
        val white = -1; val black = 0xFF000000.toInt()
        assertTrue(blurredBackdrop(IntArray(64) { white }, 8).all { contrastWithWhite(it) >= 4.5 })
        // Half white, half black: the edge between them should soften, and the left stay left.
        val halves = blurredBackdrop(IntArray(1024) { if (it % 32 < 16) white else black }, 32)
        val row = halves.slice(0 until 32).map { it and 255 }
        assertEquals(row.sortedDescending(), row); assertTrue(row.distinct().size > 4); assertEquals(0, row.last())
    }

    @Test fun outerScreenShowsOnlyRealMusicVolumeChanges() {
        assertEquals(5, movedMusicVolume(3, 4, 5)); assertEquals(0, movedMusicVolume(3, 1, 0))
        assertEquals(null, movedMusicVolume(3, 5, 5)); assertEquals(null, movedMusicVolume(2, 4, 5)); assertEquals(null, movedMusicVolume(3, 4, -1))
    }

    @Test fun playCountsOnceAfterRealListening() {
        val timer = ListenTimer().apply { start(0) }
        assertFalse(timer.justCounted(29_999, 200_000))
        // An hour paused adds nothing.
        timer.stop(29_999); assertFalse(timer.justCounted(3_600_000, 200_000))
        timer.start(3_600_000)
        assertTrue(timer.justCounted(3_600_001, 200_000)); assertFalse(timer.justCounted(3_700_000, 200_000))
        timer.reset(); assertFalse(timer.justCounted(3_800_000, 200_000))
        timer.start(0); assertFalse(timer.justCounted(4_999, 10_000)); assertTrue(timer.justCounted(5_000, 10_000))
    }

    @Test fun playListsOrderAndRoundTrip() {
        val day = 86_400_000L
        val now = 100 * day
        val songs = listOf(track(1, "a"), track(2, "b"), track(3, "c"), track(4, "d"))
        val saved = PlayCounts().apply {
            repeat(2) { add(songs[0].path, now - 40 * day) }
            repeat(2) { add(songs[1].path, now - 5 * day) }
            add(songs[2].path, now - day)
        }
        val plays = PlayCounts(saved.toJson())
        fun List<Track>.titles() = joinToString("") { it.title }
        assertEquals("bac", plays.mostPlayed(songs).titles()); assertEquals(2, plays.count(songs[0].path))
        assertEquals("cba", plays.recentlyPlayed(songs).titles())
        assertEquals("da", plays.notPlayed(songs, now).titles())
    }

    @Test fun backupRoundTrip() {
        val q = queue("a", "b", "c", index = 1).apply { setShuffle(true, Random(4)); move(1); positionMs = 1234 }
        val lists = Playlists().apply { favorites.songs += "a"; create("Gym").songs += "b" }
        val settings = mapOf("repeat" to 2, "outer_screen" to true, "sort_SONGS" to "TITLE")
        val back = Backup.fromJson(Backup(99, QueueBook(mutableListOf(q)), lists, PlayCounts().apply { add("a", 7) }, settings).toJson())
        val restored = back.queues.current!!
        assertEquals(q.songs, restored.songs); assertEquals(q.current, restored.current); assertEquals(1234, restored.positionMs)
        restored.setShuffle(false); assertEquals(listOf("a", "b", "c"), restored.songs)
        assertEquals(listOf("Favorites", "Gym"), back.playlists.all.map { it.name }); assertEquals(listOf("a"), back.playlists.favorites.songs)
        assertEquals(1, back.plays.count("a")); assertEquals(7L, back.plays.of("a")!!.lastAt)
        assertEquals(settings, back.settings); assertEquals(99L, back.madeAt)
    }

    @Test fun badBackupsAreRefused() {
        val good = Backup(1, QueueBook(mutableListOf(queue("a"))), Playlists(), PlayCounts(), emptyMap()).toJson()
        for (bad in listOf("", "{}", good.dropLast(20), good.replace("\"flip_music_backup\":1", "\"flip_music_backup\":2")))
            assertThrows(Exception::class.java) { Backup.fromJson(bad) }
    }

    @Test fun playlistFileListsSongsFromTheMusicFolder() {
        val onCard = track(1, "Hit", artist = "Band", folder = "/storage/AB/Music/Band")
        val text = playlistFile(listOf(onCard.path, "/storage/AB/Sounds/a.mp3", "/storage/emulated/0/gone.mp3"), "/storage/AB") { if (it == onCard.path) onCard else null }
        assertEquals("#EXTM3U\n#EXTINF:1,Band - Hit\nBand/Hit.mp3\n../Sounds/a.mp3\n/storage/emulated/0/gone.mp3\n", text)
    }

    @Test fun backupPathsAreSafeAndNeverRepeat() {
        assertEquals("Queues/AC_DC_ Live_.m3u8", freePath("Queues", "AC/DC: Live?.m3u8", emptySet()))
        assertEquals("Queues/Disc 01 (3).m3u8", freePath("Queues", "Disc 01.m3u8", setOf("Queues/DISC 01.m3u8", "Queues/Disc 01 (2).m3u8")))
    }

    @Test fun playCountsMakeAValidSpreadsheet() {
        val plays = PlayCounts().apply { add("/a/once.mp3", 0); add("/a/twice.mp3", 0); add("/a/twice.mp3", 0) }
        val lines = playCountsCsv(plays) { if (it.endsWith("twice.mp3")) track(1, "Say \"Hi\", Ann", artist = "Band") else null }.trim().lines()
        assertEquals(3, lines.size)
        assertTrue(lines[1], lines[1].startsWith("\"Say \"\"Hi\"\", Ann\",\"Band\",2,"))
        assertTrue(lines[2], lines[2].startsWith("\"once.mp3\",\"\",1,") && lines[2].endsWith(",\"/a/once.mp3\""))
    }

    @Test fun backupSummaryCountsWhatIsInside() {
        val b = Backup(1, QueueBook(mutableListOf(queue("a"))), Playlists().apply { create("Gym") }, PlayCounts().apply { add("a", 7) }, emptyMap())
        assertEquals("2 playlists, 1 queue, play counts for 1 song, and settings.", b.summary())
    }

    @Test fun goToAndDetailsStayLastWhenAScreenAddsMoreOptions() {
        val rows = listOf("Play next", Menus.DETAILS, Menus.TO_ARTIST, Menus.TO_ALBUM, "Remove from queue", "Sort by").map { Row(it) {} }
        assertEquals(listOf("Play next", "Remove from queue", "Sort by", Menus.TO_ARTIST, Menus.TO_ALBUM, Menus.DETAILS), inMenuOrder(rows).map { it.label })
    }

    @Test fun goingToAnArtistFromNowPlayingBacksOutThroughArtists() {
        val main = Screen("Main") { listOf("Queues", "Artists").map { Row(it) {} } }
        val s = ScreenStack(main).apply { push(Screen("Queues")); openPlaying(playing()); push(Screen("Options", isOption = true)) }
        s.openInMenu(Screen("Artists"), Screen("Artist"))
        assertEquals("Artist", s.current.title); assertEquals("Artists Main", s.backPath())
        assertEquals("Artists", main.rows[main.selected].label)
    }

    @Test fun playlistChecklistAddsAndRemovesOnlyOnSave() {
        val p = Playlists().apply { create("Gym").songs += listOf("a", "b"); create("Road").songs += listOf("x") }
        fun songs(name: String) = p.all.first { it.name == name }.songs
        val list = PlaylistChecklist(p, listOf("a"))
        assertEquals(listOf(Tick.OFF, Tick.ON, Tick.OFF), list.boxes.map { it.tick })
        list.boxes[1].press(); list.boxes[2].press(); list.addNew("New")
        assertEquals("cancelled, so nothing changed", listOf("Favorites", "Gym", "Road"), p.all.map { it.name })
        assertEquals(listOf("a", "b"), songs("Gym"))
        assertTrue(list.save())
        assertEquals(listOf("b"), songs("Gym")); assertEquals(listOf("x", "a"), songs("Road")); assertEquals(listOf("a"), songs("New"))
        assertFalse(PlaylistChecklist(p, listOf("a")).save())
    }

    @Test fun playlistChecklistLeavesAPartlyAddedAlbumAlone() {
        val p = Playlists().apply { create("Gym").songs += listOf("a", "x") }
        val list = PlaylistChecklist(p, listOf("a", "b")); val gym = list.boxes[1]
        assertEquals(Tick.SOME, gym.tick); assertFalse(list.save())
        gym.press(); gym.press(); assertEquals(Tick.OFF, gym.tick)
        gym.press(); assertEquals("back to a dash", Tick.SOME, gym.tick); assertFalse(list.save())
        gym.press(); list.save(); assertEquals(listOf("a", "x", "b"), p.all[1].songs)
        PlaylistChecklist(p, listOf("a", "b")).apply { boxes[1].press(); save() }
        assertEquals(listOf("x"), p.all[1].songs)
    }

    @Test fun selectionKeepsListOrderAndTogglesAll() {
        val s = SongSelection(4, 2)
        s.toggle(3); s.toggle(0); assertEquals(listOf(0, 2, 3), s.positions)
        s.toggle(2); assertFalse(2 in s)
        s.toggleAll(); assertTrue(s.all); s.toggleAll(); assertEquals(emptyList<Int>(), s.positions)
    }

    @Test fun removingSeveralSongsKeepsTheRightOnePlaying() {
        fun q() = queue("a", "b", "c", "d", "e").apply { jumpTo(2) }
        q().run { assertFalse(removeAll(listOf(0, 4))); assertEquals("c", current); assertEquals(listOf("b", "c", "d"), songs) }
        q().run { assertTrue(removeAll(listOf(1, 2))); assertEquals("d", current) }
        q().run { assertTrue(removeAll(listOf(0, 2, 3, 4))); assertEquals("b", current) }
        q().run { assertTrue(removeAll((0..4).toList())); assertNull(current) }
    }

    @Test fun copiesOfAlertSoundsAreNotMusic() {
        val alerts = listOf(AlertSound("Ahead_default", 21039), AlertSound("Joyous", 5982))
        assertTrue(isAlertCopy("Ahead_default (Alarm)", 21039, alerts)); assertTrue(isAlertCopy("joyous", 5982, alerts))
        assertFalse("a real song with the same name", isAlertCopy("Joyous", 201000, alerts))
        assertFalse(isAlertCopy("Fishing", 5982, alerts))
    }
}
