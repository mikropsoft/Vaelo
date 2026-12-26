package com.vaelo.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class FocusAlarmTest {
    @Test
    fun onlyAMomentAheadIsWorthAnAlarm() {
        assertEquals(2_000L, FocusAlarm.momentIn("2000\n", now = 1_000))
        assertNull(FocusAlarm.momentIn("1000", now = 1_000))
        assertNull("no phase is running", FocusAlarm.momentIn("0", now = 1_000))
    }

    @Test
    fun aDamagedFileSetsNoAlarm() {
        assertNull(FocusAlarm.momentIn("", now = 0))
        assertNull(FocusAlarm.momentIn("soon", now = 0))
    }
}
