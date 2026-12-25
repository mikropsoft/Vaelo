package com.vaelo.app

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.IOException
import java.util.concurrent.Executors

/**
 * Answers lib/core/files/folder_store.dart: a folder that the user has chosen
 * once and that Vaelo may use from then on. Android asks for no permission.
 */
class BackupFolder(private val activity: Activity, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "vaelo/folder")
    private val worker = Executors.newSingleThreadExecutor()
    private var picking: MethodChannel.Result? = null

    private val resolver get() = activity.contentResolver

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "pick" -> pick(result)
                "write" -> work(result) {
                    write(
                        folderOf(call),
                        call.argument<String>("name")!!,
                        call.argument<String>("mimeType")!!,
                        call.argument<ByteArray>("content")!!,
                    )
                }
                "names" -> work(result) { documents(folderOf(call)).keys.toList() }
                "delete" -> work(result) {
                    documents(folderOf(call))[call.argument<String>("name")]
                        ?.let { DocumentsContract.deleteDocument(resolver, it) }
                    null
                }
                "release" -> work(result) {
                    resolver.releasePersistableUriPermission(folderOf(call), ACCESS)
                    null
                }
                else -> result.notImplemented()
            }
        }
    }

    fun close() {
        channel.setMethodCallHandler(null)
        worker.shutdown()
    }

    private fun folderOf(call: MethodCall): Uri = Uri.parse(call.argument<String>("folder"))

    /** Folders may be slow, for example on a memory card. */
    private fun work(result: MethodChannel.Result, action: () -> Any?) = worker.execute {
        try {
            val answer = action()
            activity.runOnUiThread { result.success(answer) }
        } catch (error: Exception) {
            activity.runOnUiThread { result.error("folder", error.toString(), null) }
        }
    }

    private fun pick(result: MethodChannel.Result) {
        picking?.success(null)
        picking = result
        try {
            @Suppress("DEPRECATION")
            activity.startActivityForResult(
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
            resolver.takePersistableUriPermission(folder, ACCESS)
            mapOf("folder" to folder.toString(), "name" to nameOf(folder))
        }
        return true
    }

    private fun root(folder: Uri): Uri = DocumentsContract.buildDocumentUriUsingTree(
        folder,
        DocumentsContract.getTreeDocumentId(folder),
    )

    private fun nameOf(folder: Uri): String =
        resolver.query(root(folder), arrayOf(Document.COLUMN_DISPLAY_NAME), null, null, null)
            ?.use { if (it.moveToFirst()) it.getString(0) else null }
            .orEmpty()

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

    private fun write(folder: Uri, name: String, mimeType: String, content: ByteArray): Any? {
        val old = documents(folder)[name]
        val file = old
            ?: DocumentsContract.createDocument(resolver, root(folder), mimeType, name)
            ?: throw IOException("The folder takes no files")
        try {
            val stream = resolver.openOutputStream(file, "wt")
                ?: throw IOException("The file cannot be written")
            stream.use { it.write(content) }
        } catch (error: Exception) {
            // Half a backup would look like a whole one.
            if (old == null) runCatching { DocumentsContract.deleteDocument(resolver, file) }
            throw error
        }
        return null
    }

    private companion object {
        const val REQUEST = 7302
        const val ACCESS =
            Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
    }
}
