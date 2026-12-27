package com.vaelo.app

import android.app.job.JobInfo
import android.app.job.JobParameters
import android.app.job.JobScheduler
import android.app.job.JobService
import android.content.ComponentName
import android.content.Context
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel
import java.io.File

/**
 * Starts lib/app/upkeep.dart about once a day, so that backups, renewals and
 * reminders do not have to wait until somebody opens the app. Android chooses
 * the moment, and usually one at which the phone is awake anyway.
 */
class DailyCare : JobService() {
    private var engine: FlutterEngine? = null
    private var folder: BackupFolder? = null

    override fun onStartJob(params: JobParameters): Boolean {
        if (!isNeeded(this)) return false
        val engine = FlutterEngine(this).also { engine = it }
        val dart = engine.dartExecutor
        folder = BackupFolder(this, dart.binaryMessenger)
        MethodChannel(dart.binaryMessenger, "vaelo/care").setMethodCallHandler { _, result ->
            result.success(null)
            // The engine cannot go while it is still waiting for this answer.
            Handler(Looper.getMainLooper()).post {
                close()
                jobFinished(params, false)
            }
        }
        dart.executeDartEntrypoint(
            DartExecutor.DartEntrypoint(
                FlutterInjector.instance().flutterLoader().findAppBundlePath(),
                "dailyUpkeep",
            ),
        )
        return true
    }

    /** Android needs the phone for something else and asks to go on later. */
    override fun onStopJob(params: JobParameters): Boolean {
        close()
        return true
    }

    override fun onDestroy() {
        close()
        super.onDestroy()
    }

    private fun close() {
        folder?.close()
        folder = null
        engine?.destroy()
        engine = null
    }

    companion object {
        const val JOB = 7401
        private const val HOUR = 60L * 60 * 1000

        /** Whether there is anything to look after yet. */
        fun isNeeded(context: Context) =
            File(context.filesDir, ChangeReceiver.DATABASE).exists()

        fun plan(context: Context) {
            val jobs = context.getSystemService(JobScheduler::class.java)
            if (jobs.getPendingJob(JOB) != null) return
            val job = JobInfo.Builder(JOB, ComponentName(context, DailyCare::class.java))
                .setPeriodic(24 * HOUR, 8 * HOUR)
                .setPersisted(true)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) job.setRequiresBatteryNotLow(true)
            jobs.schedule(job.build())
        }
    }
}
