package com.ham.flipbackup

import org.junit.Assert.assertEquals
import org.junit.Test

class VCardsTest {
    private fun card(name: String) = "BEGIN:VCARD\nVERSION:2.1\nFN:$name\nEND:VCARD"
    private val ann = card("Ann")
    private val bob = card("Bob")

    @Test fun splittingAndJoiningKeepsEveryContact() {
        val text = joinVCards(listOf(ann, bob))
        assertEquals("BEGIN:VCARD\r\nVERSION:2.1\r\nFN:Ann\r\nEND:VCARD\r\n", text.substringBefore("BEGIN:VCARD\r\nVERSION:2.1\r\nFN:Bob"))
        assertEquals(listOf(ann, bob), splitVCards(text))
        assertEquals("", joinVCards(emptyList()))
    }

    @Test fun aNoteThatMentionsAVCardDoesNotSplitTheContact() {
        val odd = "BEGIN:VCARD\nFN:Cy\nNOTE:about END:VCARD lines\nEND:VCARD"
        assertEquals(listOf(odd, ann), splitVCards("$odd\n$ann\n"))
    }

    @Test fun aContactCutShortIsLeftOut() {
        assertEquals(listOf(ann), splitVCards("$ann\nBEGIN:VCARD\nFN:Bo"))
        assertEquals(emptyList<String>(), splitVCards(""))
    }

    @Test fun onlyContactsThePhoneLacksAreRestored() {
        assertEquals(listOf(bob), missingVCards(listOf(ann, bob), listOf(ann)))
        assertEquals(emptyList<String>(), missingVCards(listOf(ann, bob), listOf(bob, ann, card("New"))))
        assertEquals("two identical contacts, one left", listOf(ann), missingVCards(listOf(ann, ann), listOf(ann)))
    }
}
