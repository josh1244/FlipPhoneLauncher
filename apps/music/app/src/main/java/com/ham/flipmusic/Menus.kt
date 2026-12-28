package com.ham.flipmusic

import android.text.format.DateFormat
import android.util.Log
import java.io.File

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
            Row("Back up to SD card", "") { ui.backUp() },
            app.backupCard.backups.size.takeIf { it > 0 }?.let { Row("Restore backup", "$it", true) { ui.push(backups()) } },
        )
    }

    private fun backups() = Screen("Restore backup") {
        app.backupCard.backups.map { file ->
            val name = file.parentFile!!.name
            Row(backupTime(name)?.let { backupDate(it) } ?: name, opens = true) { confirmRestore(file) }
        }
    }

    private fun backupDate(ms: Long) = DateFormat.format("MMM d yyyy, h:mm a", ms).toString()

    private fun confirmRestore(file: File) {
        val backup = try { Backup.fromJson(file.readText()) } catch (e: Exception) {
            Log.e("FlipMusic", "Couldn't read ${file.path}", e)
            return ui.say("Can't read this backup")
        }
        ui.push(Screen("Replace everything?", isOption = true) {
            listOf(
                Row("Keep what I have") { ui.closeOptions() },
                Row("Use this backup") {
                    app.restore(backup); ui.closeOptions(); ui.refresh(); ui.say("Backup restored")
                },
            )
        })
    }

    fun queues() = Screen("Queues", "Play something and its queue shows up here") {
        player.book.queues.map { q ->
            Row((if (q === player.queue) "\u25B8 " else "") + q.name, "${q.index + 1} of ${q.songs.size}", options = {
                listOf(
                    Row("View songs", opens = true) { ui.closeOptions(); ui.push(queueSongs(q)) },
                    saveQueueRow(q),
                    detailsRow { groupDetails(q.name, library.findAll(q.songs)) },
                    Row("Remove queue") { player.removeQueue(q); ui.closeOptions() },
                )
            }) { player.switchTo(q); ui.showPlaying() }
        }
    }

    /** Long values scroll when selected. */
    private fun detailsRow(lines: () -> List<String>) = Row("Details", opens = true) {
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
                listOf(Row("Remove from queue") { player.removeSong(q, i); ui.closeOptions() }) +
                    (t?.let { songOptions(it) } ?: emptyList())
            }) {
                // Picking the current song resumes it instead of restarting.
                if (q !== player.queue || i != q.index) { if (q !== player.queue) player.switchTo(q); player.jumpTo(i) } else player.play()
                ui.showPlaying()
            }
        }
    }.also { it.selected = q.index }

    private fun playlists() = Screen("Playlists") {
        app.playlists.all.map { p ->
            val key = "playlist:${p.id}"
            Row(p.name, "${library.findAll(p.songs).size}", true, options = {
                groupOptions(Group(key, p.name, playlistTracks(p))) + if (p.id == 0L) emptyList() else listOf(
                    Row("Rename") { ui.closeOptions(); ui.askName(p.name) { p.name = it; savePlaylists() } },
                    Row("Delete playlist", opens = true) { ui.push(confirmDelete(p)) },
                )
            }) { ui.push(playlistSongs(p, key)) }
        } + Row("Recently added", "${library.recent.size}", true) {
            ui.push(songs("Recently added", "recent", NO_SONGS) { library.recent })
        } + playLists() + library.systemPlaylists.map { g -> groupRow(g) } +
            Row("New playlist") { ui.askName("") { app.playlists.create(it); savePlaylists() } }
    }

    private fun playLists(): List<Row> {
        val plays = app.plays
        fun row(name: String, key: String, empty: String, value: (Track) -> String = { "" }, from: () -> List<Track>) =
            Row(name, "${from().size}", true) { ui.push(songs(name, key, empty, value = value, from = from)) }
        return listOf(
            row("Most played", "most_played", NO_PLAYS, { "${plays.count(it.path)}" }) { plays.mostPlayed(library.songs) },
            row("Recently played", "recently_played", NO_PLAYS) { plays.recentlyPlayed(library.songs) },
            row("Not played", "not_played", "You've played every song in the last 30 days.") {
                plays.notPlayed(library.songs, System.currentTimeMillis())
            },
        )
    }

    private fun confirmDelete(p: Playlist) = Screen("Delete ${p.name}?", isOption = true) {
        listOf(
            Row("Keep it") { ui.closeOptions() },
            Row("Delete playlist") { app.playlists.all.remove(p); savePlaylists(); ui.closeOptions() },
        )
    }

    private fun playlistSongs(p: Playlist, key: String) =
        songs(p.name, key, "No songs yet. Hold OK on a song to add it.", extra = { t ->
            listOf(Row("Remove from playlist") { p.songs.remove(t.path); savePlaylists(); ui.closeOptions() })
        }, sorting = SortedList.PLAYLISTS) { playlistTracks(p) }

    private fun playlistTracks(p: Playlist) = sortTracks(library.findAll(p.songs), order(SortedList.PLAYLISTS))

    private fun artists() = Screen("Artists", NO_SONGS, SortedList.ARTISTS) {
        val order = order(SortedList.ARTISTS)
        sortGroups(library.artists, order).map { g ->
            val count = if (order.by == Sort.COUNT) "${g.tracks.size}" else ""
            Row(g.name, count, true, { groupOptions(g) }, if (order.by == Sort.NAME) g.name else null) { ui.push(artist(g)) }
        }
    }

    private fun artist(g: Group) = Screen(g.name, sorting = SortedList.ALBUMS) {
        listOf(Row("All songs", "${g.tracks.size}", true) { ui.push(songs(g.name, g.key) { g.tracks }) }) +
            sortGroups(Library.albumsOf(g.tracks), order(SortedList.ALBUMS)).map { a ->
                // An artist's part of a shared album is a different set of songs from the whole album.
                groupRow(Group("${g.key}/${a.key}", a.name, a.tracks))
            }
    }

    private fun albums() = Screen("Albums", NO_SONGS, SortedList.ALBUMS) {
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

    private fun groupRow(g: Group, jump: String? = null) =
        Row(g.name, "${g.tracks.size}", true, { groupOptions(g) }, jump) { ui.push(songs(g.name, g.key) { g.tracks }) }

    private fun songs(
        title: String, key: String, empty: String = NO_SONGS, sorting: SortedList? = null,
        extra: (Track) -> List<Row> = { emptyList() }, value: (Track) -> String = { "" }, from: () -> List<Track>,
    ) = Screen(title, empty, sorting) {
        songRows(key, title, from(), sorting?.let { order(it) }, extra, value)
    }

    private fun songRows(
        key: String, queueName: String, tracks: List<Track>, order: Order?, extra: (Track) -> List<Row> = { emptyList() },
        value: (Track) -> String = { "" },
    ) = tracks.mapIndexed { i, t ->
        Row(t.title, if (order?.by == Sort.DURATION) formatTime(t.durationMs) else value(t), options = { songOptions(t) + extra(t) }, jump = order?.let { jumpName(t, it.by) }) {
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

    private fun songOptions(t: Track) = listOf(
        Row("Play next") {
            val q = player.queue
            if (q == null) player.open("song:${t.path}", t.title, listOf(t), 0)
            else { q.playNext(listOf(t.path)); player.edited(); ui.say("Playing next") }
            ui.closeOptions()
        },
        Row("Add to queue", opens = true) { ui.push(pickQueue(listOf(t))) },
        Row("Add to playlist", opens = true) { ui.push(pickPlaylist(listOf(t))) },
        favoriteRow(t),
        detailsRow { songDetails(app, t) },
    )

    private fun favoriteRow(t: Track) =
        Row(if (t.path in app.playlists.favorites.songs) "Remove favorite" else "Add to favorites") { toggleFavorite(t); ui.closeOptions() }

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

    private fun pickPlaylist(tracks: List<Track>) = Screen("Add to playlist", isOption = true) {
        fun addTo(p: Playlist) {
            p.songs += tracks.map { it.path }.filterNot { it in p.songs }
            savePlaylists()
            ui.say("Added to ${p.name}")
        }
        app.playlists.all.map { p -> Row(p.name, "${p.songs.size}") { addTo(p); ui.closeOptions() } } +
            Row("New playlist") { ui.closeOptions(); ui.askName("") { addTo(app.playlists.create(it)) } }
    }

    fun playingOptions(): List<Row> {
        val q = player.queue ?: return emptyList()
        val t = player.track
        return listOfNotNull(
            saveQueueRow(q),
            Row("Shuffle", if (q.shuffled) "On" else "Off") { player.setShuffle(!q.shuffled) },
            Row("Repeat", player.repeat.label) { ui.cycleRepeat() },
            t?.let { favoriteRow(it) },
            t?.let { Row("Add to playlist", opens = true) { ui.push(pickPlaylist(listOf(it))) } },
            t?.let { detailsRow { songDetails(app, it) } },
        )
    }

    private fun savePlaylists() { app.store.savePlaylists(app.playlists); ui.refresh() }

    companion object {
        const val NO_SONGS = "No songs found. Copy music to the phone or SD card."
        const val NO_PLAYS = "Nothing yet. A song counts after 30 seconds of listening."
    }
}
