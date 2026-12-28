package com.ham.flipphonelauncher.settings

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

private const val PARENT = "Backups"
private const val FOLDER = "Launcher"
private const val DATA_FILE = "backup.json"

/** Dated backups in Backups/Launcher on the SD card, beside Flip Music's. None is ever overwritten. */
class BackupCard(private val context: Context) {
    private val resolver = context.contentResolver

    private fun volume(): StorageVolume? = context.getSystemService(StorageManager::class.java).storageVolumes
        .find { !it.isPrimary && it.uuid != null && it.state == Environment.MEDIA_MOUNTED }

    private val home get() = volume()?.let { File("/storage/${it.uuid}/$PARENT/$FOLDER") }

    /** Newest first. */
    val backups: List<File>
        get() = home?.listFiles().orEmpty().map { File(it, DATA_FILE) }.filter { it.exists() }
            .sortedByDescending { it.parentFile!!.name }

    val hasCard get() = volume() != null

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

    fun write(name: String, data: String) {
        val tree = tree() ?: throw IOException("No access to the SD card")
        val top = DocumentsContract.getTreeDocumentId(tree)
        fun document(id: String) = DocumentsContract.buildDocumentUriUsingTree(tree, id)
        fun create(parent: Uri, type: String, name: String) =
            DocumentsContract.createDocument(resolver, parent, type, name) ?: throw IOException("Couldn't create $name")
        fun folder(parent: Uri, name: String) = create(parent, DocumentsContract.Document.MIME_TYPE_DIR, name)

        val parent = if (home!!.parentFile!!.exists()) document("$top$PARENT") else folder(document(top), PARENT)
        val launcher = if (home!!.exists()) document("$top$PARENT/$FOLDER") else folder(parent, FOLDER)
        val backup = folder(launcher, name)
        try {
            val file = create(backup, "application/octet-stream", DATA_FILE)
            resolver.openOutputStream(file)!!.use { it.write(data.toByteArray()) }
            val saved = resolver.openInputStream(file)!!.use { String(it.readBytes()) }
            if (saved != data) throw IOException("$name read back as ${saved.length} characters, expected ${data.length}")
        } catch (e: Exception) {
            DocumentsContract.deleteDocument(resolver, backup)
            throw e
        }
        // Computers only see files Android has indexed.
        MediaScannerConnection.scanFile(context, backups.map { it.path }.toTypedArray(), null, null)
    }
}
