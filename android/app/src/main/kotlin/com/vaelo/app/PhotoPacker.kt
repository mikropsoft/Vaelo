package com.vaelo.app

import android.content.ContentResolver
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.ImageDecoder
import android.graphics.Matrix
import android.media.ExifInterface
import android.net.Uri
import android.os.Build
import java.io.ByteArrayOutputStream
import java.io.IOException
import kotlin.math.max
import kotlin.math.roundToInt

/**
 * Makes photos smaller before the app gets them, which also leaves out where
 * and when they were taken.
 */
class PhotoPacker(private val resolver: ContentResolver) {
    fun pack(photo: Uri): Map<String, Any> {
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
