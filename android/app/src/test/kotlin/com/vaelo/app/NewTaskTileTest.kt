package com.vaelo.app

import android.app.PendingIntent
import android.content.ComponentName
import android.content.Intent
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.util.ReflectionHelpers
import java.lang.reflect.Proxy

/** The button in the quick settings of the phone. */
@RunWith(RobolectricTestRunner::class)
class NewTaskTileTest {
    private val app = RuntimeEnvironment.getApplication()
    private val tile = Robolectric.setupService(NewTaskTile::class.java)

    /** What the tile asked Android to open. */
    private val opened = mutableListOf<String?>()

    @Before
    fun listen() {
        val android = Class.forName("android.service.quicksettings.IQSService")
        val ears = Proxy.newProxyInstance(android.classLoader, arrayOf(android)) { _, method, args ->
            if (method.name == "startActivity") {
                opened += shadowOf(args.last() as PendingIntent).savedIntent.action
            }
            null
        }
        ReflectionHelpers.setField(TileService::class.java, tile, "mService", ears)
    }

    @Test
    fun androidFindsIt() {
        val services = app.packageManager
            .queryIntentServices(Intent(TileService.ACTION_QS_TILE), 0)
            .map { ComponentName(it.serviceInfo.packageName, it.serviceInfo.name) }
        assertEquals(listOf(ComponentName(app, NewTaskTile::class.java)), services)
    }

    @Test
    fun itIsNeverOn() {
        tile.onStartListening()
        assertEquals(Tile.STATE_INACTIVE, tile.qsTile.state)
    }

    @Test
    fun aTapStartsANewTask() {
        tile.onClick()
        assertEquals(listOf("com.vaelo.app.OPEN_task"), opened)
    }

    @Test
    fun aLockedPhoneIsUnlockedFirst() {
        shadowOf(tile).setLocked(true)
        tile.onClick()
        assertFalse("the way in leads through the lock", tile.isLocked)
        assertEquals(listOf("com.vaelo.app.OPEN_task"), opened)
    }
}
