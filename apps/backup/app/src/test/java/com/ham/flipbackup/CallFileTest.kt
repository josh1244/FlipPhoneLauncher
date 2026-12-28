package com.ham.flipbackup

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test

class CallFileTest {
    private val ann = PhoneCall("+15550100", 1_798_480_000_123, 65, 1, 1, "").apply { name = "Ann \"A\" <O'Neil> & Co\u0001" }
    private val hidden = PhoneCall("", 1_798_480_100_000, 0, 3, 2, ",,12#")

    @Test fun callsReadBack() {
        val text = writeCalls(listOf(ann, hidden))
        assertTrue(text, text.contains("<calls count=\"2\">"))
        val read = readCallFile(text)
        assertEquals(listOf(ann, hidden), read)
        assertEquals("Ann \"A\" <O'Neil> & Co", read[0].name)
        assertEquals("", read[1].name)
    }

    @Test fun callsOver4GHaveATypeOtherAppsKnow() {
        val call = ann.copy(type = 1001)
        val text = writeCalls(listOf(call))
        assertTrue(text, text.contains(" type=\"2\""))
        assertEquals(listOf(call), readCallFile(text))
        assertEquals("files from other apps", listOf(ann.copy(type = 2)), readCallFile(text.replace(Regex(" phone_type=\"\\d+\""), "")))
    }

    @Test fun aRenamedContactIsStillTheSameCall() {
        assertEquals(emptyList<PhoneCall>(), missingFrom(listOf(ann), listOf(ann.copy().apply { name = "Annie" })))
    }

    @Test fun aDamagedFileIsRefused() {
        assertThrows(Exception::class.java) { readCallFile(writeCalls(listOf(ann)).dropLast(12)) }
    }
}
