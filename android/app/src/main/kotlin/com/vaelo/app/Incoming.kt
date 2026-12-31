package com.vaelo.app

import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import java.io.File
import java.io.IOException
import java.util.UUID
import java.util.concurrent.Executors

/**
 * What another app hands over: a text, photos or a file. Reading it may take a
 * while, and the app may not listen yet, so the answer waits until both are
 * ready.
 */
class Incoming(private val context: Context, private val tell: (Map<String, Any>) -> Unit) {
    private val worker = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private val waiting = ArrayDeque<Map<String, Any>>()
    private var listening = false

    fun receive(intent: Intent) {
        intent.getStringExtra(TEXT)?.let { deliver(mapOf("text" to it)) }
        val files = filesIn(intent)
        if (files.isEmpty()) return
        val photos = intent.type.orEmpty().startsWith("image/")
        worker.execute {
            val content = try {
                if (photos) photosFrom(files) else mapOf("file" to copy(files.first()).path)
            } catch (error: Throwable) {
                // A huge picture may also need more memory than there is.
                mapOf("failed" to error.toString())
            }
            main.post { deliver(content) }
        }
    }

    private fun photosFrom(files: List<Uri>): Map<String, Any> {
        val packer = PhotoPacker(context.contentResolver)
        return mapOf("photos" to files.take(MOST_PHOTOS).map(packer::pack))
    }

    private fun deliver(content: Map<String, Any>) {
        if (listening) tell(content) else waiting.add(content)
    }

    /** From now on everything is told right away. */
    fun listen() {
        listening = true
        while (waiting.isNotEmpty()) tell(waiting.removeFirst())
    }

    fun close() {
        listening = false
        worker.shutdown()
    }

    /** Dart reads files by their path, and deletes this one once it has. */
    private fun copy(file: Uri): File {
        val folder = File(context.cacheDir, "incoming").apply {
            deleteRecursively()
            if (!mkdirs()) throw IOException("No place for the file")
        }
        val copy = File(folder, UUID.randomUUID().toString())
        val source = context.contentResolver.openInputStream(file)
            ?: throw IOException("The file is gone")
        source.use { from ->
            copy.outputStream().use { to ->
                val part = ByteArray(PART)
                var size = 0L
                while (true) {
                    val read = from.read(part)
                    if (read < 0) break
                    size += read
                    if (size > MOST_BYTES) {
                        copy.delete()
                        throw IOException("The file is too large")
                    }
                    to.write(part, 0, read)
                }
            }
        }
        return copy
    }

    companion object {
        const val TEXT = "com.vaelo.app.TEXT"
        const val MOST_TEXT = 50_000
        const val MOST_PHOTOS = 20
        private const val PART = 64 * 1024

        /** The same as mostFileBytes in file_store.dart. */
        private const val MOST_BYTES = 512L * 1024 * 1024

        /**
         * The files [intent] is about. Only those that another app offers: a
         * path of its own choice could lead into the files of this app.
         */
        fun filesIn(intent: Intent): List<Uri> {
            val clip = intent.clipData
            val found = if (clip != null && clip.itemCount > 0) {
                (0 until clip.itemCount).mapNotNull { clip.getItemAt(it).uri }
            } else {
                @Suppress("DEPRECATION")
                val stream = when (intent.action) {
                    Intent.ACTION_SEND -> listOfNotNull(intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM))
                    Intent.ACTION_SEND_MULTIPLE ->
                        intent.getParcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM).orEmpty()
                    else -> emptyList()
                }
                stream.ifEmpty { listOfNotNull(intent.data) }
            }
            return found.filter {
                // Android also takes the number of a user in front of the name.
                val owner = it.authority.orEmpty().substringAfterLast('@')
                it.scheme == ContentResolver.SCHEME_CONTENT && !owner.startsWith("com.vaelo.app")
            }
        }

        /** The text [intent] shares, with its subject on top. */
        fun textIn(intent: Intent): String {
            val text = intent.getCharSequenceExtra(Intent.EXTRA_TEXT)?.toString().orEmpty()
            val subject = intent.getStringExtra(Intent.EXTRA_SUBJECT).orEmpty().trim()
            val whole =
                if (subject.isEmpty() || text.startsWith(subject)) text else "$subject\n$text"
            return whole.take(MOST_TEXT)
        }
    }
}
