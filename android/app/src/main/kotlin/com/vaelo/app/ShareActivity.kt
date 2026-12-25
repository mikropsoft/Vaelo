package com.vaelo.app

import android.app.Activity
import android.content.Intent
import android.os.Bundle

/**
 * Hands shared text to the app. Other apps open this inside their own task,
 * where a second copy of the app must not start.
 */
class ShareActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val text = intent.getCharSequenceExtra(Intent.EXTRA_TEXT)?.toString().orEmpty()
        val subject = intent.getStringExtra(Intent.EXTRA_SUBJECT).orEmpty().trim()
        val whole = if (subject.isEmpty() || text.startsWith(subject)) text else "$subject\n$text"
        if (whole.isNotBlank()) startActivity(MainActivity.shareIntent(this, whole.take(MOST)))
        finish()
    }

    private companion object {
        const val MOST = 50_000
    }
}
