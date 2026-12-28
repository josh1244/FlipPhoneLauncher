package com.ham.flipbackup

import android.content.Context
import android.net.Uri
import android.provider.ContactsContract.Contacts
import java.io.IOException

private const val BATCH = 40

/** Every contact, as Android's own vCards. */
fun readContacts(context: Context): List<String> {
    val resolver = context.contentResolver
    val keys = ArrayList<String>()
    val rows = resolver.query(Contacts.CONTENT_URI, arrayOf(Contacts.LOOKUP_KEY), null, null, Contacts._ID)
        ?: throw IOException("Android returned no contact list")
    rows.use { while (it.moveToNext()) keys.add(it.getString(0)) }

    // In batches, since the keys travel in the address.
    val cards = keys.chunked(BATCH).flatMap { batch ->
        val uri = Uri.withAppendedPath(Contacts.CONTENT_MULTI_VCARD_URI, Uri.encode(batch.joinToString(":")))
        val file = resolver.openAssetFileDescriptor(uri, "r") ?: throw IOException("Android returned no vCards")
        splitVCards(file.use { fd -> fd.createInputStream().use { String(it.readBytes()) } })
    }
    if (cards.size != keys.size) throw IOException("Got ${cards.size} vCards, expected ${keys.size}")
    return cards
}
