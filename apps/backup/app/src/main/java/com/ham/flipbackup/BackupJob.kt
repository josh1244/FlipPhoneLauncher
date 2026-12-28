package com.ham.flipbackup

import android.app.job.JobInfo
import android.app.job.JobParameters
import android.app.job.JobScheduler
import android.app.job.JobService
import android.content.ComponentName
import android.content.Context
import java.util.concurrent.TimeUnit.DAYS

private const val JOB = 3

enum class Schedule(val label: String, val days: Long) {
    DAILY("Daily", 1), WEEKLY("Weekly", 7), OFF("Off", 0);

    fun next() = values()[(ordinal + 1) % values().size]
}

/** The automatic backup. Android runs it when due, so nothing stays open in between. */
class BackupJob : JobService() {
    override fun onStartJob(params: JobParameters): Boolean {
        Thread {
            FailureNotice.update(this, makeBackup(this, backupItems(this).filter(Settings(this)::isOn)))
            jobFinished(params, false)
        }.start()
        return true
    }

    override fun onStopJob(params: JobParameters) = true

    companion object {
        /** Matches Android's jobs to the setting. One already right is left alone, since setting it again restarts the wait. */
        fun start(context: Context) {
            val jobs = context.getSystemService(JobScheduler::class.java)
            val schedule = Settings(context).schedule
            val wanted = JobInfo.Builder(JOB, ComponentName(context, BackupJob::class.java))
                .setPeriodic(DAYS.toMillis(schedule.days.coerceAtLeast(1))).setPersisted(true).build()
            val now = jobs.allPendingJobs.singleOrNull()
            if (schedule != Schedule.OFF && now != null && now.service == wanted.service && now.intervalMillis == wanted.intervalMillis && now.isPersisted) return
            jobs.cancelAll()
            if (schedule != Schedule.OFF) jobs.schedule(wanted)
        }
    }
}
