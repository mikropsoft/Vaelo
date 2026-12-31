package com.vaelo.app

import android.content.ClipData
import android.content.Intent
import android.net.Uri
import android.os.Looper
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import java.io.File

/** What other apps hand over, and what they must not get at. */
@RunWith(RobolectricTestRunner::class)
class IncomingTest {
    private val app = RuntimeEnvironment.getApplication()
    private val told = mutableListOf<Map<String, Any>>()
    private val incoming = Incoming(app) { told += it }
    private val offered = Uri.parse("content://other.app/file/1")

    private fun until(done: () -> Boolean) {
        for (i in 1..200) {
            shadowOf(Looper.getMainLooper()).idle()
            if (done()) return
            Thread.sleep(10)
        }
        assertTrue("it never came", done())
    }

    @Test
    fun aFileIsCopiedForTheAppAndWaitsUntilItListens() {
        shadowOf(app.contentResolver).registerInputStream(offered, "words".byteInputStream())
        incoming.receive(MainActivity.filesIntent(app, listOf(offered), "text/csv"))
        until { File(app.cacheDir, "incoming").list().orEmpty().isNotEmpty() }
        assertEquals(emptyList<Any>(), told)
        incoming.listen()
        until { told.isNotEmpty() }
        assertEquals("words", File(told.single()["file"] as String).readText())
    }

    @Test
    fun whatCannotBeReadIsTold() {
        incoming.listen()
        val gone = Uri.parse("content://nobody.there/1")
        incoming.receive(MainActivity.filesIntent(app, listOf(gone), "text/csv"))
        until { told.isNotEmpty() }
        assertEquals(setOf("failed"), told.single().keys)
    }

    @Test
    fun onlyFilesThatAnotherAppOffersAreRead() {
        val view = Intent(Intent.ACTION_VIEW)
        assertEquals(listOf(offered), Incoming.filesIn(view.setData(offered)))
        val ours = listOf(
            "file:///data/data/com.vaelo.app/files/vaelo.db",
            "content://com.vaelo.app.files/x",
            "content://0@com.vaelo.app.files/x",
        )
        for (own in ours) {
            assertEquals(emptyList<Uri>(), Incoming.filesIn(view.setData(Uri.parse(own))))
        }
        val several = Intent(Intent.ACTION_SEND_MULTIPLE).apply {
            clipData = ClipData.newRawUri(null, offered).apply { addItem(ClipData.Item(offered)) }
        }
        assertEquals(2, Incoming.filesIn(several).size)
    }

    @Test
    fun aSharedTextKeepsItsSubjectAndFilesKeepTheirType() {
        val share = Intent(Intent.ACTION_SEND)
            .setType("text/plain")
            .putExtra(Intent.EXTRA_SUBJECT, "Recipe")
            .putExtra(Intent.EXTRA_TEXT, "Flour")
        Robolectric.buildActivity(ShareActivity::class.java, share).create()
        val text = shadowOf(app).nextStartedActivity
        assertEquals("Recipe\nFlour", text.getStringExtra(Incoming.TEXT))

        val photo = Intent(Intent.ACTION_SEND)
            .setType("image/jpeg")
            .putExtra(Intent.EXTRA_STREAM, offered)
        Robolectric.buildActivity(ShareActivity::class.java, photo).create()
        val files = shadowOf(app).nextStartedActivity
        assertEquals("image/jpeg", files.type)
        assertEquals(offered, files.clipData!!.getItemAt(0).uri)
        assertTrue(files.flags and Intent.FLAG_GRANT_READ_URI_PERMISSION != 0)
    }
}
