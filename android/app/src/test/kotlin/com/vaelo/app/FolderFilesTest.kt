package com.vaelo.app

import android.content.ContentProvider
import android.content.ContentValues
import android.content.Context
import android.content.pm.ProviderInfo
import android.database.Cursor
import android.database.MatrixCursor
import android.net.Uri
import android.os.Bundle
import android.os.CancellationSignal
import android.os.ParcelFileDescriptor
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import android.provider.DocumentsProvider
import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import java.io.File
import java.io.IOException

/** How backups are written into a folder that another app looks after. */
@RunWith(RobolectricTestRunner::class)
class FolderFilesTest {
    private val app = RuntimeEnvironment.getApplication()
    private val folder: Uri = DocumentsContract.buildTreeDocumentUri(AUTHORITY, ROOT)
    private val files = FolderFiles(app.contentResolver)

    @Before
    fun open() {
        Room.home = File(app.cacheDir, "room").apply { deleteRecursively(); mkdirs() }
        Room.renames = true
        Room.full = false
        Room.forgetful = false
        val info = ProviderInfo().apply {
            authority = AUTHORITY
            exported = true
            grantUriPermissions = true
            readPermission = android.Manifest.permission.MANAGE_DOCUMENTS
            writePermission = android.Manifest.permission.MANAGE_DOCUMENTS
        }
        Robolectric.buildContentProvider(Door::class.java).create(info)
    }

    private fun draft(name: String) = files.Draft(folder, name, "application/json")

    private fun write(name: String, text: String) = draft(name).run {
        text.chunked(4).forEach { append(it.toByteArray()) }
        finish()
    }

    private fun content() =
        Room.home.listFiles()!!.associate { it.name to it.readText() }

    @Test
    fun aFileIsWrittenReplacedAndDeleted() {
        assertEquals("Backups", files.nameOf(folder))
        write("a.json", "first")
        write("b.json", "other")
        write("a.json", "second")
        assertEquals(mapOf("a.json" to "second", "b.json" to "other"), content())
        assertEquals(setOf("a.json", "b.json"), files.names(folder).toSet())
        files.delete(folder, "b.json")
        assertEquals(listOf("a.json"), files.names(folder))
    }

    @Test
    fun aFailureLeavesTheOldFileAlone() {
        write("a.json", "good")
        Room.full = true
        assertThrows(IOException::class.java) { write("a.json", "never complete") }
        assertEquals(mapOf("a.json" to "good"), content())
    }

    @Test
    fun aCardThatLosesWhatItTookIsNoticed() {
        write("a.json", "good")
        Room.forgetful = true
        assertThrows(IOException::class.java) { write("a.json", "changed") }
        assertEquals(mapOf("a.json" to "good"), content())
    }

    @Test
    fun halfAFileNeverTakesThePlaceOfAWholeOne() {
        write("a.json", "good")
        val half = draft("a.json")
        half.append("ha".toByteArray())
        assertEquals("good", content()["a.json"])
        half.cancel()
        assertEquals(mapOf("a.json" to "good"), content())
    }

    @Test
    fun whatAnEarlierTryHasLeftIsClearedAway() {
        File(Room.home, "a.json.part").writeText("ha")
        write("a.json", "whole")
        assertEquals(mapOf("a.json" to "whole"), content())
    }

    @Test
    fun aPlaceThatCannotRenameWorksAsWell() {
        Room.renames = false
        write("a.json", "first")
        write("a.json", "second")
        assertEquals(mapOf("a.json" to "second"), content())
    }

    /** Robolectric asks in the way of old, which [Room] would refuse. */
    class Door : ContentProvider() {
        private val room = Room()

        override fun attachInfo(context: Context, info: ProviderInfo) {
            super.attachInfo(context, info)
            room.attachInfo(context, info)
        }

        override fun onCreate() = true

        override fun query(
            uri: Uri,
            projection: Array<String>?,
            selection: String?,
            selectionArgs: Array<String>?,
            sortOrder: String?,
        ): Cursor? = room.query(uri, projection, null, null)

        override fun call(method: String, arg: String?, extras: Bundle?): Bundle? =
            room.call(method, arg, extras)

        override fun openFile(uri: Uri, mode: String): ParcelFileDescriptor? =
            room.openFile(uri, mode)

        override fun getType(uri: Uri): String? = room.getType(uri)

        override fun insert(uri: Uri, values: ContentValues?): Uri? = null

        override fun update(
            uri: Uri,
            values: ContentValues?,
            selection: String?,
            selectionArgs: Array<String>?,
        ) = 0

        override fun delete(uri: Uri, selection: String?, selectionArgs: Array<String>?) = 0
    }

    /** A folder as the files app of a phone would offer it. */
    class Room : DocumentsProvider() {
        override fun onCreate() = true

        override fun queryRoots(projection: Array<String>?): Cursor = MatrixCursor(arrayOf())

        private fun rows(names: List<String>): Cursor {
            val columns = arrayOf(Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME)
            return MatrixCursor(columns).apply {
                for (name in names) addRow(arrayOf(name, if (name == ROOT) "Backups" else name))
            }
        }

        override fun queryDocument(id: String, projection: Array<String>?): Cursor =
            MatrixCursor(projection ?: arrayOf(Document.COLUMN_DISPLAY_NAME)).apply {
                addRow(arrayOf(if (id == ROOT) "Backups" else id))
            }

        override fun queryChildDocuments(
            parent: String,
            projection: Array<String>?,
            order: String?,
        ): Cursor = rows(home.list()!!.toList())

        override fun isChildDocument(parent: String, id: String) = true

        override fun createDocument(parent: String, mimeType: String, name: String): String {
            File(home, name).createNewFile()
            return name
        }

        override fun deleteDocument(id: String) {
            File(home, id).delete()
        }

        override fun renameDocument(id: String, name: String): String {
            if (!renames) throw UnsupportedOperationException("Rename not supported")
            File(home, id).renameTo(File(home, name))
            return name
        }

        override fun openDocument(
            id: String,
            mode: String,
            signal: CancellationSignal?,
        ): ParcelFileDescriptor {
            if (full) throw java.io.FileNotFoundException("No space left")
            if (forgetful && mode == "r") File(home, id).writeText("chang")
            return ParcelFileDescriptor.open(
                File(home, id),
                ParcelFileDescriptor.parseMode(mode),
            )
        }

        companion object {
            lateinit var home: File
            var renames = true
            var full = false
            var forgetful = false
        }
    }

    private companion object {
        const val AUTHORITY = "com.vaelo.test.documents"
        const val ROOT = "root"
    }
}
