package com.ham.flipmusic

import android.content.Context
import android.content.Intent
import android.media.MediaScannerConnection
import android.net.Uri
import android.os.Environment
import android.os.storage.StorageManager
import android.os.storage.StorageVolume
import android.provider.DocumentsContract
import java.io.File
import java.io.IOException

private const val FOLDER = "Backups"
private const val DATA_FILE = "backup.json"
private const val ANY_FILE = "application/octet-stream"

/** Dated backups at the top of the SD card, never overwritten. Android allows reading them but asks once before writing. */
class BackupCard(private val context: Context) {
    private val resolver = context.contentResolver

    private fun volume(): StorageVolume? = context.getSystemService(StorageManager::class.java).storageVolumes
        .find { !it.isPrimary && it.uuid != null && it.state == Environment.MEDIA_MOUNTED }

    /** The card's path, or null without a card. */
    val root get() = volume()?.let { "/storage/${it.uuid}" }

    /** Newest first. One cut short has no data file, so it isn't listed. */
    val backups: List<File>
        get() = root?.let { File(it, FOLDER).listFiles() }.orEmpty().map { File(it, DATA_FILE) }.filter { it.exists() }
            .sortedByDescending { it.parentFile!!.name }

    /** The folder picker can't be worked with this phone's keys; this pop-up can. */
    @Suppress("DEPRECATION")
    fun accessRequest(): Intent? = volume()?.createAccessIntent(null)

    /** Keeps only this access, dropping any for an older folder. */
    fun allowed(tree: Uri) {
        val access = Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
        resolver.takePersistableUriPermission(tree, access)
        resolver.persistedUriPermissions.filter { it.uri != tree }.forEach { resolver.releasePersistableUriPermission(it.uri, access) }
    }

    private fun tree(): Uri? {
        val id = "${volume()?.uuid}:"
        return resolver.persistedUriPermissions.find { it.isWritePermission && DocumentsContract.getTreeDocumentId(it.uri) == id }?.uri
    }

    val canWrite get() = tree() != null

    /** [lists] holds named playlist files by folder; Android fixes names the card can't hold or that repeat. The data file goes last, marking the backup complete. */
    fun write(name: String, data: String, lists: Map<String, List<Pair<String, String>>>) {
        val tree = tree() ?: throw IOException("No access to the SD card")
        val top = DocumentsContract.getTreeDocumentId(tree)
        fun document(id: String) = DocumentsContract.buildDocumentUriUsingTree(tree, id)
        fun create(parent: Uri, type: String, name: String) =
            DocumentsContract.createDocument(resolver, parent, type, name) ?: throw IOException("Couldn't create $name")
        fun folder(parent: Uri, name: String) = create(parent, DocumentsContract.Document.MIME_TYPE_DIR, name)
        fun save(parent: Uri, name: String, text: String) {
            val file = create(parent, ANY_FILE, name)
            resolver.openOutputStream(file)!!.use { it.write(text.toByteArray()) }
            val saved = resolver.openInputStream(file)!!.use { String(it.readBytes()) }
            if (saved != text) throw IOException("$name read back as ${saved.length} characters, expected ${text.length}")
        }

        val home = if (File(root!!, FOLDER).exists()) document("$top$FOLDER") else folder(document(top), FOLDER)
        val backup = folder(home, name)
        try {
            // Otherwise Android lists the playlist copies as playlists of their own.
            save(backup, ".nomedia", "")
            for ((folderName, files) in lists) if (files.isNotEmpty()) {
                val inside = folder(backup, folderName)
                files.forEach { (fileName, text) -> save(inside, fileName, text) }
            }
            save(backup, DATA_FILE, data)
        } catch (e: Exception) {
            DocumentsContract.deleteDocument(resolver, backup)
            throw e
        }
        // Computers only see files Android has indexed, and it skips playlist files unless told they're text.
        val files = backups.flatMap { it.parentFile!!.walk() }.filter { it.isFile }.map { it.path }.toTypedArray()
        MediaScannerConnection.scanFile(context, files, Array(files.size) { "text/plain" }, null)
    }
}
