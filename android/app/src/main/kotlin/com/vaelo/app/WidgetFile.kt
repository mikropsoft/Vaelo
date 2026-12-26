package com.vaelo.app

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * What the widgets show. lib/app/home_widget.dart writes the next days into a
 * file, so the widgets stay right while the app is closed. The file only exists
 * while there is a widget.
 */
object WidgetFile {
    const val NAME = "home_widget.json"
    private const val MARKER = "home_widget.on"

    fun read(context: Context): JSONObject? = try {
        JSONObject(File(context.filesDir, NAME).readText())
    } catch (_: Exception) {
        null
    }

    fun write(context: Context, content: JSONObject) {
        val fresh = File(context.filesDir, "$NAME.tap")
        fresh.writeText(content.toString())
        val old = File(context.filesDir, NAME)
        // Android puts it in the place of the old one. Windows, where the tests
        // may run, wants the old one gone first.
        if (!fresh.renameTo(old) && old.delete()) fresh.renameTo(old)
    }

    fun turnOn(context: Context) {
        File(context.filesDir, MARKER).createNewFile()
    }

    fun turnOff(context: Context) {
        File(context.filesDir, MARKER).delete()
        File(context.filesDir, NAME).delete()
    }

    fun today(): String = SimpleDateFormat("yyyy-MM-dd", Locale.ROOT).format(Date())

    /** What the file says about [day], or null if it knows nothing of it. */
    fun day(content: JSONObject?, day: String = today()): JSONObject? =
        content?.optJSONObject("days")?.optJSONObject(day)

    /**
     * Marks what belongs to [tap] on [day], in every widget that shows it.
     * Returns false for a second tap on something that is already on its way.
     */
    fun tick(content: JSONObject, day: String, tap: String): Boolean {
        val page = day(content, day) ?: return false
        val lists = listOf(page, page.optJSONObject("habits")).mapNotNull { it?.optJSONArray("items") }
        val ticked = lists.flatMap { it.objects() }.filter { it.optString("tap") == tap }
        for (item in ticked) {
            item.remove("tap")
            item.put(if (item.optBoolean("last")) "done" else "busy", true)
        }
        return ticked.isNotEmpty()
    }

    fun JSONArray.objects(): List<JSONObject> = (0 until length()).map { getJSONObject(it) }

    /** How many of [count] lines fit under the title of a widget. */
    fun fitting(count: Int, height: Int, fontScale: Float): Int {
        val room = ((height - TITLE_HEIGHT) / (ROW_HEIGHT * maxOf(1f, fontScale))).toInt()
        return minOf(count, room.coerceIn(1, MOST_ROWS))
    }

    /** In dp, as laid out in list_widget.xml. */
    private const val TITLE_HEIGHT = 62
    private const val ROW_HEIGHT = 32
    private const val MOST_ROWS = 8
}
