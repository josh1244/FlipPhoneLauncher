package com.ham.flipmusic

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.media.MediaMetadataRetriever
import android.util.LruCache
import java.io.File

private const val SIZE = 200
private val COVER_NAMES = listOf("cover.jpg", "folder.jpg", "cover.png", "folder.png", "album.jpg", "front.jpg")

/**
 * Finds a song's embedded picture, else a cover image beside it, scaled down for this small screen.
 * Songs sharing a picture share one bitmap, so an album costs one cache entry.
 */
class ArtCache(private val context: Context) {
    private val byPicture = LruCache<String, Bitmap>(8)
    private val pictureOf = LruCache<String, String>(500)

    /** Returns at once if the song's picture is in memory. */
    fun peek(path: String): Bitmap? = pictureOf.get(path)?.let { byPicture.get(it) }

    fun hasNone(path: String) = pictureOf.get(path) == NONE

    /** Reads files, so call it off the main thread. */
    fun load(t: Track): Bitmap? {
        peek(t.path)?.let { return it }
        val embedded = embeddedPicture(t)
        val beside = if (embedded != null) null else COVER_NAMES.map { File(t.folder, it) }.firstOrNull { it.canRead() }
        val key = if (embedded != null) "${embedded.size}:${embedded.contentHashCode()}" else beside?.path ?: NONE
        val bitmap = byPicture.get(key) ?: try {
            if (embedded != null) decode { BitmapFactory.decodeByteArray(embedded, 0, embedded.size, it) }
            else beside?.let { f -> decode { BitmapFactory.decodeFile(f.path, it) } }
        } catch (e: Exception) { null }
        if (bitmap != null) byPicture.put(key, bitmap)
        pictureOf.put(t.path, if (bitmap != null) key else NONE)
        return bitmap
    }

    private fun embeddedPicture(t: Track): ByteArray? {
        val r = MediaMetadataRetriever()
        return try {
            r.setDataSource(context, t.uri)
            r.embeddedPicture
        } catch (e: Exception) { null } finally { try { r.release() } catch (e: Exception) { } }
    }

    private companion object { const val NONE = "none" }
}

private fun decode(read: (BitmapFactory.Options) -> Bitmap?): Bitmap? {
    val o = BitmapFactory.Options().apply { inJustDecodeBounds = true }
    read(o)
    val shorter = minOf(o.outWidth, o.outHeight)
    if (shorter <= 0) return null
    o.inJustDecodeBounds = false
    o.inSampleSize = Integer.highestOneBit(maxOf(1, shorter / SIZE))
    return read(o)
}
