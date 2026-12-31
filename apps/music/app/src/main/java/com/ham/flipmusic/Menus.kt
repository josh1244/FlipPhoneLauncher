package com.ham.flipmusic


/** Keeps the same lines at the bottom of every Options menu, whatever else a screen adds. */
fun inMenuOrder(rows: List<Row>) = rows.sortedBy { Menus.LAST_ROWS.indexOf(it.label) }

/** Builds every list screen. */
class Menus(private val app: App, private val ui: MainActivity) {
    private val player get() = app.player
    private val library get() = app.library

    fun root() = Screen("Music") {
        listOf(
            Row("Now playing", opens = true) { ui.showPlaying() },
            Row("Queues", opens = true) { ui.push(queues()) },
            Row("Playlists", opens = true) { ui.push(playlists()) },
            Row("Artists", opens = true) { ui.push(artists()) },
            Row("Albums", opens = true) { ui.push(albums()) },
            Row("Songs", opens = true) { ui.push(songs("Songs", "songs", sorting = SortedList.SONGS) { library.songsBy(order(SortedList.SONGS)) }) },
            Row("Folders", opens = true) { ui.push(folders()) },
            Row("Shuffle songs") {
                if (library.songs.isEmpty()) ui.say(NO_SONGS) else playAll("songs", "Songs", library.songsBy(order(SortedList.SONGS)), true)
            },
            Row("Search", opens = true) { ui.askSearch("") },
            Row("Settings", opens = true) { ui.push(settings()) },
        )
    }

    /** Songs play as one "search" queue, so searching often doesn't push out other queues. */
    fun results(query: String) = Screen(query, "Nothing matches \"$query\". Press # to try again.", showsPosition = true, query = query) {
        val found = searchLibrary(library, query)
        found.artists.map { g -> Row(g.name, "Artist", true, { groupOptions(g) }) { ui.push(artist(g)) } } +
            found.albums.map { g -> Row(g.name, "Album", true, { groupOptions(g) }) { ui.push(songs(g.name, g.key) { g.tracks }) } } +
            songRows("search", "Search: $query", found.songs, null)
    }

    private fun settings() = Screen("Settings") {
        val store = app.store
        listOfNotNull(
            Row("Pause at volume 0", if (store.pauseAtZeroVolume) "On" else "Off") {
                store.pauseAtZeroVolume = !store.pauseAtZeroVolume; ui.refresh()
            },
            Row("Player background", if (store.coverBackground) "Cover" else "White") {
                store.coverBackground = !store.coverBackground; ui.refresh()
            },
            app.outerScreen.display?.let {
                Row("Show on outer screen", if (store.outerScreen) "On" else "Off") {
                    store.outerScreen = !store.outerScreen; app.outerScreen.update(); ui.refresh()
                }
            },
            Row("Back up and restore", opens = true) { ui.openBackup() },
        )
    }

    fun queues() = Screen("Queues", "Play something and its queue shows up here") {
        player.book.queues.map { q ->
            Row((if (q === player.queue) "\u25B8 " else "") + q.name, "${q.index + 1} of ${q.songs.size}", options = {
                listOf(
                    Row("View songs", opens = true) { ui.closeOptions(); ui.push(queueSongs(q)) },
                    saveQueueRow(q),
                    detailsRow { groupDetails(q.name, library.findAll(q.songs)) },
                    Row("Remove queue", opens = true) { ui.push(confirmRemove(q)) },
                )
            }) { player.switchTo(q); ui.showPlaying() }
        }
    }

    /** Long values scroll when selected. */
    private fun detailsRow(lines: () -> List<String>) = Row(DETAILS, opens = true) {
        ui.closeOptions()
        val shown = lines()
        ui.push(Screen("Details", isDetails = true) { shown.map { Row(it) {} } })
    }

    private fun saveQueueRow(q: PlayQueue) = Row("Save as playlist") {
        ui.closeOptions()
        ui.askName(q.name) { app.playlists.create(it).songs += q.songs.distinct(); savePlaylists(); ui.say("Saved $it") }
    }

    fun queueSongs(q: PlayQueue): Screen = Screen(q.name, showsPosition = true) {
        if (q !in player.book.queues) emptyList() else q.songs.mapIndexed { i, path ->
            val t = library.find(path)
            Row((if (i == q.index) "\u25B8 " else "") + (t?.title ?: path.substringAfterLast('/')), options = {
                t?.let { songOptions(it) }.orEmpty() + Row("Remove from queue") { player.removeSongs(q, listOf(i)); ui.closeOptions() }
            }, hold = { ui.push(selectInQueue(q, i)) }) {
                // Picking the current song resumes it instead of restarting.
                if (q !== player.queue || i != q.index) { if (q !== player.queue) player.switchTo(q); player.jumpTo(i) } else player.play()
                ui.showPlaying()
            }
        }
    }.also { it.selected = q.index }

