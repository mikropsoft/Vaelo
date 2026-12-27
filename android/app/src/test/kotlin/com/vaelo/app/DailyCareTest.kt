package com.vaelo.app

import android.app.job.JobScheduler
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import java.io.File

@RunWith(RobolectricTestRunner::class)
class DailyCareTest {
    private val app = RuntimeEnvironment.getApplication()
    private val jobs = app.getSystemService(JobScheduler::class.java)

    @Test
    fun itIsPlannedOnceADayAndSurvivesARestart() {
        // The application itself has planned it at its start.
        val job = jobs.allPendingJobs.single()
        assertEquals(DailyCare::class.java.name, job.service.className)
        assertTrue(job.isPeriodic)
        assertEquals(24L * 60 * 60 * 1000, job.intervalMillis)
        assertTrue(job.isPersisted)
        DailyCare.plan(app)
        assertEquals("planning it again would push it back", 1, jobs.allPendingJobs.size)
    }

    @Test
    fun nothingHappensBeforeTheAppWasUsed() {
        assertFalse(DailyCare.isNeeded(app))
        val service = Robolectric.buildService(DailyCare::class.java).create().get()
        assertEquals(app.filesDir, service.filesDir)
        File(app.filesDir, ChangeReceiver.DATABASE).createNewFile()
        assertTrue(DailyCare.isNeeded(app))
    }
}
