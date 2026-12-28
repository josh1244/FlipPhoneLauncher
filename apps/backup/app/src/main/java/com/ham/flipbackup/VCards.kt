package com.ham.flipbackup

/** The separate contacts in a vCard file. Anything cut short at the end is left out. */
fun splitVCards(text: String): List<String> =
    Regex("""^BEGIN:VCARD\r?$.*?^END:VCARD\r?$""", setOf(RegexOption.MULTILINE, RegexOption.DOT_MATCHES_ALL))
        .findAll(text).map { it.value.replace("\r\n", "\n").trim() }.toList()

fun joinVCards(cards: List<String>): String = cards.joinToString("") { it.replace("\n", "\r\n") + "\r\n" }
