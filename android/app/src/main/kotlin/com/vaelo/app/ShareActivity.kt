package com.vaelo.app

import android.app.Activity
import android.os.Bundle

/**
 * Hands shared texts, photos and files to the app. Other apps open this inside
 * their own task, where a second copy of the app must not start.
 */
class ShareActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val files = Incoming.filesIn(intent)
        val text = Incoming.textIn(intent)
        if (files.isNotEmpty()) {
            val type = intent.type ?: contentResolver.getType(files.first())
            startActivity(MainActivity.filesIntent(this, files, type))
        } else if (text.isNotBlank()) {
            startActivity(MainActivity.shareIntent(this, text))
        }
        finish()
    }
}
