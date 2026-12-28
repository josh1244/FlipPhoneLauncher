package com.ham.flipbackup

import java.security.MessageDigest
import java.time.Instant
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.ZoneId
import java.time.ZoneOffset
import java.time.format.DateTimeFormatter

/** Times are in ms. [zone] is only for repeating events, which must keep their hour when the clocks change. */
data class CalendarEvent(
    val start: Long, val end: Long, val allDay: Boolean = false, val zone: String? = null,
    val title: String = "", val place: String = "", val notes: String = "",
    val repeats: String = "", val extraDates: String = "", val skipped: List<Long> = emptyList(),
    val tentative: Boolean = false, val free: Boolean = false, val privacy: Int = 0, val reminders: List<Int> = emptyList(),
    /** For one changed day of a repeating event: when it would have been. */
    val replaces: Long? = null,
) {
    val isRepeating get() = repeats.isNotEmpty() || extraDates.isNotEmpty()
}

/** An event with its changed days. [uid] isn't compared, since the phone's own events have none. */
data class CalendarEntry(val main: CalendarEvent, val changed: List<CalendarEvent> = emptyList()) { var uid: String? = null }

private val DAY = DateTimeFormatter.ofPattern("yyyyMMdd")
private val TIME = DateTimeFormatter.ofPattern("yyyyMMdd'T'HHmmss")
private val PRIVACY = mapOf(1 to "CONFIDENTIAL", 2 to "PRIVATE", 3 to "PUBLIC")

private fun utc(ms: Long) = TIME.format(Instant.ofEpochMilli(ms).atOffset(ZoneOffset.UTC)) + "Z"

/** The end of a date property, such as ";TZID=America/New_York:20261228T150000". */
private fun dated(times: List<Long>, allDay: Boolean, zone: String?) = when {
    allDay -> ";VALUE=DATE:" + times.joinToString(",") { DAY.format(Instant.ofEpochMilli(it).atOffset(ZoneOffset.UTC)) }
    zone == null || zone == "UTC" -> ":" + times.joinToString(",", transform = ::utc)
    else -> ";TZID=$zone:" + times.joinToString(",") { TIME.format(Instant.ofEpochMilli(it).atZone(ZoneId.of(zone))) }
}

private fun time(value: String, zone: String?): Long = when {
    value.length == 8 -> LocalDate.parse(value, DAY).atStartOfDay(ZoneOffset.UTC)
    value.endsWith("Z") -> LocalDateTime.parse(value.dropLast(1), TIME).atZone(ZoneOffset.UTC)
    else -> LocalDateTime.parse(value, TIME).atZone(ZoneId.of(zone ?: "UTC"))
}.toInstant().toEpochMilli()

/** Android writes a date list as "zone;date,date". */
fun androidDates(text: String): List<Long> = text.split("\n").filter { it.isNotBlank() }.flatMap { line ->
    val zone = line.substringBefore(';', "").ifEmpty { null }
    line.substringAfter(';').split(",").map { time(it.trim(), zone) }
}

fun androidDates(times: List<Long>) = times.joinToString(",", transform = ::utc)

private fun escaped(text: String) = text.replace("\r\n", "\n").replace("\\", "\\\\").replace(";", "\\;").replace(",", "\\,").replace("\n", "\\n")
private fun plain(text: String) = Regex("""\\(.)""").replace(text) { if (it.groupValues[1].lowercase() == "n") "\n" else it.groupValues[1] }

/** Lines may be 75 bytes at most, and a letter can't be split between two. */
private fun folded(line: String) = buildString {
    var used = 0
    line.codePoints().forEach { code ->
        val letter = String(Character.toChars(code))
        val size = letter.toByteArray().size
        if (used + size > 74) { append("\r\n "); used = 1 }
        append(letter)
        used += size
    }
    append("\r\n")
}

private fun lines(event: CalendarEvent, main: CalendarEvent) = buildList {
    add("DTSTART" + dated(listOf(event.start), event.allDay, event.zone))
    add("DTEND" + dated(listOf(event.end), event.allDay, event.zone))
    event.replaces?.let { add("RECURRENCE-ID" + dated(listOf(it), main.allDay, main.zone)) }
    if (event.title.isNotEmpty()) add("SUMMARY:" + escaped(event.title))
    if (event.place.isNotEmpty()) add("LOCATION:" + escaped(event.place))
    if (event.notes.isNotEmpty()) add("DESCRIPTION:" + escaped(event.notes))
    event.repeats.lines().filter { it.isNotEmpty() }.forEach { add("RRULE:$it") }
    if (event.extraDates.isNotEmpty()) add("RDATE" + dated(androidDates(event.extraDates), event.allDay, event.zone))
    if (event.skipped.isNotEmpty()) add("EXDATE" + dated(event.skipped, event.allDay, event.zone))
    if (event.tentative) add("STATUS:TENTATIVE")
    if (event.free) add("TRANSP:TRANSPARENT")
    PRIVACY[event.privacy]?.let { add("CLASS:$it") }
    for (minutes in event.reminders) addAll(listOf("BEGIN:VALARM", "ACTION:DISPLAY", "DESCRIPTION:Reminder", "TRIGGER:-PT${minutes}M", "END:VALARM"))
}

