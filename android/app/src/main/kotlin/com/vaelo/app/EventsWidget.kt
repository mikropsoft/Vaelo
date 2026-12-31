package com.vaelo.app

import org.json.JSONObject

/** The next events of the calendar. */
class EventsWidget : ListWidget() {
    override val name = "events"
    override val entry = "/calendar"

    override fun part(day: JSONObject): JSONObject? = day.optJSONObject("events")
}
