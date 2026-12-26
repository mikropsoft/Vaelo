package com.vaelo.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import java.io.File

/**
 * Wakes the app at the end of a focus phase that is followed by the next one.
 * lib/core/system/focus_alarm.dart writes down the moment.
 */
class FocusAlarm : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) =
        WidgetTapReceiver.tellApp(context, "focusEnd", null)

    companion object {
        const val FILE = "focus_alarm"

        /** The moment in [content], or null if there is none ahead of [now]. */
        fun momentIn(content: String, now: Long): Long? =
            content.trim().toLongOrNull()?.takeIf { it > now }

        fun set(context: Context) {
            val file = File(context.filesDir, FILE)
            if (!file.exists()) return
            val alarms = context.getSystemService(AlarmManager::class.java)
            val wake = PendingIntent.getBroadcast(
                context,
                0,
                Intent(context, FocusAlarm::class.java),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
            val moment = momentIn(file.readText(), System.currentTimeMillis())
                ?: return alarms.cancel(wake)
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || alarms.canScheduleExactAlarms()) {
                alarms.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, moment, wake)
            } else {
                alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, moment, wake)
            }
        }
    }
}
