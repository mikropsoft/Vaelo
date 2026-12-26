package com.vaelo.app

import android.app.AlarmManager
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Intent
import android.os.Bundle
import android.os.Looper
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import com.dexterous.flutterlocalnotifications.ActionBroadcastReceiver
import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.shadows.ShadowAlarmManager
import java.io.File

/** What the phone does with the widgets and with the alarm of the focus timer. */
@RunWith(RobolectricTestRunner::class)
class HomeScreenTest {
    private val app = RuntimeEnvironment.getApplication()
    private val widgets = AppWidgetManager.getInstance(app)
    private val alarms = shadowOf(app.getSystemService(AlarmManager::class.java))

    /** What the app was told, as the action and what it is about. */
    private val told
        get() = shadowOf(app).broadcastIntents
            .filter { it.component?.className == ActionBroadcastReceiver::class.java.name }
            .map { it.getStringExtra("actionId") to it.getStringExtra("payload") }

    @Before
    fun withoutDart() {
        // The receiver of the plugin would start Flutter, which needs a phone.
        shadowOf(app).registeredReceivers
            .map { it.broadcastReceiver }
            .filterIsInstance<ActionBroadcastReceiver>()
            .forEach(app::unregisterReceiver)
    }

    private fun file(name: String) = File(app.filesDir, name)

    /** As lib/app/home_widget.dart writes it. */
    private fun writeToday() = file(WidgetFile.NAME).writeText(
        """
        {"stale": "Open Vaelo", "entries": {"task": "New task", "note": "New note"},
         "days": {"${WidgetFile.today()}": {
          "title": "Wed, Mar 11", "count": "3", "items": [
            {"title": "Call", "time": "09:00", "tap": "task 1", "last": true},
            {"title": "Water  1/3", "tap": "habit 1", "last": false},
            {"title": "Dentist"}
          ],
          "habits": {"title": "Habits", "count": "1/2", "items": [
            {"title": "Water  1/3", "tap": "habit 1", "last": false},
            {"title": "Read", "done": true}
          ]}
        }}}
        """,
    )

