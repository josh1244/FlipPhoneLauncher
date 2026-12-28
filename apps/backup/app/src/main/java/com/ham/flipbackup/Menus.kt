package com.ham.flipbackup

import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** What each list holds. [ui] draws them. */
class Menus(private val ui: MainActivity) {
    private val settings = Settings(ui)
    private val items = backupItems(ui)

    fun main() = Screen("Flip Backup", ::lastBackup) {
        listOf(
            Row("Back up now") { ui.backUp() },
            Row("Restore", opens = true) { if (ui.card.backups.isEmpty()) ui.say("No backups yet") else ui.open(backups()) },
            Row("Settings", opens = true) { ui.open(settingsList()) },
        )
    }

    private fun lastBackup(): List<Line> {
        val last = ui.card.backups.firstOrNull() ?: return listOf(Line("No backups yet", true), Line("They’re saved to the SD card."))
        return listOf(Line("Last backup: ${date(last.time)}", true), Line(names(last)))
    }

    private fun names(backup: SavedBackup) = items.filter { it.id in backup.files }.joinToString(", ") { it.label }

    private fun date(ms: Long) = SimpleDateFormat("MMM d, h:mm a", Locale.getDefault()).format(Date(ms))

    private fun settingsList() = Screen("Settings") {
        listOf(
            Row("What to back up", "${items.count(settings::isOn)}", opens = true) { ui.open(choices()) },
            Row("Automatic", settings.schedule.label, verb = "Change") {
                settings.schedule = settings.schedule.next()
                BackupJob.start(ui)
                ui.draw()
            },
            Row("SD card access", if (ui.card.canWrite) "Allowed" else "Not allowed") { if (ui.card.canWrite) ui.say("Already allowed") else ui.askForCard() },
        )
    }

    private fun choices() = Screen("What to back up") {
        items.map { item ->
            val on = settings.isOn(item)
            Row(item.label, item.problem(ui).orEmpty(), checked = on, verb = if (on) "Turn off" else "Turn on") { if (on) { settings.setOn(item, false); ui.draw() } else ui.turnOn(item) }
        }
    }

    private fun backups() = Screen("Restore") {
        ui.card.backups.map { backup ->
            val count = backup.files.size
            Row(date(backup.time), if (count == 1) items.first { it.id in backup.files }.label else "$count items", opens = true) { read(backup) }
        }
    }

    private fun read(backup: SavedBackup) = ui.work({
        items.filter { it.id in backup.files }.map { item ->
            val saved = backup.files.getValue(item.id).readText()
            RestoreStep(item, saved, item.question(ui, saved))
        }
    }) { steps -> ask(steps, 0) }

    /** One question per item, then a last check. Back returns to the question before. */
    private fun ask(steps: List<RestoreStep>, index: Int) {
        val step = steps.getOrNull(index) ?: return ui.open(confirm(steps))
        val question = step.question
        fun answer(restore: Boolean) { step.chosen = restore; ask(steps, index + 1) }
        ui.open(Screen("${step.item.label} (${index + 1} of ${steps.size})", { listOf(Line(question.headline, true), Line(question.detail)) }) {
            if (question.action == null) listOf(Row("Next") { answer(false) })
            else listOf(Row("Skip") { answer(false) }, Row(question.action) { answer(true) })
        })
    }

    private fun confirm(steps: List<RestoreStep>): Screen {
        if (steps.none { it.chosen }) return Screen("Nothing to restore", { listOf(Line("You skipped everything, so nothing has changed.")) }) {
            listOf(Row("Done") { ui.home() })
        }
        return Screen("Restore these?", {
            steps.map { Line("${it.item.label}: ${if (it.chosen) it.question.summary else "skip"}", it.chosen) } +
                Line("A backup of what you have now is saved first.")
        }) {
            listOf(Row("Cancel") { ui.home() }, Row("Restore now") { ui.restore(items.filter(settings::isOn), steps.filter { it.chosen }) })
        }
    }

    fun finished(results: List<Line>) = Screen("Restore finished", { results }) { listOf(Row("Done") { ui.home() }) }
}

class RestoreStep(val item: BackupItem, val saved: String, val question: RestoreQuestion) { var chosen = false }
