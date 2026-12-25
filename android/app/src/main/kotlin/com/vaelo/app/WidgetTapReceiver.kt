package com.vaelo.app

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.net.Uri
import com.dexterous.flutterlocalnotifications.ActionBroadcastReceiver
import org.json.JSONObject
import java.io.File

/**
 * Hears about circles that were tapped in the widget. The widget shows the
 * answer at once, and the app does the rest the same way as for the buttons on
 * a reminder: lib/core/notifications/reminder_actions.dart.
 */
class WidgetTapReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val tap = intent.getStringExtra(TAP) ?: return
        if (tick(context, tap)) tellApp(context, "done", tap)
    }

    /** Returns false for a second tap on something that is already on its way. */
    private fun tick(context: Context, tap: String): Boolean {
        val content = TodayWidget.read(context) ?: return false
        val items = TodayWidget.day(content)?.optJSONArray("items") ?: return false
        val item = (0 until items.length())
            .map { items.getJSONObject(it) }
            .firstOrNull { it.optString("tap") == tap }
            ?: return false
        item.remove("tap")
        item.put(if (item.optBoolean("last")) "done" else "busy", true)
        write(context, content)
        return true
    }

    private fun write(context: Context, content: JSONObject) {
        val file = File(context.filesDir, TodayWidget.FILE)
        val fresh = File(context.filesDir, "${TodayWidget.FILE}.tap")
        fresh.writeText(content.toString())
        fresh.renameTo(file)
        TodayWidget.redrawAll(context)
    }

    companion object {
        private const val TAP = "com.vaelo.app.TAP"

        fun pendingTap(context: Context, row: Int, tap: String): PendingIntent =
            PendingIntent.getBroadcast(
                context,
                0,
                Intent(context, WidgetTapReceiver::class.java)
                    .setData(Uri.parse("vaelo:row/$row"))
                    .putExtra(TAP, tap)
                    .addFlags(Intent.FLAG_RECEIVER_FOREGROUND),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )

        /** The names are those of the notification plugin, which starts Dart if needed. */
        fun tellApp(context: Context, action: String, payload: String?) =
            context.sendBroadcast(
                Intent(context, ActionBroadcastReceiver::class.java)
                    .setAction(ActionBroadcastReceiver.ACTION_TAPPED)
                    .putExtra("notificationId", 0)
                    .putExtra("actionId", action)
                    .putExtra("payload", payload)
                    .addFlags(Intent.FLAG_RECEIVER_FOREGROUND),
            )
    }
}
