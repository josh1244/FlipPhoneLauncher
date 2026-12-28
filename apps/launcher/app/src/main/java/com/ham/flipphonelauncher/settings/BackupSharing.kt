package com.ham.flipphonelauncher.settings

import android.content.ContentProvider
import android.content.ContentValues
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Bundle
import android.os.ParcelFileDescriptor
import android.util.Log
import org.json.JSONObject
import java.io.File
import java.security.MessageDigest

private const val FLIP_BACKUP = "com.ham.flipbackup"

/** SHA-256 of the key Flip Backup is signed with, so an app that only borrows its name is refused. */
private const val FLIP_BACKUP_KEY = "714706c3492fc73529cb5e88b06b4113fe2b81d088a0de3781812d98284af302"

/** Lets Flip Backup, and no other app, save and restore this app's data. The same file is in each app that shares. */
abstract class BackupSharing : ContentProvider() {
    /** Files by path in the backup. This app's own data goes under [DATA]; the rest are for other apps to read. */
    protected abstract fun export(): Map<String, String>

    /** What the saved data holds. Throws if it can't be restored. */
    protected abstract fun describe(data: String): String
    protected abstract fun restore(data: String)

    override fun call(method: String, arg: String?, extras: Bundle?): Bundle {
        requireFlipBackup()
        val answer = Bundle()
        try {
            when (method) {
                "export" -> answer.putParcelable("file", send(JSONObject(export()).toString()))
                "describe" -> answer.putString("text", describe(receive(extras)))
                "restore" -> restore(receive(extras))
                else -> throw IllegalArgumentException("Method is \"$method\", expected export, describe or restore")
            }
        } catch (e: Exception) {
            Log.e("BackupSharing", "Couldn't $method", e)
            answer.putString("error", e.message ?: e.javaClass.simpleName)
        }
        return answer
    }

    private fun requireFlipBackup() {
        val caller = callingPackage
        @Suppress("DEPRECATION", "PackageManagerGetSignatures")
        val keys = if (caller != FLIP_BACKUP) emptyList() else
            context!!.packageManager.getPackageInfo(caller, PackageManager.GET_SIGNATURES).signatures.orEmpty().map { key ->
                MessageDigest.getInstance("SHA-256").digest(key.toByteArray()).joinToString("") { "%02x".format(it) }
            }
        if (keys != listOf(FLIP_BACKUP_KEY)) throw SecurityException("Asked by $caller, expected $FLIP_BACKUP with its own key")
    }

    /** By file, since Android caps what a call can carry. It's unlinked at once and gone when the reader closes it. */
    private fun send(text: String): ParcelFileDescriptor {
        val file = File.createTempFile("backup", null, context!!.cacheDir)
        try {
            file.writeText(text)
            return ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY)
        } finally {
            file.delete()
        }
    }

    @Suppress("DEPRECATION")
    private fun receive(extras: Bundle?): String {
        val file = requireNotNull(extras?.getParcelable<ParcelFileDescriptor>("file")) { "Got no file, expected the saved data" }
        return ParcelFileDescriptor.AutoCloseInputStream(file).use { String(it.readBytes()) }
    }

    override fun onCreate() = true
    override fun getType(uri: Uri): String? = null
    override fun query(uri: Uri, columns: Array<String>?, where: String?, args: Array<String>?, sort: String?) = null
    override fun insert(uri: Uri, values: ContentValues?): Uri? = null
    override fun delete(uri: Uri, where: String?, args: Array<String>?) = 0
    override fun update(uri: Uri, values: ContentValues?, where: String?, args: Array<String>?) = 0

    companion object {
        const val DATA = "data"
    }
}
