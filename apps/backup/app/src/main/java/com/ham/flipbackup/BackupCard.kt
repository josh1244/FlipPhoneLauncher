package com.ham.flipbackup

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
private const val DIR = DocumentsContract.Document.MIME_TYPE_DIR

/** Dated folders in Backups on the SD card. None is ever overwritten. */
class BackupCard(private val context: Context) {
    private val resolver = context.contentResolver
    private val settings = Settings(context)

    private fun volume(): StorageVolume? = context.getSystemService(StorageManager::class.java).storageVolumes
        .find { !it.isPrimary && it.uuid != null && it.state == Environment.MEDIA_MOUNTED }

    private val home get() = volume()?.let { File("/storage/${it.uuid}/$FOLDER") }

    val hasCard get() = volume() != null

    /** Newest first. */
    val backups: List<SavedBackup> get() = home?.let { findBackups(it, settings.writing) }.orEmpty()

    /** The folder picker can't be worked with this phone's keys; this pop-up can. */
    @Suppress("DEPRECATION")
    fun accessRequest(): Intent? = volume()?.createAccessIntent(null)

    fun allowed(tree: Uri) = resolver.takePersistableUriPermission(
        tree, Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
    )

    private fun tree(): Uri? {
        val id = "${volume()?.uuid}:"
        return resolver.persistedUriPermissions.find { it.isWritePermission && DocumentsContract.getTreeDocumentId(it.uri) == id }?.uri
    }

    val canWrite get() = tree() != null

    /** [files] are texts by path inside the new folder [name]. */
    fun write(name: String, files: Map<String, String>) {
        val tree = tree() ?: throw IOException("No access to the SD card")
        val top = DocumentsContract.getTreeDocumentId(tree)
        fun document(id: String) = DocumentsContract.buildDocumentUriUsingTree(tree, id)
        fun create(parent: Uri, type: String, name: String) =
            DocumentsContract.createDocument(resolver, parent, type, name) ?: throw IOException("Couldn't create $name")

        val folder = home!!
        val backups = if (folder.exists()) document("$top$FOLDER") else create(document(top), DIR, FOLDER)
        // One that was cut short, by the battery coming out for example.
        settings.writing?.let { if (File(folder, it).exists()) DocumentsContract.deleteDocument(resolver, document("$top$FOLDER/$it")) }
        settings.writing = name
        // Not renamed when done: a computer that's plugged in would keep showing the old name.
        val backup = create(backups, DIR, name)
        try {
            val inside = HashMap<String, Uri>()
            // Otherwise Android lists the playlist copies as playlists of their own.
            for ((path, text) in mapOf(".nomedia" to "") + files) {
                val parent = path.substringBeforeLast('/', "").let { if (it.isEmpty()) backup else inside.getOrPut(it) { create(backup, DIR, it) } }
                val file = create(parent, "application/octet-stream", path.substringAfterLast('/'))
                resolver.openOutputStream(file)!!.use { it.write(text.toByteArray()) }
                val saved = resolver.openInputStream(file)!!.use { String(it.readBytes()) }
                if (saved != text) throw IOException("$path read back as ${saved.length} characters, expected ${text.length}")
            }
        } catch (e: Exception) {
            DocumentsContract.deleteDocument(resolver, backup)
            throw e
        }
        settings.writing = null
        // Computers only see files Android has indexed, and it skips playlist files unless told they're text.
        val paths = File(folder, name).walk().filter { it.isFile }.map { it.path }.toList().toTypedArray()
        MediaScannerConnection.scanFile(context, paths, Array(paths.size) { "text/plain" }, null)
    }
}
