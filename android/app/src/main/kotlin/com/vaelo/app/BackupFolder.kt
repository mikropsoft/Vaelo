package com.vaelo.app

import android.app.Activity
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream
import java.security.MessageDigest
import java.util.concurrent.Executors

/**
 * Answers lib/core/files/folder_store.dart: a folder that the user has chosen
 * once and that Vaelo may use from then on. Android asks for no permission.
 *
 * Choosing one needs a window, everything else works without.
 */
class BackupFolder(private val context: Context, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "vaelo/folder")
    private val worker = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private val files = FolderFiles(context.contentResolver)
    private var picking: MethodChannel.Result? = null

    /** Only for the worker. */
    private var draft: FolderFiles.Draft? = null

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "pick" -> pick(result)
                "begin" -> work(result) {
                    draft?.cancel()
                    draft = files.Draft(
                        folderOf(call),
                        call.argument<String>("name")!!,
                        call.argument<String>("mimeType")!!,
                    )
                    null
                }
                "append" -> work(result) {
                    draft!!.append(call.arguments as ByteArray)
                    null
                }
                "finish" -> work(result) {
                    draft.also { draft = null }!!.finish()
                    null
                }
                "cancel" -> work(result) {
                    draft?.cancel()
                    draft = null
                    null
                }
                "names" -> work(result) { files.names(folderOf(call)) }
                "delete" -> work(result) {
                    files.delete(folderOf(call), call.argument<String>("name")!!)
                }
                "release" -> work(result) {
                    context.contentResolver.releasePersistableUriPermission(folderOf(call), ACCESS)
                    null
                }
                else -> result.notImplemented()
            }
        }
    }

    fun close() {
        channel.setMethodCallHandler(null)
        worker.execute { draft?.cancel() }
        worker.shutdown()
    }

    private fun folderOf(call: MethodCall): Uri = Uri.parse(call.argument<String>("folder"))

    /** Folders may be slow, for example on a memory card. */
    private fun work(result: MethodChannel.Result, action: () -> Any?) = worker.execute {
        try {
            val answer = action()
            main.post { result.success(answer) }
        } catch (error: Exception) {
            main.post { result.error("folder", error.toString(), null) }
        }
    }

    private fun pick(result: MethodChannel.Result) {
        picking?.success(null)
        picking = result
        try {
            @Suppress("DEPRECATION")
            (context as Activity).startActivityForResult(
                Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
                    .addFlags(ACCESS or Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION),
                REQUEST,
            )
        } catch (error: Exception) {
            picking = null
            result.error("folder", error.toString(), null)
        }
    }

    /** Returns whether the answer was meant for this. */
    fun onPicked(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST) return false
        val result = picking ?: return true
        picking = null
        val folder = data?.data
        if (resultCode != Activity.RESULT_OK || folder == null) {
            result.success(null)
            return true
        }
        work(result) {
            context.contentResolver.takePersistableUriPermission(folder, ACCESS)
            mapOf("folder" to folder.toString(), "name" to files.nameOf(folder))
        }
        return true
    }

    private companion object {
        const val REQUEST = 7302
        const val ACCESS =
            Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
    }
}

/** Reads and changes the files in a folder that another app looks after. */
class FolderFiles(private val resolver: ContentResolver) {
    fun nameOf(folder: Uri): String =
        resolver.query(root(folder), arrayOf(Document.COLUMN_DISPLAY_NAME), null, null, null)
            ?.use { if (it.moveToFirst()) it.getString(0) else null }
            .orEmpty()

    fun names(folder: Uri): List<String> = documents(folder).keys.toList()

    fun delete(folder: Uri, name: String): Any? {
        documents(folder)[name]?.let { DocumentsContract.deleteDocument(resolver, it) }
        return null
    }

    /**
     * A file on its way into [folder]. Half a backup would look like a whole
     * one, and could take the place of a good one. So it has another name until
     * all of it is there. It comes in slices, as a phone may not have the
     * memory for all of it at once.
     */
    inner class Draft(
        private val folder: Uri,
        private val name: String,
        private val mimeType: String,
    ) {
        private val file: Uri
        private val stream: OutputStream
        private val written = MessageDigest.getInstance(DIGEST)

        init {
            delete(folder, name + UNFINISHED)
            file = create(folder, "application/octet-stream", name + UNFINISHED)
            stream = orDrop(file) { open(file) }
        }

        fun append(content: ByteArray) {
            stream.write(content)
            written.update(content)
        }

        fun cancel() {
            runCatching { stream.close() }
            drop(file)
        }

        fun finish() = orDrop(file) {
            stream.close()
            val expected = written.digest()
            compare(file, expected)
            delete(folder, name)
            if (rename(file, name)) return@orDrop
            val copy = create(folder, mimeType, name)
            orDrop(copy) {
                read(file).use { from -> open(copy).use { from.copyTo(it) } }
                compare(copy, expected)
            }
            DocumentsContract.deleteDocument(resolver, file)
        }
    }

    /** Cards that wear out and folders in a network may lose what they took. */
    private fun compare(file: Uri, expected: ByteArray) {
        val found = MessageDigest.getInstance(DIGEST)
        read(file).use {
            val part = ByteArray(PART)
            while (true) {
                val size = it.read(part)
                if (size < 0) break
                found.update(part, 0, size)
            }
        }
        if (!found.digest().contentEquals(expected)) {
            throw IOException("The file is not what was written")
        }
    }

    private fun drop(file: Uri) {
        runCatching { DocumentsContract.deleteDocument(resolver, file) }
    }

    private fun <T> orDrop(file: Uri, action: () -> T): T = try {
        action()
    } catch (error: Exception) {
        drop(file)
        throw error
    }

    /** Not every place for files is able to do this. */
    private fun rename(file: Uri, name: String): Boolean =
        runCatching { DocumentsContract.renameDocument(resolver, file, name) }.isSuccess

    private fun create(folder: Uri, mimeType: String, name: String): Uri =
        DocumentsContract.createDocument(resolver, root(folder), mimeType, name)
            ?: throw IOException("The folder takes no files")

    private fun open(file: Uri): OutputStream = resolver.openOutputStream(file, "wt")
        ?: throw IOException("The file cannot be written")

    private fun read(file: Uri): InputStream = resolver.openInputStream(file)
        ?: throw IOException("The file cannot be read")

    private fun root(folder: Uri): Uri = DocumentsContract.buildDocumentUriUsingTree(
        folder,
        DocumentsContract.getTreeDocumentId(folder),
    )

    /** The files in [folder] by name. */
    private fun documents(folder: Uri): Map<String, Uri> {
        val children = DocumentsContract.buildChildDocumentsUriUsingTree(
            folder,
            DocumentsContract.getTreeDocumentId(folder),
        )
        val columns = arrayOf(Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME)
        val rows = resolver.query(children, columns, null, null, null)
            ?: throw IOException("The folder does not answer")
        return rows.use {
            buildMap {
                while (it.moveToNext()) {
                    val name = it.getString(1) ?: continue
                    put(name, DocumentsContract.buildDocumentUriUsingTree(folder, it.getString(0)))
                }
            }
        }
    }

    private companion object {
        const val UNFINISHED = ".part"
        const val DIGEST = "SHA-256"
        const val PART = 64 * 1024
    }
}