    private fun selectInQueue(q: PlayQueue, start: Int): Screen {
        val songs = q.songs.toList()
        val tracks = songs.map { library.find(it) }
        val names = songs.mapIndexed { i, path -> tracks[i]?.title ?: path.substringAfterLast('/') }
        return selectSongs(names, start) { picked ->
            selectionOptions(picked.mapNotNull { tracks[it] }) + Row("Remove from queue", opens = picked.size == songs.size) {
                if (picked.size == q.songs.size) ui.push(confirmRemove(q))
                else { player.removeSongs(q, picked); ui.say("Removed ${songCount(picked.size)}"); ui.closeOptions() }
            }
        }
    }

    /** A checklist of [names]. The right soft key opens [options] for the ticked positions. */
    private fun selectSongs(names: List<String>, start: Int, options: (List<Int>) -> List<Row>): Screen {
        val selection = SongSelection(names.size, start)
        val openOptions = {
            if (selection.positions.isEmpty()) ui.say("Tick a song first")
            else ui.push(Screen("Options", isOption = true) { options(selection.positions) })
        }
        return Screen("Select songs", isOption = true, rightKey = RightKey("Options", openOptions), liveTitle = { "${selection.positions.size} selected" }) {
            listOf(Row(if (selection.all) "Select none" else "Select all") { selection.toggleAll(); ui.refresh() }) +
                names.mapIndexed { i, name -> Row(name, checked = if (i in selection) Tick.ON else Tick.OFF) { selection.toggle(i); ui.refresh() } }
        }.also { it.selected = start + 1 }
    }

    private fun selectionOptions(tracks: List<Track>) = if (tracks.isEmpty()) emptyList() else listOf(
        Row("Add to playlist", opens = true) { ui.push(pickPlaylist(tracks)) },
        Row("Play next") { playNext(tracks) },
        Row("Add to queue", opens = true) { ui.push(pickQueue(tracks)) },
    )

    private fun playNext(tracks: List<Track>) {
        val q = player.queue
        if (q == null) player.open("song:${tracks[0].path}", tracks[0].title, tracks, 0)
        else { q.playNext(tracks.map { it.path }); player.edited(); ui.say("Playing next") }
        ui.closeOptions()
    }

    private fun songCount(n: Int) = if (n == 1) "1 song" else "$n songs"

    private fun playlists() = Screen("Playlists") {
        app.playlists.all.map { p ->
            val key = "playlist:${p.id}"
            Row(p.name, "${library.findAll(p.songs).size}", true, options = {
                groupOptions(Group(key, p.name, playlistTracks(p))) + if (p.id == 0L) emptyList() else listOf(
                    Row("Rename") { ui.closeOptions(); ui.askName(p.name) { p.name = it; savePlaylists() } },
                    Row("Delete playlist", opens = true) { ui.push(confirmDelete(p)) },
                )
            }) { ui.push(playlistSongs(p, key)) }
        } + Row("Recently added", "${library.recent.size}", true, { groupOptions(Group("recent", "Recently added", library.recent)) }) {
            ui.push(songs("Recently added", "recent", NO_SONGS) { library.recent })
        } + playLists() + library.systemPlaylists.map { g -> groupRow(g) } +
            Row("New playlist") { ui.askName("") { app.playlists.create(it); savePlaylists() } }
    }

    private fun playLists(): List<Row> {
        val plays = app.plays
        fun row(name: String, key: String, empty: String, value: (Track) -> String = { "" }, from: () -> List<Track>) =
            Row(name, "${from().size}", true, { groupOptions(Group(key, name, from())) }) { ui.push(songs(name, key, empty, value = value, from = from)) }
        return listOf(
            row("Most played", "most_played", NO_PLAYS, { "${plays.count(it.path)}" }) { plays.mostPlayed(library.songs) },
            row("Recently played", "recently_played", NO_PLAYS) { plays.recentlyPlayed(library.songs) },
            row("Not played", "not_played", "You've played every song in the last 30 days.") {
                plays.notPlayed(library.songs, System.currentTimeMillis())
            },
        )
    }

    private fun confirmRemove(q: PlayQueue) = Screen("Remove this queue?", isOption = true) {
        listOf(
            Row("Keep it") { ui.closeOptions() },
            Row("Remove queue") { player.removeQueue(q); ui.closeOptions() },
        )
    }

