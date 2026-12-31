package com.vaelo.app

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

/**
 * Answers lib/core/files/photo_store.dart. Android shows the photos itself and
 * hands over only the chosen ones, so the app needs no permission.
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
                val answer = photos.map(PhotoPacker(activity.contentResolver)::pack)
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

    private companion object {
        const val REQUEST = 7303
    }
}