    private fun add(widget: Class<out AppWidgetProvider>, layout: Int, height: Int = 220): Int {
        val id = shadowOf(widgets).createWidget(widget, layout)
        widgets.updateAppWidgetOptions(
            id,
            Bundle().apply { putInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, height) },
        )
        VaeloWidget.redrawAll(app)
        return id
    }

    private fun view(id: Int): View = shadowOf(widgets).getViewFor(id)

    private fun text(id: Int, field: Int) = view(id).findViewById<TextView>(field).text.toString()

    private fun row(id: Int, index: Int): View =
        view(id).findViewById<ViewGroup>(R.id.widget_rows).getChildAt(index)

    private fun rows(id: Int): List<String> {
        val rows = view(id).findViewById<ViewGroup>(R.id.widget_rows)
        return (0 until rows.childCount)
            .map { rows.getChildAt(it).findViewById<TextView>(R.id.widget_text).text.toString() }
    }

    private fun settle() = shadowOf(Looper.getMainLooper()).idle()

    @Test
    fun aWidgetShowsTheDayAndAsManyLinesAsFit() {
        writeToday()
        val large = add(TodayWidget::class.java, R.layout.list_widget)
        val small = add(TodayWidget::class.java, R.layout.list_widget, height = 110)
        val habits = add(HabitsWidget::class.java, R.layout.list_widget)

        assertEquals("Wed, Mar 11", text(large, R.id.widget_title))
        assertEquals("3", text(large, R.id.widget_count))
        assertEquals(listOf("09:00  Call", "Water  1/3", "Dentist"), rows(large))
        assertEquals(listOf("09:00  Call"), rows(small))
        assertEquals("Habits", text(habits, R.id.widget_title))
        assertEquals(listOf("Water  1/3", "Read"), rows(habits))
        assertTrue("the app keeps the file up to date from now on", file("home_widget.on").exists())
    }

    @Test
    fun aTickShowsInEveryWidgetAndReachesTheApp() {
        writeToday()
        val today = add(TodayWidget::class.java, R.layout.list_widget)
        val habits = add(HabitsWidget::class.java, R.layout.list_widget)
        row(habits, 0).findViewById<View>(R.id.widget_check).performClick()
        settle()
        assertEquals(listOf("done" to "habit 1"), told)
        for (line in listOf(row(habits, 0), row(today, 1))) {
            assertFalse(line.findViewById<View>(R.id.widget_check).hasOnClickListeners())
        }

        row(today, 0).findViewById<View>(R.id.widget_check).performClick()
        settle()
        assertEquals(listOf("done" to "habit 1", "done" to "task 1"), told)
        val stored = WidgetFile.day(WidgetFile.read(app))!!.getJSONArray("items")
        assertTrue((stored[0] as JSONObject).getBoolean("done"))
    }

    @Test
    fun theButtonsOpenWhatTheySay() {
        writeToday()
        val id = add(QuickAddWidget::class.java, R.layout.quick_add_widget)
        val buttons = mapOf(
            R.id.quick_task to "task",
            R.id.quick_note to "note",
            R.id.quick_expense to "expense",
            R.id.quick_focus to "focus",
        )
        for ((button, entry) in buttons) {
            view(id).findViewById<View>(button).performClick()
            val opened = shadowOf(app).nextStartedActivity
            assertEquals(MainActivity::class.java.name, opened.component?.className)
            assertEquals("com.vaelo.app.OPEN_$entry", opened.action)
        }
        val task = view(id).findViewById<View>(R.id.quick_task)
        assertEquals("New task", task.contentDescription)
    }

    @Test
    fun aWidgetWithoutNewsAsksTheAppForThem() {
        val id = add(TodayWidget::class.java, R.layout.list_widget)
        assertEquals("Vaelo", text(id, R.id.widget_title))
        assertEquals("nobody has used the app yet", emptyList<Any>(), told)

        file(ChangeReceiver.DATABASE).createNewFile()
        add(HabitsWidget::class.java, R.layout.list_widget)
        assertEquals(listOf("refresh" to null), told)
    }

    @Test
    fun theFileGoesWithTheLastWidget() {
        writeToday()
        TodayWidget().onDisabled(app)
        assertFalse(file(WidgetFile.NAME).exists())
        assertFalse(file("home_widget.on").exists())
    }

    @Test
    fun theFocusTimerWakesTheApp() {
        val end = System.currentTimeMillis() + 60_000
        file(FocusAlarm.FILE).writeText("$end")
        FocusAlarm.set(app)
        val alarm = alarms.scheduledAlarms.single()
        assertEquals(end, alarm.triggerAtMs)
        assertEquals(AlarmManager.RTC_WAKEUP, alarm.type)
        assertTrue("also while the phone sleeps", alarm.isAllowWhileIdle)

        alarm.operation!!.send()
        settle()
        assertEquals(listOf("focusEnd" to null), told)

        file(FocusAlarm.FILE).writeText("0")
        FocusAlarm.set(app)
        assertEquals("paused or given up", emptyList<Any>(), alarms.scheduledAlarms)
    }

    @Test
    fun theFocusTimerDoesNotNeedExactAlarms() {
        ShadowAlarmManager.setCanScheduleExactAlarms(false)
        file(FocusAlarm.FILE).writeText("${System.currentTimeMillis() + 60_000}")
        FocusAlarm.set(app)
        assertEquals(1, alarms.scheduledAlarms.size)
    }

    @Test
    fun remindersFollowTheClockOfThePhone() {
        val receiver = ChangeReceiver()
        receiver.onReceive(app, Intent(Intent.ACTION_TIMEZONE_CHANGED))
        assertEquals("nobody has used the app yet", emptyList<Any>(), told)

        file(ChangeReceiver.DATABASE).createNewFile()
        receiver.onReceive(app, Intent(Intent.ACTION_TIMEZONE_CHANGED))
        assertEquals(listOf("refresh" to null), told)
    }

    @Test
    fun aRestartBringsTheFocusAlarmBack() {
        file(ChangeReceiver.DATABASE).createNewFile()
        file(FocusAlarm.FILE).writeText("${System.currentTimeMillis() + 60_000}")
        ChangeReceiver().onReceive(app, Intent(Intent.ACTION_BOOT_COMPLETED))
        assertEquals(1, alarms.scheduledAlarms.size)
        assertEquals("the plugin plans the reminders itself", emptyList<Any>(), told)
    }

    @Test
    fun androidKnowsWhoHearsAboutAChange() {
        for (action in listOf(
            Intent.ACTION_TIMEZONE_CHANGED,
            Intent.ACTION_LOCALE_CHANGED,
            Intent.ACTION_BOOT_COMPLETED,
            Intent.ACTION_MY_PACKAGE_REPLACED,
        )) {
            val receivers = app.packageManager.queryBroadcastReceivers(Intent(action), 0)
                .map { ComponentName(it.activityInfo.packageName, it.activityInfo.name) }
            assertTrue(action, ComponentName(app, ChangeReceiver::class.java) in receivers)
        }
        assertNull(shadowOf(app).nextStartedActivity)
    }
}
