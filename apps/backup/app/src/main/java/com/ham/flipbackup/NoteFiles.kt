package com.ham.flipbackup

import java.io.File
import java.nio.ByteBuffer
import java.nio.charset.CharacterCodingException

/** [name] is the file's name. It isn't compared, because restoring may have to change it. */
data class Note(val text: String) { var name = "" }

private const val END = "\u0000"

fun notesIn(files: Array<out File>): List<Note> {
    val taken = HashSet<String>()
    return files.filter { it.isFile && it.extension.lowercase() == "txt" }.sortedBy { it.name }.map { file ->
        val name = freeName(file.name.replace(Regex("""[\\/:*?"<>|\p{Cntrl}]"""), "_"), taken)
        taken += name
        Note(textOf(file.readBytes()).replace(END, "")).apply { this.name = name }
    }
}

/** Notes from other phones may not be UTF-8. */
private fun textOf(bytes: ByteArray) =
    try { Charsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(bytes)).toString() } catch (e: CharacterCodingException) { String(bytes, Charsets.ISO_8859_1) }

/** [name], with a number added if it's [taken], so no note is ever overwritten. */
fun freeName(name: String, taken: Set<String>): String {
    val used = taken.map { it.lowercase() }
    val base = name.substringBeforeLast('.')
    return generateSequence(1) { it + 1 }.map { if (it == 1) name else "$base ($it).txt" }.first { it.lowercase() !in used }
}

/** Several notes as one text, to compare and pass around like the other items. */
fun joinNotes(notes: List<Note>) = notes.joinToString("") { it.name + END + it.text + END }
fun splitNotes(text: String) = text.split(END).dropLast(1).chunked(2).map { (name, note) -> Note(note).apply { this.name = name } }
