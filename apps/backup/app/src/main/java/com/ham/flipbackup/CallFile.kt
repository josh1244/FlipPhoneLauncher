package com.ham.flipbackup

import org.w3c.dom.Element
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import javax.xml.parsers.DocumentBuilderFactory

/** [type] and [presentation] are Android's own numbers. [name] isn't compared, since it follows the contact list. */
data class PhoneCall(val number: String, val date: Long, val seconds: Long, val type: Int, val presentation: Int, val digits: String) {
    var name = ""
}

/** This phone's own numbers for calls over 4G (incoming, outgoing, missed), and the ones other apps know. */
private val USUAL_TYPES = mapOf(1000 to 1, 1001 to 2, 1002 to 3)

private val NOT_IN_XML = Regex("""[^\t\n\r\x{20}-\x{D7FF}\x{E000}-\x{FFFD}\x{10000}-\x{10FFFF}]""")

private fun escaped(text: String) = text.replace(NOT_IN_XML, "")
    .replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("\n", "&#10;").replace("\r", "&#13;").replace("\t", "&#9;")

/** The format the SMS Backup & Restore app uses. */
fun writeCalls(calls: List<PhoneCall>) = buildString {
    val readable = SimpleDateFormat("MMM d, yyyy h:mm:ss a", Locale.US)
    append("<?xml version='1.0' encoding='UTF-8' standalone='yes' ?>\n<calls count=\"${calls.size}\">\n")
    for (call in calls) {
        val values = listOf(
            "number" to call.number, "duration" to call.seconds, "date" to call.date, "type" to (USUAL_TYPES[call.type] ?: call.type), "phone_type" to call.type, "presentation" to call.presentation,
            "post_dial_digits" to call.digits, "readable_date" to readable.format(Date(call.date)), "contact_name" to call.name.ifEmpty { "(Unknown)" },
        )
        append(values.joinToString(" ", "  <call ", " />\n") { (name, value) -> "$name=\"${escaped(value.toString())}\"" })
    }
    append("</calls>\n")
}

fun readCallFile(text: String): List<PhoneCall> {
    val found = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(text.byteInputStream()).getElementsByTagName("call")
    return (0 until found.length).map { found.item(it) as Element }.map { call ->
        fun text(name: String) = call.getAttribute(name).takeIf { it != "null" }.orEmpty()
        PhoneCall(text("number"), text("date").toLong(), text("duration").toLong(), text("phone_type").ifEmpty { text("type") }.toInt(), text("presentation").toIntOrNull() ?: 1, text("post_dial_digits"))
            .apply { name = text("contact_name").takeIf { it != "(Unknown)" }.orEmpty() }
    }
}
