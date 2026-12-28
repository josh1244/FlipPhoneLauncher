package com.ham.flipmusic

import java.text.Normalizer

private val ACCENTS = Regex("\\p{InCombiningDiacriticalMarks}+")

private fun plain(s: String) = Normalizer.normalize(s, Normalizer.Form.NFKD).replace(ACCENTS, "").lowercase()

class SearchResults(val artists: List<Group>, val albums: List<Group>, val songs: List<Track>)

/**
 * Finds what contains every word of [query], ignoring case and accents. A song needs a word in its
 * title; the rest may be in its artist or album, so an artist's name alone doesn't list all their songs.
 */
fun searchLibrary(library: Library, query: String): SearchResults {
    val words = plain(query).split(' ').filter { it.isNotEmpty() }
    if (words.isEmpty()) return SearchResults(emptyList(), emptyList(), emptyList())
    fun inName(g: Group) = plain(g.name).let { name -> words.all { it in name } }
    return SearchResults(library.artists.filter(::inName), library.albums.filter(::inName), library.songs.filter { t ->
        val title = plain(t.title)
        val everything = "$title ${plain(t.artist)} ${plain(t.album)}"
        words.any { it in title } && words.all { it in everything }
    })
}
