package com.vaelo.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import java.io.File

/**
 * Hears about another time zone or language of the phone, and about a restart.
 * Reminders are meant for the time on the clock, so they are planned again even
 * if nobody opens the app after a flight.
 */
class ChangeReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (!File(context.filesDir, DATABASE).exists()) return
        // Android forgets every alarm when it restarts or the app is replaced.
        // The notification plugin takes care of the reminders.
        FocusAlarm.set(context)
        if (intent.action != Intent.ACTION_BOOT_COMPLETED) {
            WidgetTapReceiver.tellApp(context, "refresh", null)
        }
    }

    companion object {
        const val DATABASE = "vaelo.db"
    }
}
