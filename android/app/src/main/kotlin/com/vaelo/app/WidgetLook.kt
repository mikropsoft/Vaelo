package com.vaelo.app

import android.content.Context
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.os.Build
import android.widget.RemoteViews
import org.json.JSONObject

/**
 * The colors the user has chosen in the app, for the day and for the night.
 * lib/app/home_widget.dart writes them. Until then those of the first start
 * are used.
 */
class WidgetLook(private val context: Context, content: JSONObject?) {
    private val look = content?.optJSONObject("look")

    fun paint(views: RemoteViews, view: Int, method: String, name: String) {
        if (look == null) return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            views.setColorInt(view, method, color("light", name), color("dark", name))
        } else {
            views.setInt(view, method, color(if (isNight()) "dark" else "light", name))
        }
    }

    fun text(views: RemoteViews, view: Int, name: String) =
        paint(views, view, "setTextColor", name)

    fun icon(views: RemoteViews, view: Int, name: String) =
        paint(views, view, "setColorFilter", name)

    /** Before Android 12 a bar keeps the color it is laid out with. */
    fun bar(views: RemoteViews, view: Int, name: String) {
        if (look == null || Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return
        views.setColorStateList(
            view,
            "setProgressTintList",
            ColorStateList.valueOf(color("light", name)),
            ColorStateList.valueOf(color("dark", name)),
        )
    }

    private fun color(time: String, name: String): Int =
        look!!.getJSONObject(time).getLong(name).toInt()

    private fun isNight(): Boolean {
        val mode = context.resources.configuration.uiMode
        return mode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
    }
}
