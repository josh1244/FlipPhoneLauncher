package com.ham.flipmusic

import android.content.Context
import android.media.MediaMetadataRetriever
import android.text.format.DateFormat
import java.io.File
import java.util.Date

fun formatSize(bytes: Long) = if (bytes >= 1_000_000_000) "%.1f GB".format(bytes / 1e9) else "%.1f MB".format(bytes / 1e6)

fun songDetails(context: Context, t: Track): List<String> {
    val plays = context.app.plays.of(t.path)
    fun day(ms: Long) = DateFormat.getMediumDateFormat(context).format(Date(ms))
    val r = MediaMetadataRetriever()
    fun tag(key: Int) = try { r.extractMetadata(key)?.trim()?.ifEmpty { null } } catch (e: Exception) { null }
    try { r.setDataSource(context, t.uri) } catch (e: Exception) { /* Fields it can't read are left out. */ }
    val year = tag(MediaMetadataRetriever.METADATA_KEY_YEAR) ?: tag(MediaMetadataRetriever.METADATA_KEY_DATE)
    val genre = tag(MediaMetadataRetriever.METADATA_KEY_GENRE)
    val bitrate = tag(MediaMetadataRetriever.METADATA_KEY_BITRATE)?.toIntOrNull()
    try { r.release() } catch (e: Exception) { }
    // Android stores disc 2, track 5 as 2005.
    val number = t.number % 1000
    return listOfNotNull(
        "Title: ${t.title}",
        "Artist: ${t.artist}",
        "Album: ${t.album}",
        if (number > 0) "Track: $number" + (if (t.number >= 1000) ", disc ${t.number / 1000}" else "") else null,
        year?.let { "Year: $it" },
        genre?.let { "Genre: $it" },
        "Length: ${formatTime(t.durationMs)}",
        "Format: ${t.path.substringAfterLast('.').uppercase()}" + (bitrate?.let { ", ${it / 1000} kbps" } ?: ""),
        "Size: ${formatSize(File(t.path).length())}",
        "Added: ${day(t.added * 1000)}",
        "Plays: ${plays?.count ?: 0}",
        plays?.let { "Last played: ${day(it.lastAt)}" },
        "Folder: ${t.folder}",
    )
}

fun groupDetails(name: String, tracks: List<Track>): List<String> {
    fun line(what: String, names: List<String>) =
        if (names.size == 1) "$what: ${names[0]}" else "${what}s: ${names.size}"
    if (tracks.isEmpty()) return listOf("Name: $name", "Songs: 0")
    return listOf(
        "Name: $name",
        "Songs: ${tracks.size}",
        "Length: ${formatTime(tracks.fold(0L) { sum, t -> sum + t.durationMs }.coerceAtMost(Int.MAX_VALUE.toLong()).toInt())}",
        line("Artist", tracks.map { it.artist }.distinct()),
        line("Album", tracks.map { it.album }.distinct()),
        "Size: ${formatSize(tracks.sumOf { File(it.path).length() })}",
    )
}
