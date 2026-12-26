package com.vaelo.app

import org.json.JSONObject

/** The habits of today, to be ticked off on the home screen. */
class HabitsWidget : ListWidget() {
    override val name = "habits"
    override val entry = "habits"

    override fun part(day: JSONObject): JSONObject? = day.optJSONObject("habits")
}
