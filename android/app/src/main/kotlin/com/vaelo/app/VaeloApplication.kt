package com.vaelo.app

import android.app.Application
import android.os.FileObserver

/**
 * Redraws the widgets whenever Dart has put a new file in place. A button on a
 * reminder does that without any window, so nobody else could pass it on.
 */
class VaeloApplication : Application() {
    private lateinit var observer: FileObserver

    override fun onCreate() {
        super.onCreate()
        @Suppress("DEPRECATION")
        observer = object : FileObserver(filesDir.path, MOVED_TO) {
            override fun onEvent(event: Int, path: String?) {
                if (path == TodayWidget.FILE) TodayWidget.redrawAll(this@VaeloApplication)
            }
        }
        observer.startWatching()
    }
}
