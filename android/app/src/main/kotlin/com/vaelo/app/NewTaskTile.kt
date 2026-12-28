package com.vaelo.app

import android.annotation.SuppressLint
import android.os.Build
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService

/** A button in the quick settings of the phone that starts a new task. */
class NewTaskTile : TileService() {
    override fun onStartListening() {
        // It is never "on", which is how Android shows a tile by default.
        qsTile?.apply { state = Tile.STATE_INACTIVE }?.updateTile()
    }

    override fun onClick() = if (isLocked) unlockAndRun(::open) else open()

    @SuppressLint("StartActivityAndCollapseDeprecated")
    @Suppress("DEPRECATION")
    private fun open() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startActivityAndCollapse(VaeloWidget.open(this, "task"))
        } else {
            startActivityAndCollapse(MainActivity.openIntent(this, "task"))
        }
    }
}
