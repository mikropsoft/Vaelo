package com.vaelo.app

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.net.Uri
import com.dexterous.flutterlocalnotifications.ActionBroadcastReceiver

/**
 * Hears about circles that were tapped in a widget. The widget shows the
 * answer at once, and the app does the rest the same way as for the buttons on
 * a reminder: lib/app/reminder_actions.dart.
 */
class WidgetTapReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val tap = intent.getStringExtra(TAP) ?: return
        val content = WidgetFile.read(context) ?: return
        if (!WidgetFile.tick(content, WidgetFile.today(), tap)) return
        WidgetFile.write(context, content)
        VaeloWidget.redrawAll(context)
        tellApp(context, "done", tap)
    }

    companion object {
        private const val TAP = "com.vaelo.app.TAP"

        /** [place] is different for every circle on the home screen. */
        fun pendingTap(context: Context, place: String, tap: String): PendingIntent =
            PendingIntent.getBroadcast(
                context,
                0,
                Intent(context, WidgetTapReceiver::class.java)
                    .setData(Uri.parse("vaelo:$place"))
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
