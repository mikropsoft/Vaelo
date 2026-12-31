package com.vaelo.app

import android.content.Context
import android.os.Bundle
import android.widget.RemoteViews

/** Four buttons that add something without a way through the app. */
class QuickAddWidget : VaeloWidget() {
    override fun draw(context: Context, options: Bundle): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.quick_add_widget)
        val content = WidgetFile.read(context)
        val labels = content?.optJSONObject("entries")
        WidgetLook(context, content).icon(views, R.id.widget_surface, "surface")
        for ((entry, button) in buttons) {
            views.setContentDescription(button, labels?.optString(entry).orEmpty())
            views.setOnClickPendingIntent(button, open(context, entry))
        }
        return views
    }

    private companion object {
        val buttons = mapOf(
            "task" to R.id.quick_task,
            "note" to R.id.quick_note,
            "expense" to R.id.quick_expense,
            "focus" to R.id.quick_focus,
        )
    }
}