    private fun confirmDelete(p: Playlist) = Screen("Delete ${p.name}?", isOption = true) {
        listOf(
            Row("Keep it") { ui.closeOptions() },
            Row("Delete playlist") { app.playlists.all.remove(p); savePlaylists(); ui.closeOptions() },
        )
    }

    private fun playlistSongs(p: Playlist, key: String) =
        songs(p.name, key, "No songs yet. Press Options on a song to add it.", sorting = SortedList.PLAYLISTS) { playlistTracks(p) }

    private fun playlistTracks(p: Playlist) = sortTracks(library.findAll(p.songs), order(SortedList.PLAYLISTS))

    private fun artists(): Screen = Screen("Artists", NO_SONGS, SortedList.ARTISTS) {
        val order = order(SortedList.ARTISTS)
        sortGroups(library.artists, order).map { g ->
            val count = if (order.by == Sort.COUNT) "${g.tracks.size}" else ""
            Row(g.name, count, true, { groupOptions(g) }, if (order.by == Sort.NAME) g.name else null) { ui.push(artist(g)) }
        }
    }

    private fun artist(g: Group): Screen = Screen(g.name, sorting = SortedList.ALBUMS) {
        listOf(Row("All songs", "${g.tracks.size}", true) { ui.push(artistSongs(g)) }) +
            sortGroups(Library.albumsOf(g.tracks), order(SortedList.ALBUMS)).map { a ->
                // An artist's part of a shared album is a different set of songs from the whole album.
                groupRow(Group("${g.key}/${a.key}", a.name, a.tracks))
            }
    }

    private fun albums(): Screen = Screen("Albums", NO_SONGS, SortedList.ALBUMS) {
        val order = order(SortedList.ALBUMS)
        sortGroups(library.albums, order).map {
            groupRow(it, if (order.by == Sort.NAME) it.name else if (order.by == Sort.ARTIST) it.tracks[0].artist else null)
        }
    }

    /** Starts inside the only volume, or lists them when both the phone and the card have music. */
    private fun folders() = Screen("Folders", NO_SONGS, SortedList.FOLDERS) {
        library.folders.singleOrNull()?.let { folderRows(it) } ?: library.folders.map { folderRow(it) }
    }

    // Looked up by path each time, so an open folder follows changes to the music.
    private fun folder(path: String) = Screen(folderLabel(path), NO_SONGS, SortedList.FOLDERS) {
        library.folder(path)?.let { folderRows(it) } ?: emptyList()
    }

    private fun folderRows(f: Folder): List<Row> {
        val order = order(SortedList.FOLDERS)
        return f.folders.map { folderRow(it) } +
            songRows("folder:${f.path}", library.folderTitle(f.path), sortTracks(f.tracks, order), order)
    }

    private fun folderRow(f: Folder): Row {
        val tracks = f.allTracks(order(SortedList.FOLDERS))
        // With subfolders this plays more than the folder's own songs, so it gets its own queue.
        val key = if (f.folders.isEmpty()) "folder:${f.path}" else "tree:${f.path}"
        return Row(f.name, "${tracks.size}", true, options = { groupOptions(Group(key, library.folderTitle(f.path), tracks)) }) {
            ui.push(folder(f.path))
        }
    }

    private fun order(list: SortedList) = app.store.order(list)

    fun sortRow(list: SortedList) = order(list).let { Row("Sort by", "${it.by.label} ${it.arrow}", true) { ui.push(pickSort(list)) } }

    fun pickSort(list: SortedList) = Screen("Sort by", isOption = true) {
        val now = order(list)
        list.choices.map {
            val on = it == now.by
            Row((if (on) "\u25B8 " else "") + it.label, if (on) now.arrow else "") { app.store.setOrder(list, now.pick(it)); ui.sorted() }
        }
    }.also { it.selected = list.choices.indexOf(order(list).by) }

    private fun groupRow(g: Group, jump: String? = null): Row =
        Row(g.name, "${g.tracks.size}", true, { groupOptions(g) }, jump) { ui.push(albumSongs(g)) }

    private fun albumSongs(g: Group) =
        songs(g.name, g.key, sorting = SortedList.ALBUM_SONGS) { sortTracks(g.tracks, order(SortedList.ALBUM_SONGS)) }

    private fun artistSongs(g: Group) =
        songs(g.name, g.key, sorting = SortedList.ARTIST_SONGS) { sortTracks(g.tracks, order(SortedList.ARTIST_SONGS)) }

    private fun songs(
        title: String, key: String, empty: String = NO_SONGS, sorting: SortedList? = null,
        value: (Track) -> String = { "" }, from: () -> List<Track>,
    ): Screen = Screen(title, empty, sorting) {
        songRows(key, title, from(), sorting?.let { order(it) }, value)
    }

