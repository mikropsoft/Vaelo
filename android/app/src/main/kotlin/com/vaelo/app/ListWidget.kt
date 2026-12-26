package com.vaelo.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.os.Bundle
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.ForegroundColorSpan
import android.view.View
import android.widget.RemoteViews
import com.vaelo.app.WidgetFile.objects
import org.json.JSONObject

/** A title with a few lines below it, some of which can be ticked off. */
abstract class ListWidget : VaeloWidget() {
    /** Keeps the taps of one widget apart from those of another. */
    protected abstract val name: String

    /** What a tap on the widget itself opens. */
    protected abstract val entry: String

    /** The part of a day in the file that this widget shows. */
    protected abstract fun part(day: JSONObject): JSONObject?

    protected open fun decorate(context: Context, views: RemoteViews, content: JSONObject?) {}

    override fun draw(context: Context, options: Bundle): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.list_widget)
        val content = WidgetFile.read(context)
        val part = WidgetFile.day(content)?.let(::part)
        val items = part?.optJSONArray("items")?.objects().orEmpty()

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
        views.removeAllViews(R.id.widget_rows)
        items.take(WidgetFile.fitting(items.size, height, fontScale)).forEachIndexed { index, item ->
            views.addView(R.id.widget_rows, row(context, index, item))
        }
        views.setOnClickPendingIntent(R.id.widget, open(context, entry))
        decorate(context, views, content)
        return views
    }

    /** One line. Tasks and habits have a circle that ticks them off. */
    private fun row(context: Context, index: Int, item: JSONObject): RemoteViews {
        val row = RemoteViews(context.packageName, R.layout.list_widget_row)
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
                WidgetTapReceiver.pendingTap(context, "$name/$index", tap),
            )
        }
        return row
    }

    private fun line(context: Context, item: JSONObject): CharSequence {
        val title = item.optString("title")
        val time = item.optString("time")
        if (time.isEmpty()) return title
        val color = if (item.optBoolean("late")) R.color.widget_late else R.color.widget_accent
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
}
