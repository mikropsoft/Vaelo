package com.vaelo.app

import android.app.Activity
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.ImageDecoder
import android.graphics.Matrix
import android.media.ExifInterface
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.IOException
import java.util.concurrent.Executors
import kotlin.math.max
import kotlin.math.roundToInt

/**
 * Answers lib/core/files/photo_store.dart. Android shows the photos itself and
 * hands over only the chosen ones, so the app needs no permission. They are
 * made smaller here, which also leaves out where and when they were taken.
 */
class PhotoPicker(private val activity: Activity, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "vaelo/photos")
    private val worker = Executors.newSingleThreadExecutor()
    private var picking: MethodChannel.Result? = null
    private var most = 1

    init {
        channel.setMethodCallHandler { call, result ->
            if (call.method != "pick") return@setMethodCallHandler result.notImplemented()
            pick(call.arguments as Int, result)
        }
    }

    fun close() {
        channel.setMethodCallHandler(null)
        worker.shutdown()
    }

    private fun pick(most: Int, result: MethodChannel.Result) {
        picking?.success(emptyList<Any>())
        picking = result
        this.most = most
        try {
            @Suppress("DEPRECATION")
            activity.startActivityForResult(question(most), REQUEST)
        } catch (error: Exception) {
            picking = null
            result.error("photos", error.toString(), null)
        }
    }

    private fun question(most: Int): Intent =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            Intent(MediaStore.ACTION_PICK_IMAGES).setType("image/*").apply {
                // Android does not accept 1 here.
                val limit = minOf(most, MediaStore.getPickImagesMaxLimit())
                if (limit > 1) putExtra(MediaStore.EXTRA_PICK_IMAGES_MAX, limit)
            }
        } else {
            Intent(Intent.ACTION_GET_CONTENT)
                .setType("image/*")
                .addCategory(Intent.CATEGORY_OPENABLE)
                .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, most > 1)
        }

    /** Returns whether the answer was meant for this. */
    fun onPicked(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST) return false
        val result = picking ?: return true
        picking = null
        val photos = if (resultCode == Activity.RESULT_OK) chosen(data).take(most) else emptyList()
        worker.execute {
            try {
                val answer = photos.map(::pack)
                activity.runOnUiThread { result.success(answer) }
            } catch (error: Throwable) {
                // A huge picture may also need more memory than there is.
                activity.runOnUiThread { result.error("photos", error.toString(), null) }
            }
        }
        return true
    }

    private fun chosen(data: Intent?): List<Uri> {
        val several = data?.clipData ?: return listOfNotNull(data?.data)
        return (0 until several.itemCount).mapNotNull { several.getItemAt(it).uri }
    }

    private fun pack(photo: Uri): Map<String, Any> {
        val picture = read(photo)
        try {
            val content = ByteArrayOutputStream()
            @Suppress("DEPRECATION")
            val format = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                Bitmap.CompressFormat.WEBP_LOSSY
            } else {
                Bitmap.CompressFormat.WEBP
            }
            if (!picture.compress(format, QUALITY, content)) throw IOException("Not a picture")
            return mapOf(
                "content" to content.toByteArray(),
                "width" to picture.width,
                "height" to picture.height,
            )
        } finally {
            picture.recycle()
        }
    }

    private fun read(photo: Uri): Bitmap {
        val resolver = activity.contentResolver
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            return ImageDecoder.decodeBitmap(ImageDecoder.createSource(resolver, photo)) {
                    decoder, info, _ ->
                val (width, height) = fit(info.size.width, info.size.height)
                decoder.setTargetSize(width, height)
                decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
            }
        }
        fun open() = resolver.openInputStream(photo) ?: throw IOException("The photo is gone")
        val size = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        open().use { BitmapFactory.decodeStream(it, null, size) }
        val (width, height) = fit(size.outWidth, size.outHeight)
        val options = BitmapFactory.Options().apply {
            inSampleSize = max(1, Integer.highestOneBit(size.outWidth / max(1, width)))
        }
        val raw = open().use { BitmapFactory.decodeStream(it, null, options) }
            ?: throw IOException("Not a picture")
        // Phones store photos the way they were held, and note which side is up.
        val turn = runCatching {
            open().use {
                when (ExifInterface(it).getAttributeInt(ExifInterface.TAG_ORIENTATION, 0)) {
                    ExifInterface.ORIENTATION_ROTATE_90 -> 90f
                    ExifInterface.ORIENTATION_ROTATE_180 -> 180f
                    ExifInterface.ORIENTATION_ROTATE_270 -> 270f
                    else -> 0f
                }
            }
        }.getOrDefault(0f)
        val change = Matrix().apply {
            postScale(width.toFloat() / raw.width, height.toFloat() / raw.height)
            postRotate(turn)
        }
        return Bitmap.createBitmap(raw, 0, 0, raw.width, raw.height, change, true)
            .also { if (it !== raw) raw.recycle() }
    }

    companion object {
        private const val REQUEST = 7303
        private const val QUALITY = 82

        /** Enough to fill the screen of a phone, also when held sideways. */
        const val LONGEST = 1600

        /** The size of a picture whose longer side is at most [LONGEST]. */
        fun fit(width: Int, height: Int): Pair<Int, Int> {
            if (width <= 0 || height <= 0) throw IOException("Not a picture")
            val longer = max(width, height)
            if (longer <= LONGEST) return width to height
            val scale = LONGEST.toDouble() / longer
            return max(1, (width * scale).roundToInt()) to max(1, (height * scale).roundToInt())
        }
    }
}
