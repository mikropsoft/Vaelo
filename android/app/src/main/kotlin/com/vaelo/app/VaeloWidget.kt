package com.vaelo.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.widget.RemoteViews
import java.io.File
import java.util.Calendar

/** What all widgets on the home screen have in common. */
abstract class VaeloWidget : AppWidgetProvider() {
    protected abstract fun draw(context: Context, options: Bundle): RemoteViews

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        WidgetFile.turnOn(context)
        redraw(context, manager, ids)
        redrawAtMidnight(context)
        val known = WidgetFile.day(WidgetFile.read(context)) != null
        if (!known && File(context.filesDir, ChangeReceiver.DATABASE).exists()) {
            WidgetTapReceiver.tellApp(context, "refresh", null)
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        manager: AppWidgetManager,
        id: Int,
        options: Bundle,
    ) = redraw(context, manager, intArrayOf(id))

    override fun onDisabled(context: Context) {
        context.getSystemService(AlarmManager::class.java).cancel(midnight(context))
        if (all.all { it.ids(context).isEmpty() }) WidgetFile.turnOff(context)
    }

    private fun redraw(context: Context, manager: AppWidgetManager, ids: IntArray) =
        ids.forEach { manager.updateAppWidget(it, draw(context, manager.getAppWidgetOptions(it))) }

    private fun ids(context: Context): IntArray =
        AppWidgetManager.getInstance(context)
            ?.getAppWidgetIds(ComponentName(context, javaClass))
            ?: intArrayOf()

    private fun midnight(context: Context): PendingIntent = PendingIntent.getBroadcast(
        context,
        0,
        Intent(context, javaClass)
            .setAction(AppWidgetManager.ACTION_APPWIDGET_UPDATE)
            .putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids(context)),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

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

    companion object {
        private val all = listOf(
            TodayWidget(),
            HabitsWidget(),
            EventsWidget(),
            BudgetWidget(),
            QuickAddWidget(),
        )

        fun redrawAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context) ?: return
            for (widget in all) widget.redraw(context, manager, widget.ids(context))
        }

        /** Opens the app at one of the entries in system_bridge.dart, or at a page. */
        fun open(context: Context, entry: String): PendingIntent = PendingIntent.getActivity(
            context,
            0,
            MainActivity.openIntent(context, entry),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }
}
