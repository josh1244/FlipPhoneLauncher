package com.ham.flipbackup

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.database.Cursor
import android.provider.CalendarContract.Calendars
import android.provider.CalendarContract.Events
import android.provider.CalendarContract.Reminders
import java.io.IOException
import java.time.ZoneId

private const val DAY_MS = 86_400_000L
private const val USUAL_REMINDER = 10

object CalendarItem : ListItem<CalendarEntry>(CALENDAR, "Calendar", "event", "events") {
    override val permissions = listOf(Manifest.permission.READ_CALENDAR, Manifest.permission.WRITE_CALENDAR)
    override val startsOff = true

    private class Found(val id: Long, val syncId: String?, val uid: String?, val parent: Long?, val parentSyncId: String?, val canceled: Boolean, val event: CalendarEvent)

    /** Calendars that can't be edited, such as holidays, are left out. */
    override fun read(context: Context): List<CalendarEntry> {
        val reminders = reminders(context)
        val rows = context.contentResolver.query(
            Events.CONTENT_URI, null,
            "${Events.DELETED} = 0 AND ${Events.CALENDAR_ACCESS_LEVEL} >= ${Calendars.CAL_ACCESS_CONTRIBUTOR}", null, "${Events.DTSTART}, ${Events._ID}"
        ) ?: throw IOException("Android returned no calendar")
        val found = rows.use { generateSequence { if (it.moveToNext()) it else null }.map { row -> found(row, reminders) }.toList() }

        val (days, whole) = found.partition { it.parent != null || it.parentSyncId != null }
        return whole.filter { !it.canceled }.map { main ->
            val mine = days.filter { it.parent == main.id || (it.parentSyncId != null && it.parentSyncId == main.syncId) }
            val (gone, changed) = mine.partition { it.canceled }
            val skipped = (main.event.skipped + gone.mapNotNull { it.event.replaces } - changed.mapNotNull { it.event.replaces }.toSet()).distinct().sorted()
            CalendarEntry(main.event.copy(skipped = skipped), changed.map { it.event }.sortedBy { it.replaces }).also { it.uid = main.uid }
        }
    }

    private fun reminders(context: Context): Map<Long, List<Int>> {
        val rows = context.contentResolver.query(Reminders.CONTENT_URI, arrayOf(Reminders.EVENT_ID, Reminders.MINUTES), null, null, null)
            ?: throw IOException("Android returned no reminders")
        return rows.use { generateSequence { if (it.moveToNext()) it else null }.map { row -> row.getLong(0) to row.getInt(1) }.toList() }
            .groupBy({ it.first }, { if (it.second < 0) USUAL_REMINDER else it.second }).mapValues { it.value.distinct().sorted() }
    }

    private fun found(row: Cursor, reminders: Map<Long, List<Int>>): Found {
        fun at(name: String) = row.getColumnIndexOrThrow(name)
        fun text(name: String) = row.getString(at(name)).orEmpty()
        fun number(name: String) = if (row.isNull(at(name))) null else row.getLong(at(name))
        fun seconds(ms: Long) = ms / 1000 * 1000
        val id = row.getLong(at(Events._ID))
        val start = seconds(row.getLong(at(Events.DTSTART)))
        val replaces = number(Events.ORIGINAL_INSTANCE_TIME)?.let(::seconds)
        val allDay = number(Events.ALL_DAY) == 1L
        val repeats = text(Events.RRULE)
        val extra = androidDates(androidDates(text(Events.RDATE)))
        val zone = try { ZoneId.of(text(Events.EVENT_TIMEZONE)).id } catch (e: Exception) { "UTC" }
        val event = CalendarEvent(
            start, number(Events.DTEND)?.let(::seconds) ?: (start + durationMs(text(Events.DURATION))), allDay,
            zone.takeIf { !allDay && (repeats.isNotEmpty() || extra.isNotEmpty() || replaces != null) },
            text(Events.TITLE), text(Events.EVENT_LOCATION), text(Events.DESCRIPTION).replace("\r\n", "\n"), repeats, extra, androidDates(text(Events.EXDATE)),
            number(Events.STATUS) == Events.STATUS_TENTATIVE.toLong() && row.getString(at(Events.STATUS)) != null,
            number(Events.AVAILABILITY) == Events.AVAILABILITY_FREE.toLong(), number(Events.ACCESS_LEVEL)?.toInt() ?: 0, reminders[id].orEmpty(), replaces,
        )
        return Found(
            id, row.getString(at(Events._SYNC_ID)), row.getString(at(Events.UID_2445)), number(Events.ORIGINAL_ID), row.getString(at(Events.ORIGINAL_SYNC_ID)),
            number(Events.STATUS) == Events.STATUS_CANCELED.toLong(), event,
        )
    }

    override fun parse(saved: String) = readCalendarFile(saved)
    override fun join(all: List<CalendarEntry>) = writeCalendar(all)

