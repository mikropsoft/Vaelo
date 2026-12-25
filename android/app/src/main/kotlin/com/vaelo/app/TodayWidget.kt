package com.vaelo.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.ForegroundColorSpan
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.io.File
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

/**
 * The day on the home screen. lib/core/system/home_widget.dart writes the next
 * days into a file, so the widget stays right while the app is closed.
 */
class TodayWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        File(context.filesDir, MARKER).createNewFile()
        ids.forEach { redraw(context, manager, it) }
        redrawAtMidnight(context)
        if (day(read(context)) == null && File(context.filesDir, DATABASE).exists()) {
            WidgetTapReceiver.tellApp(context, "refresh", null)
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        manager: AppWidgetManager,
        id: Int,
        options: Bundle,
    ) = redraw(context, manager, id)

    override fun onDisabled(context: Context) {
        File(context.filesDir, MARKER).delete()
        File(context.filesDir, FILE).delete()
        context.getSystemService(AlarmManager::class.java).cancel(midnight(context))
    }

    companion object {
        const val FILE = "home_widget.json"
        private const val MARKER = "home_widget.on"
        private const val DATABASE = "vaelo.db"
        private const val MOST_ROWS = 8

        fun redrawAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context) ?: return
            val ids = manager.getAppWidgetIds(ComponentName(context, TodayWidget::class.java))
            ids.forEach { redraw(context, manager, it) }
        }

        private fun redraw(context: Context, manager: AppWidgetManager, id: Int) {
            val height = manager.getAppWidgetOptions(id)
                .getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, 110)
            manager.updateAppWidget(id, draw(context, height))
        }

        fun read(context: Context): JSONObject? = try {
            JSONObject(File(context.filesDir, FILE).readText())
        } catch (_: Exception) {
            null
        }

        /** What the file says about today, or null if it knows nothing of it. */
        fun day(content: JSONObject?): JSONObject? {
            val today = SimpleDateFormat("yyyy-MM-dd", Locale.ROOT).format(Date())
            return content?.optJSONObject("days")?.optJSONObject(today)
        }

        /** [height] in dp decides how many lines fit under the title. */
        fun draw(context: Context, height: Int): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.today_widget)
            val content = read(context)
            val day = day(content)
            val items = day?.optJSONArray("items")

            views.setTextViewText(
                R.id.widget_title,
                day?.optString("title") ?: context.getString(R.string.app_name),
            )
            views.setTextViewText(R.id.widget_count, day?.optString("count").orEmpty())
            val message = if (day == null) content?.optString("stale") else day.optString("message")
            views.setTextViewText(R.id.widget_message, message.orEmpty())
            views.setViewVisibility(
                R.id.widget_message,
                if (message.isNullOrEmpty()) View.GONE else View.VISIBLE,
            )

            val rowHeight = 32 * maxOf(1f, context.resources.configuration.fontScale)
            val fitting = ((height - 62) / rowHeight).toInt().coerceIn(1, MOST_ROWS)
            views.removeAllViews(R.id.widget_rows)
            for (index in 0 until minOf(fitting, items?.length() ?: 0)) {
                views.addView(R.id.widget_rows, row(context, index, items!!.getJSONObject(index)))
            }

            views.setContentDescription(R.id.widget_add, content?.optString("add").orEmpty())
            views.setOnClickPendingIntent(R.id.widget, open(context, "today"))
            views.setOnClickPendingIntent(R.id.widget_add, open(context, "task"))
            return views
        }

        /** One line. Tasks and habits have a circle that ticks them off. */
        private fun row(context: Context, index: Int, item: JSONObject): RemoteViews {
            val row = RemoteViews(context.packageName, R.layout.today_widget_row)
            val done = item.optBoolean("done")
            val tap = item.optString("tap")
            row.setTextViewText(R.id.widget_text, line(context, item))
            row.setImageViewResource(
                R.id.widget_check,
                when {
                    done -> R.drawable.widget_done
                    item.has("last") -> R.drawable.widget_open
                    else -> R.drawable.widget_dot
                },
            )
            if (done || item.optBoolean("busy")) {
                row.setTextColor(R.id.widget_text, context.getColor(R.color.widget_soft))
            }
            if (tap.isNotEmpty()) {
                row.setContentDescription(R.id.widget_check, item.optString("title"))
                row.setOnClickPendingIntent(
                    R.id.widget_check,
                    WidgetTapReceiver.pendingTap(context, index, tap),
                )
            }
            return row
        }

        private fun line(context: Context, item: JSONObject): CharSequence {
            val title = item.optString("title")
            val time = item.optString("time")
            if (time.isEmpty()) return title
            val color =
                if (item.optBoolean("late")) R.color.widget_late else R.color.widget_accent
            return SpannableStringBuilder(time).apply {
                setSpan(
                    ForegroundColorSpan(context.getColor(color)),
                    0,
                    time.length,
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE,
                )
                append("  ").append(title)
            }
        }

        private fun open(context: Context, entry: String): PendingIntent =
            PendingIntent.getActivity(
                context,
                0,
                MainActivity.openIntent(context, entry),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )

        private fun midnight(context: Context): PendingIntent {
            val manager = AppWidgetManager.getInstance(context)
            val widget = ComponentName(context, TodayWidget::class.java)
            val intent = Intent(context, TodayWidget::class.java)
                .setAction(AppWidgetManager.ACTION_APPWIDGET_UPDATE)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, manager.getAppWidgetIds(widget))
            return PendingIntent.getBroadcast(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        }

        private fun redrawAtMidnight(context: Context) {
            val next = Calendar.getInstance().apply {
                add(Calendar.DAY_OF_YEAR, 1)
                set(Calendar.HOUR_OF_DAY, 0)
                set(Calendar.MINUTE, 0)
                set(Calendar.SECOND, 5)
            }
            context.getSystemService(AlarmManager::class.java)
                .set(AlarmManager.RTC, next.timeInMillis, midnight(context))
        }
    }
}
