package com.ham.flipbackup

/** The separate contacts in a vCard file. Anything cut short at the end is left out. */
fun splitVCards(text: String): List<String> =
    Regex("""^BEGIN:VCARD\r?$.*?^END:VCARD\r?$""", setOf(RegexOption.MULTILINE, RegexOption.DOT_MATCHES_ALL))
        .findAll(text).map { it.value.replace("\r\n", "\n").trim() }.toList()

/** Contacts in [backup] with no exact copy in [current], so restoring doesn't duplicate the rest. */
fun missingVCards(backup: List<String>, current: List<String>): List<String> {
    val left = current.groupingBy { it }.eachCount().toMutableMap()
    return backup.filter { card ->
        val copies = left[card] ?: 0
        if (copies > 0) left[card] = copies - 1
        copies == 0
    }
}

fun joinVCards(cards: List<String>): String = cards.joinToString("") { it.replace("\n", "\r\n") + "\r\n" }
