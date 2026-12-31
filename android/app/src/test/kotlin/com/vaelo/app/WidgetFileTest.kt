package com.vaelo.app

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class WidgetFileTest {
    private val day = "2026-03-11"

    /** As lib/app/home_widget.dart writes it. */
    private fun content() = JSONObject(
        """
        {"days": {"$day": {
          "title": "Wed, Mar 11",
          "items": [
            {"title": "Call", "tap": "task 1", "last": true},
            {"title": "Water  1/3", "tap": "habit 1", "last": false},
            {"title": "Dentist"}
          ],
          "habits": {"title": "Habits", "items": [
            {"title": "Water  1/3", "tap": "habit 1", "last": false},
            {"title": "Read", "done": true}
          ]}
        }}}
        """,
    )

    private fun JSONObject.item(index: Int, habits: Boolean = false): JSONObject {
        val page = getJSONObject("days").getJSONObject(day)
        return (if (habits) page.getJSONObject("habits") else page)
            .getJSONArray("items").getJSONObject(index)
    }

    @Test
    fun aTapFinishesATask() {
        val content = content()
        assertTrue(WidgetFile.tick(content, day, "task 1"))
        assertTrue(content.item(0).getBoolean("done"))
        assertFalse(content.item(0).has("tap"))
        assertFalse(content.item(1).has("done"))
    }

    @Test
    fun oneOfManyIsOnlyOnItsWayAndShownInEveryWidget() {
        val content = content()
        assertTrue(WidgetFile.tick(content, day, "habit 1"))
        for (item in listOf(content.item(1), content.item(0, habits = true))) {
            assertTrue(item.getBoolean("busy"))
            assertFalse(item.has("done"))
        }
    }

    @Test
    fun aSecondTapDoesNothing() {
        val content = content()
        assertTrue(WidgetFile.tick(content, day, "task 1"))
        assertFalse(WidgetFile.tick(content, day, "task 1"))
        assertFalse(WidgetFile.tick(content, "2026-03-12", "habit 1"))
    }

    @Test
    fun aDayThatIsNotInTheFileIsUnknown() {
        assertEquals("Wed, Mar 11", WidgetFile.day(content(), day)?.getString("title"))
        assertNull(WidgetFile.day(content(), "2026-03-20"))
        assertNull(WidgetFile.day(null, day))
        assertNull(WidgetFile.day(JSONObject(), day))
    }

    @Test
    fun onlyWholeLinesAreShown() {
        assertEquals(1, WidgetFile.fitting(5, 40, 1f))
        assertEquals(3, WidgetFile.fitting(5, 170, 1f))
        assertEquals(2, WidgetFile.fitting(5, 170, 1.5f))
        assertEquals(3, WidgetFile.fitting(5, 170, 0.8f))
        assertEquals(5, WidgetFile.fitting(5, 900, 1f))
        assertEquals(8, WidgetFile.fitting(20, 900, 1f))
        assertEquals(0, WidgetFile.fitting(0, 900, 1f))
        assertEquals(2, WidgetFile.fitting(5, 170, 1f, rowHeight = 46))
    }
}