/** A standard iCalendar file. The same events always give the same text, so an unchanged calendar isn't saved twice. */
fun writeCalendar(entries: List<CalendarEntry>) = buildString {
    fun line(text: String) = append(folded(text))
    line("BEGIN:VCALENDAR"); line("VERSION:2.0"); line("PRODID:-//Flip Backup//EN")
    for (entry in entries) {
        val events = (listOf(entry.main) + entry.changed).map { lines(it, entry.main) }
        val uid = entry.uid ?: MessageDigest.getInstance("SHA-1").digest(events.toString().toByteArray()).joinToString("") { "%02x".format(it) } + "@flipbackup"
        for (event in events) {
            line("BEGIN:VEVENT"); line("UID:" + escaped(uid)); line("DTSTAMP:" + utc(entry.main.start))
            event.forEach(::line)
            line("END:VEVENT")
        }
    }
    line("END:VCALENDAR")
}

private class Property(val name: String, val zone: String?, val value: String)

private fun property(line: String): Property {
    val (name, value) = line.split(":", limit = 2).also { require(it.size == 2) { "Expected NAME:value, got \"$line\"" } }
    val parts = name.split(";")
    return Property(parts[0], parts.find { it.startsWith("TZID=") }?.removePrefix("TZID="), value)
}

fun readCalendarFile(text: String): List<CalendarEntry> {
    val all = text.replace("\r\n", "\n").replace("\n ", "").trim().lines()
    require(all.first() == "BEGIN:VCALENDAR" && all.last() == "END:VCALENDAR") { "Expected a whole VCALENDAR, got ${all.size} lines ending in \"${all.last().take(20)}\"" }
    val events = LinkedHashMap<String, ArrayList<CalendarEvent>>()
    var current: ArrayList<Property>? = null
    var inAlarm = false
    for (line in all) when {
        line == "BEGIN:VEVENT" -> current = ArrayList()
        line == "END:VEVENT" -> { current!!.let { events.getOrPut(it.first { p -> p.name == "UID" }.value) { ArrayList() }.add(event(it)) }; current = null }
        line == "BEGIN:VALARM" -> inAlarm = true
        line == "END:VALARM" -> inAlarm = false
        current != null && (!inAlarm || line.startsWith("TRIGGER:")) -> current.add(property(line))
    }
    return events.map { (uid, list) ->
        val main = list.first { it.replaces == null }
        CalendarEntry(main, list.filter { it.replaces != null }).also { it.uid = plain(uid) }
    }
}

private fun event(properties: List<Property>): CalendarEvent {
    fun all(name: String) = properties.filter { it.name == name }
    fun text(name: String) = all(name).firstOrNull()?.value?.let(::plain).orEmpty()
    fun times(name: String) = all(name).flatMap { p -> p.value.split(",").map { time(it, p.zone) } }
    val start = all("DTSTART").first()
    val allDay = start.value.length == 8
    val repeats = all("RRULE").joinToString("\n") { it.value }
    val extra = androidDates(times("RDATE"))
    val replaces = times("RECURRENCE-ID").firstOrNull()
    return CalendarEvent(
        times("DTSTART").first(), times("DTEND").first(), allDay,
        zone = (start.zone ?: "UTC").takeIf { !allDay && (repeats.isNotEmpty() || extra.isNotEmpty() || replaces != null) },
        title = text("SUMMARY"), place = text("LOCATION"), notes = text("DESCRIPTION"), repeats = repeats, extraDates = extra, skipped = times("EXDATE"),
        tentative = text("STATUS") == "TENTATIVE", free = text("TRANSP") == "TRANSPARENT",
        privacy = PRIVACY.entries.find { it.value == text("CLASS") }?.key ?: 0,
        reminders = all("TRIGGER").map { it.value.removePrefix("-PT").removeSuffix("M").toInt() }, replaces = replaces,
    )
}
