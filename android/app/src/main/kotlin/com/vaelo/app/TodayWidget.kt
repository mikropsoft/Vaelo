package com.vaelo.app

import android.content.Context
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject

/** What is left to do today. */
class TodayWidget : ListWidget() {
    override val name = "today"
    override val entry = "today"

    override fun part(day: JSONObject): JSONObject = day

    override fun decorate(context: Context, views: RemoteViews, content: JSONObject?) {
        val label = content?.optJSONObject("entries")?.optString("task").orEmpty()
        views.setViewVisibility(R.id.widget_add, View.VISIBLE)
        views.setContentDescription(R.id.widget_add, label)
        views.setOnClickPendingIntent(R.id.widget_add, open(context, "task"))
    }
}