    private fun songRows(
        key: String, queueName: String, tracks: List<Track>, order: Order?, value: (Track) -> String = { "" },
    ) = tracks.mapIndexed { i, t ->
        Row(t.title, if (order?.by == Sort.DURATION) formatTime(t.durationMs) else value(t), options = { songOptions(t) }, hold = {
            ui.push(selectSongs(tracks.map { it.title }, i) { picked -> selectionOptions(picked.map { tracks[it] }) })
        }, jump = order?.let { jumpName(t, it.by) }) {
            player.open(key, queueName, tracks, i)
            ui.showPlaying()
        }
    }

    private fun playAll(key: String, name: String, tracks: List<Track>, shuffle: Boolean) {
        ui.closeOptions()
        if (tracks.isEmpty()) return ui.say("No songs to play")
        player.open(key, name, tracks, 0, shuffle)
        ui.showPlaying()
    }

    private fun groupOptions(g: Group) = listOf(
        Row("Play") { playAll(g.key, g.name, g.tracks, false) },
        Row("Shuffle") { playAll(g.key, g.name, g.tracks, true) },
        Row("Add to queue", opens = true) { ui.push(pickQueue(g.tracks)) },
        Row("Add to playlist", opens = true) { ui.push(pickPlaylist(g.tracks)) },
        detailsRow { groupDetails(g.name, g.tracks) },
    )

    private fun songOptions(t: Track): List<Row> = listOf(
        Row("Add to playlist", opens = true) { ui.push(pickPlaylist(listOf(t))) },
        Row("Play next") { playNext(listOf(t)) },
        Row("Add to queue", opens = true) { ui.push(pickQueue(listOf(t))) },
        detailsRow { songDetails(app, t) },
    ) + goToRows(t)

    /** Voice recordings have no artist or album in the menus, so they get neither line. */
    private fun goToRows(t: Track): List<Row> = listOfNotNull(
        library.artists.find { t in it.tracks }?.let { g ->
            Row(TO_ARTIST, opens = true) {
                ui.openInMenu(artists().also { it.selected = sortGroups(library.artists, order(SortedList.ARTISTS)).indexOf(g) }, artist(g))
            }
        },
        library.albums.find { t in it.tracks }?.let { g ->
            Row(TO_ALBUM, opens = true) {
                ui.openInMenu(albums().also { it.selected = sortGroups(library.albums, order(SortedList.ALBUMS)).indexOf(g) }, albumSongs(g))
            }
        },
    )

    fun toggleFavorite(t: Track) {
        val f = app.playlists.favorites.songs
        if (!f.remove(t.path)) f.add(t.path)
        savePlaylists()
    }

    private fun pickQueue(tracks: List<Track>) = Screen("Add to queue", "Play something first to start a queue", isOption = true) {
        player.book.queues.map { q ->
            Row(q.name, "${q.songs.size}") {
                q.add(tracks.map { it.path }); player.edited(); ui.say("Added to ${q.name}"); ui.closeOptions()
            }
        }
    }

    private fun pickPlaylist(tracks: List<Track>): Screen {
        val list = PlaylistChecklist(app.playlists, tracks.map { it.path })
        return Screen("Add to playlist", isOption = true, rightKey = RightKey("Save") {
            if (list.save()) { savePlaylists(); ui.say("Saved") }
            ui.closeOptions()
        }) {
            list.boxes.map { box ->
                Row(box.name, checked = box.tick) { box.press(); ui.refresh() }
            } + Row("New playlist") { ui.askName("") { list.addNew(it) } }
        }
    }

    fun playingOptions(): List<Row> {
        val q = player.queue ?: return emptyList()
        val t = player.track
        return listOfNotNull(
            t?.let { Row("Add to playlist", opens = true) { ui.push(pickPlaylist(listOf(it))) } },
            Row("Shuffle", if (q.shuffled) "On" else "Off") { player.setShuffle(!q.shuffled) },
            Row("Repeat", player.repeat.label) { ui.cycleRepeat() },
            t?.let { detailsRow { songDetails(app, it) } },
        ) + t?.let { goToRows(it) }.orEmpty()
    }

    private fun savePlaylists() { app.store.savePlaylists(app.playlists); ui.refresh() }

    companion object {
        const val TO_ARTIST = "Go to artist"
        const val TO_ALBUM = "Go to album"
        const val DETAILS = "Details"
        val LAST_ROWS = listOf(TO_ARTIST, TO_ALBUM, DETAILS)
        const val NO_SONGS = "No songs found. Copy music to the phone or SD card."
        const val NO_PLAYS = "Nothing yet. A song counts after 30 seconds of listening."
    }
}