    override fun restore(context: Context, saved: String): String {
        val calendar = phoneCalendar(context)
        val entries = missing(context, saved)
        for (entry in entries) add(context, calendar, entry)
        val left = missing(context, saved).size
        if (left > 0) throw IOException("$left of ${entries.size} events don't match what was saved")
        return "added ${entries.size}"
    }

    /** The phone's own calendar if there is one, so nothing is sent to an account. */
    private fun phoneCalendar(context: Context): Long {
        val rows = context.contentResolver.query(
            Calendars.CONTENT_URI, arrayOf(Calendars._ID, Calendars.ACCOUNT_TYPE), "${Calendars.CALENDAR_ACCESS_LEVEL} >= ${Calendars.CAL_ACCESS_CONTRIBUTOR}", null, Calendars._ID
        ) ?: throw IOException("Android returned no calendars")
        val all = rows.use { generateSequence { if (it.moveToNext()) it else null }.map { row -> row.getLong(0) to row.getString(1) }.toList() }
        return (all.find { it.second == "LOCAL" } ?: all.firstOrNull())?.first ?: throw IOException("This phone has no calendar to add to")
    }

    private fun add(context: Context, calendar: Long, entry: CalendarEntry) {
        val resolver = context.contentResolver
        // Android would show a changed day at its old time too, unless that is skipped.
        val skipped = (entry.main.skipped + entry.changed.mapNotNull { it.replaces }).sorted()
        val values = values(entry.main.copy(skipped = skipped)).apply { put(Events.CALENDAR_ID, calendar); entry.uid?.let { put(Events.UID_2445, it) } }
        val id = ContentUris.parseId(resolver.insert(Events.CONTENT_URI, values) ?: throw IOException("Android didn't add an event"))
        try {
            remind(context, id, entry.main.reminders)
            for (day in entry.changed) {
                val uri = ContentUris.withAppendedId(Events.CONTENT_EXCEPTION_URI, id)
                val changed = resolver.insert(uri, values(day).apply { put(Events.ORIGINAL_INSTANCE_TIME, day.replaces) }) ?: throw IOException("Android didn't add a changed day")
                remind(context, ContentUris.parseId(changed), day.reminders)
            }
        } catch (e: Exception) {
            resolver.delete(ContentUris.withAppendedId(Events.CONTENT_URI, id), null, null)
            throw e
        }
    }

    private fun values(event: CalendarEvent) = ContentValues().apply {
        put(Events.DTSTART, event.start)
        // Android wants a length instead of an end for anything that repeats.
        if (event.isRepeating || event.replaces != null) put(Events.DURATION, androidDuration(event.end - event.start, event.allDay)) else put(Events.DTEND, event.end)
        put(Events.ALL_DAY, if (event.allDay) 1 else 0)
        put(Events.EVENT_TIMEZONE, if (event.allDay) "UTC" else event.zone ?: ZoneId.systemDefault().id)
        put(Events.TITLE, event.title); put(Events.EVENT_LOCATION, event.place); put(Events.DESCRIPTION, event.notes)
        if (event.repeats.isNotEmpty()) put(Events.RRULE, event.repeats)
        if (event.extraDates.isNotEmpty()) put(Events.RDATE, event.extraDates)
        if (event.skipped.isNotEmpty()) put(Events.EXDATE, androidDates(event.skipped))
        put(Events.STATUS, if (event.tentative) Events.STATUS_TENTATIVE else Events.STATUS_CONFIRMED)
        put(Events.AVAILABILITY, if (event.free) Events.AVAILABILITY_FREE else Events.AVAILABILITY_BUSY)
        put(Events.ACCESS_LEVEL, event.privacy)
    }

    /** Clears first, because Android copies the main event's reminders onto a changed day. */
    private fun remind(context: Context, event: Long, minutes: List<Int>) {
        context.contentResolver.delete(Reminders.CONTENT_URI, "${Reminders.EVENT_ID} = $event", null)
        for (each in minutes) context.contentResolver.insert(Reminders.CONTENT_URI, ContentValues().apply {
            put(Reminders.EVENT_ID, event); put(Reminders.MINUTES, each); put(Reminders.METHOD, Reminders.METHOD_ALERT)
        }) ?: throw IOException("Android didn't add a reminder")
    }
}

private fun androidDuration(ms: Long, allDay: Boolean) = if (allDay) "P${ms / DAY_MS}D" else "P${ms / 1000}S"

/** Android writes "P3600S", though the standard is "PT3600S". */
fun durationMs(text: String): Long {
    val units = mapOf('W' to 7 * DAY_MS, 'D' to DAY_MS, 'H' to 3_600_000L, 'M' to 60_000L, 'S' to 1000L)
    return Regex("""(\d+)([WDHMS])""").findAll(text).sumOf { it.groupValues[1].toLong() * units.getValue(it.groupValues[2][0]) }
}
