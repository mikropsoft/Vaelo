package com.vaelo.app

import android.app.Application
import android.os.FileObserver

/**
 * Redraws the widgets and sets the alarm of the focus timer whenever Dart has
 * put a new file in place. A button on a reminder does that without any window,
 * so nobody else could pass it on. Also makes sure that the daily care is planned.
 */
class VaeloApplication : Application() {
    private lateinit var observer: FileObserver

    override fun onCreate() {
        super.onCreate()
        @Suppress("DEPRECATION")
        observer = object : FileObserver(filesDir.path, MOVED_TO) {
            override fun onEvent(event: Int, path: String?) {
                when (path) {
                    WidgetFile.NAME -> VaeloWidget.redrawAll(this@VaeloApplication)
                    FocusAlarm.FILE -> FocusAlarm.set(this@VaeloApplication)
                }
            }
        }
        observer.startWatching()
        DailyCare.plan(this)
    }
}
