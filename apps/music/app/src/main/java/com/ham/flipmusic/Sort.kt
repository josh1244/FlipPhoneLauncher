package com.ham.flipmusic

/** [down] is the direction a sort starts in. */
enum class Sort(val label: String, val down: Boolean = false) {
    NAME("Name"), TITLE("Title"), ARTIST("Artist"), ALBUM("Album"), FILE("File name"), LISTED("Order added"),
    TRACK("Track number"), DURATION("Duration", true), YEAR("Year", true), NEWEST("Date added", true), COUNT("Number of songs", true),
}

data class Order(val by: Sort, val down: Boolean = by.down) {
    val arrow get() = if (down) "\u2193" else "\u2191"

    /** Picking the current sort again reverses it. */
    fun pick(sort: Sort) = if (sort == by) copy(down = !down) else Order(sort)
}

/** The kinds of list that can be sorted. Each remembers its own order; the first is the default. */
enum class SortedList(vararg val choices: Sort) {
    SONGS(Sort.TITLE, Sort.ARTIST, Sort.ALBUM, Sort.DURATION, Sort.NEWEST),
    ALBUMS(Sort.NAME, Sort.ARTIST, Sort.YEAR, Sort.NEWEST),
    ARTISTS(Sort.NAME, Sort.COUNT, Sort.NEWEST),
    FOLDERS(Sort.TRACK, Sort.FILE, Sort.TITLE, Sort.DURATION, Sort.NEWEST),
    PLAYLISTS(Sort.LISTED, Sort.TITLE, Sort.ARTIST, Sort.DURATION, Sort.NEWEST),
    ALBUM_SONGS(Sort.TRACK, Sort.TITLE),
    ARTIST_SONGS(Sort.ALBUM, Sort.TITLE, Sort.DURATION, Sort.NEWEST),
}

private val byTitle = compareBy<Track> { sortKey(it.title) }
private val byFile = compareBy<Track> { it.path.lowercase() }
private val inAlbum = compareBy<Track>({ it.albumId }, { it.number }).then(byTitle)
private val byAlbum = compareBy<Track> { sortKey(it.album) }.then(inAlbum)

/** Only the chosen field reverses: Z to A by artist still plays each album in track order. */
fun sortTracks(tracks: List<Track>, order: Order): List<Track> {
    fun <T> Comparator<T>.turned() = if (order.down) reversed() else this
    return when (order.by) {
        Sort.TITLE -> tracks.sortedWith(byTitle.turned())
        Sort.ARTIST -> tracks.sortedWith(compareBy<Track> { sortKey(it.artist) }.turned().then(byAlbum))
        Sort.ALBUM -> tracks.sortedWith(compareBy<Track> { sortKey(it.album) }.turned().then(inAlbum))
        Sort.FILE -> tracks.sortedWith(byFile.turned())
        // Songs with no track number go last either way.
        Sort.TRACK -> tracks.sortedWith(compareBy<Track> { it.number == 0 }.then(compareBy<Track> { it.number }.turned()).then(byFile))
        Sort.DURATION -> tracks.sortedWith(compareBy<Track> { it.durationMs }.turned().then(byTitle))
        Sort.NEWEST -> tracks.sortedWith(compareBy<Track> { it.added }.turned())
        Sort.LISTED -> if (order.down) tracks.reversed() else tracks
        else -> tracks
    }
}

fun sortGroups(groups: List<Group>, order: Order): List<Group> {
    fun <T> Comparator<T>.turned() = if (order.down) reversed() else this
    val byName = compareBy<Group> { sortKey(it.name) }
    fun year(g: Group) = g.tracks.maxOf { it.year }
    return when (order.by) {
        Sort.NAME -> groups.sortedWith(byName.turned())
        Sort.ARTIST -> groups.sortedWith(compareBy<Group> { sortKey(it.tracks[0].artist) }.turned().then(byName))
        // Albums with no year go last either way.
        Sort.YEAR -> groups.sortedWith(compareBy<Group> { year(it) == 0 }.then(compareBy<Group> { year(it) }.turned()).then(byName))
        Sort.NEWEST -> groups.sortedWith(compareBy<Group> { g -> g.tracks.maxOf { it.added } }.turned().then(byName))
        Sort.COUNT -> groups.sortedWith(compareBy<Group> { it.tracks.size }.turned().then(byName))
        else -> groups
    }
}

/** What holding Up or Down shows for a song: the letter it is sorted under, if any. */
fun jumpName(t: Track, sort: Sort) = when (sort) {
    Sort.TITLE -> t.title
    Sort.ARTIST -> t.artist
    Sort.ALBUM -> t.album
    else -> null
}
