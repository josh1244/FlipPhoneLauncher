package com.ham.flipbackup

import android.Manifest
import android.content.ContentValues
import android.content.Context
import android.provider.CallLog.Calls
import java.io.IOException

object CallsItem : ListItem<PhoneCall>(CALLS, "Call history", "call", "calls") {
    override val permissions = listOf(Manifest.permission.READ_CALL_LOG, Manifest.permission.WRITE_CALL_LOG)
    override val startsOff = true

    /** Voicemails are left out: their recordings aren't here, and Android guards them separately. */
    override fun read(context: Context): List<PhoneCall> {
        val columns = arrayOf(Calls.NUMBER, Calls.DATE, Calls.DURATION, Calls.TYPE, Calls.NUMBER_PRESENTATION, Calls.POST_DIAL_DIGITS, Calls.CACHED_NAME)
        val rows = context.contentResolver.query(Calls.CONTENT_URI, columns, "${Calls.TYPE} != ${Calls.VOICEMAIL_TYPE}", null, "${Calls.DATE}, ${Calls._ID}")
            ?: throw IOException("Android returned no call history")
        return rows.use {
            generateSequence { if (it.moveToNext()) it else null }.map { row ->
                PhoneCall(row.getString(0).orEmpty(), row.getLong(1), row.getLong(2), row.getInt(3), row.getInt(4), row.getString(5).orEmpty())
                    .apply { name = row.getString(6).orEmpty() }
            }.toList()
        }
    }

    override fun parse(saved: String) = readCallFile(saved)
    override fun join(all: List<PhoneCall>) = writeCalls(all)

    override fun restore(context: Context, saved: String): String {
        val calls = missing(context, saved).filter { it.type != Calls.VOICEMAIL_TYPE }
        val rows = calls.map { call ->
            ContentValues().apply {
                put(Calls.NUMBER, call.number); put(Calls.DATE, call.date); put(Calls.DURATION, call.seconds); put(Calls.TYPE, call.type)
                put(Calls.NUMBER_PRESENTATION, call.presentation); put(Calls.POST_DIAL_DIGITS, call.digits)
                if (call.name.isNotEmpty()) put(Calls.CACHED_NAME, call.name)
                // Otherwise old missed calls would show up as new ones.
                put(Calls.NEW, 0); put(Calls.IS_READ, 1)
            }
        }
        context.contentResolver.bulkInsert(Calls.CONTENT_URI, rows.toTypedArray())
        val left = missing(context, saved).size
        if (left > 0) throw IOException("$left of ${calls.size} calls weren't added")
        return "added ${calls.size}"
    }
}
