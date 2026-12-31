package com.vaelo.app

import android.content.Context
import android.widget.RemoteViews
import org.json.JSONObject

/** How much is left of each budget this month. */
class BudgetWidget : ListWidget() {
    override val name = "budget"
    override val entry = "/finance"
    override val rowHeight = 46

    override fun part(day: JSONObject): JSONObject? = day.optJSONObject("budget")

    override fun row(
        context: Context,
        look: WidgetLook,
        index: Int,
        item: JSONObject,
    ): RemoteViews = RemoteViews(context.packageName, R.layout.budget_widget_row).apply {
        val over = item.optBoolean("late")
        setTextViewText(R.id.widget_text, item.optString("title"))
        setTextViewText(R.id.widget_time, item.optString("time"))
        setProgressBar(R.id.widget_bar, 100, item.optInt("used"), false)
        if (over) setTextColor(R.id.widget_time, context.getColor(R.color.widget_late))
        look.text(this, R.id.widget_text, "ink")
        look.text(this, R.id.widget_time, if (over) "late" else "soft")
        look.bar(this, R.id.widget_bar, if (over) "late" else "accent")
    }
}
