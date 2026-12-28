package com.ham.flipbackup

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.Instant

class CalendarFileTest {
    private fun at(text: String) = Instant.parse(text).toEpochMilli()

    private val dentist = CalendarEntry(CalendarEvent(
        at("2026-12-29T15:00:00Z"), at("2026-12-29T16:00:00Z"), title = "Dentist; bring card, ID", place = "Main St", notes = "Line 1\nC:\\new",
        reminders = listOf(10, 60), privacy = 2, tentative = true, free = true,
    ))
    private val birthday = CalendarEntry(CalendarEvent(at("2026-01-05T00:00:00Z"), at("2026-01-06T00:00:00Z"), true, title = "誕生日".repeat(20), repeats = "FREQ=YEARLY"))
    private val choir = CalendarEntry(
        CalendarEvent(
            at("2026-10-07T23:00:00Z"), at("2026-10-08T00:30:00Z"), zone = "America/New_York", title = "Choir", repeats = "FREQ=WEEKLY;BYDAY=WE",
            skipped = listOf(at("2026-10-14T23:00:00Z"), at("2026-11-05T00:00:00Z")),
        ),
        listOf(CalendarEvent(at("2026-10-22T23:00:00Z"), at("2026-10-23T00:00:00Z"), zone = "America/New_York", title = "Choir moved", replaces = at("2026-10-21T23:00:00Z"))),
    )
    private val all = listOf(dentist, birthday, choir)

    @Test fun eventsReadBack() = assertEquals(all, readCalendarFile(writeCalendar(all)))

    @Test fun theSameEventsAlwaysGiveTheSameFile() {
        val text = writeCalendar(all)
        assertEquals(text, writeCalendar(all))
        assertEquals("restoring keeps each ID", text, writeCalendar(readCalendarFile(text)))
    }

    @Test fun otherCalendarsCanReadIt() {
        val lines = writeCalendar(all).split("\r\n")
        assertTrue(lines.all { it.toByteArray().size <= 75 && !it.contains("\n") })
        assertTrue("DTSTART:20261229T150000Z" in lines)
        assertTrue("DTSTART;VALUE=DATE:20260105" in lines)
        assertTrue("clock change kept", "EXDATE;TZID=America/New_York:20261014T190000,20261104T190000" in lines)
        assertTrue("RECURRENCE-ID;TZID=America/New_York:20261021T190000" in lines)
        assertEquals("a changed day shares its event's ID", 3, lines.filter { it.startsWith("UID:") }.toSet().size)
    }

    @Test fun aFileCutShortIsRefused() {
        assertThrows(IllegalArgumentException::class.java) { readCalendarFile(writeCalendar(all).dropLast(40)) }
    }

    @Test fun androidsOwnDatesAndLengthsAreUnderstood() {
        assertEquals(listOf(at("2026-10-14T23:00:00Z"), at("2026-10-15T00:00:00Z")), androidDates("America/New_York;20261014T190000\n20261015"))
        assertEquals("20261014T230000Z", androidDates(listOf(at("2026-10-14T23:00:00Z"))))
        assertEquals(3_600_000, durationMs("P3600S")); assertEquals(3_600_000, durationMs("PT1H")); assertEquals(86_400_000, durationMs("P1D")); assertEquals(0, durationMs(""))
    }
}
