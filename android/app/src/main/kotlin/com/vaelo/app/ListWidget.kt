package com.vaelo.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import com.vaelo.app.WidgetFile.objects
import org.json.JSONObject

/** A title with a few lines below it. */
abstract class ListWidget : VaeloWidget() {
    /** Keeps the taps of one widget apart from those of another. */
    protected abstract val name: String

    /** What a tap on the widget itself opens. */
    protected abstract val entry: String

    /** In dp, as laid out in the file of the line. */
    protected open val rowHeight = 32

    /** The part of a day in the file that this widget shows. */
    protected abstract fun part(day: JSONObject): JSONObject?

    protected open fun decorate(context: Context, views: RemoteViews, content: JSONObject?) {}

    override fun draw(context: Context, options: Bundle): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.list_widget)
        val content = WidgetFile.read(context)
        val look = WidgetLook(context, content)
        val part = WidgetFile.day(content)?.let(::part)
        val items = part?.optJSONArray("items")?.objects().orEmpty()

        look.icon(views, R.id.widget_surface, "surface")
        look.icon(views, R.id.widget_add, "accent")
        look.text(views, R.id.widget_title, "ink")
        look.text(views, R.id.widget_count, "soft")
        look.text(views, R.id.widget_message, "soft")
        views.setTextViewText(
            R.id.widget_title,
            part?.optString("title") ?: context.getString(R.string.app_name),
        )
        views.setTextViewText(R.id.widget_count, part?.optString("count").orEmpty())
        val message = (part?.optString("message") ?: content?.optString("stale")).orEmpty()
        views.setTextViewText(R.id.widget_message, message)
        views.setViewVisibility(
            R.id.widget_message,
            if (message.isEmpty()) View.GONE else View.VISIBLE,
        )

        val height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, 110)
        val fontScale = context.resources.configuration.fontScale
        val room = WidgetFile.fitting(items.size, height, fontScale, rowHeight)
        views.removeAllViews(R.id.widget_rows)
        items.take(room).forEachIndexed { index, item ->
            val row = row(context, look, index, item)
            val route = item.optString("route")
            if (route.isNotEmpty()) {
                row.setOnClickPendingIntent(R.id.widget_row, open(context, route))
            }
            views.addView(R.id.widget_rows, row)
        }
        views.setOnClickPendingIntent(R.id.widget, open(context, entry))
        decorate(context, views, content)
        return views
    }

    /** One line. Tasks and habits have a circle that ticks them off. */
    protected open fun row(
        context: Context,
        look: WidgetLook,
        index: Int,
        item: JSONObject,
    ): RemoteViews {
        val row = RemoteViews(context.packageName, R.layout.list_widget_row)
        val done = item.optBoolean("done")
        val open = !done && item.has("last")
        val tap = item.optString("tap")
        val time = item.optString("time")
        row.setTextViewText(R.id.widget_text, item.optString("title"))
        row.setTextViewText(R.id.widget_time, time)
        row.setViewVisibility(R.id.widget_time, if (time.isEmpty()) View.GONE else View.VISIBLE)
        row.setImageViewResource(
            R.id.widget_check,
            when {
                done -> R.drawable.widget_done
                open -> R.drawable.widget_open
                else -> R.drawable.widget_dot
            },
        )
        val quiet = done || item.optBoolean("busy")
        if (quiet) row.setTextColor(R.id.widget_text, context.getColor(R.color.widget_soft))
        val late = item.optBoolean("late")
        if (late) row.setTextColor(R.id.widget_time, context.getColor(R.color.widget_late))
        look.text(row, R.id.widget_text, if (quiet) "soft" else "ink")
        look.text(row, R.id.widget_time, if (late) "late" else "accent")
        look.icon(row, R.id.widget_check, if (open) "line" else "accent")
        if (tap.isNotEmpty()) {
            row.setContentDescription(R.id.widget_check, item.optString("title"))
            row.setOnClickPendingIntent(
                R.id.widget_check,
                WidgetTapReceiver.pendingTap(context, "$name/$index", tap),
            )
        }
        return row
    }
}
