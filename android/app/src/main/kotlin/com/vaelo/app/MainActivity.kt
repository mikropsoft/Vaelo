package com.vaelo.app

import android.app.KeyguardManager
import android.content.ClipData
import android.content.Context
import android.content.Intent
import android.content.pm.ShortcutInfo
import android.content.pm.ShortcutManager
import android.graphics.drawable.Icon
import android.hardware.biometrics.BiometricManager.Authenticators
import android.hardware.biometrics.BiometricPrompt
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.CancellationSignal
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/** Answers lib/core/system/system_bridge.dart. */
class MainActivity : FlutterActivity() {
    private var channel: MethodChannel? = null
    private var folder: BackupFolder? = null
    private var photos: PhotoPicker? = null
    private var printer: PaperPrinter? = null
    private var entry: String? = null
    private var incoming: Incoming? = null
    private var unlocking: MethodChannel.Result? = null

    private val preferences
        get() = getSharedPreferences("vaelo_window", Context.MODE_PRIVATE)

    override fun onCreate(savedInstanceState: Bundle?) {
        val fromHistory = intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
        if (savedInstanceState == null && !fromHistory) {
            entry = intent.getStringExtra(ENTRY)
        }
        super.onCreate(savedInstanceState)
        if (savedInstanceState == null && !fromHistory) incoming?.receive(intent)
        applyHidden(preferences.getBoolean(HIDDEN, false))
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        intent.getStringExtra(ENTRY)?.let { channel?.invokeMethod("open", it) }
        incoming?.receive(intent)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        folder = BackupFolder(this, messenger)
        photos = PhotoPicker(this, messenger)
        printer = PaperPrinter(this, messenger)
        incoming = Incoming(this) { channel?.invokeMethod("share", it) }
        channel = MethodChannel(messenger, "vaelo/system").apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    "takeEntry" -> result.success(entry.also { entry = null })
                    "takeShared" -> {
                        result.success(null)
                        incoming?.listen()
                    }
                    "keepAwake" -> {
                        keepAwake(call.arguments as Boolean)
                        result.success(null)
                    }
                    "hasScreenLock" -> result.success(hasScreenLock())
                    "unlock" -> unlock(call.arguments as String, result)
                    "hideContent" -> {
                        val hidden = call.arguments as Boolean
                        preferences.edit().putBoolean(HIDDEN, hidden).apply()
                        applyHidden(hidden)
                        result.success(null)
                    }
                    "setShortcuts" -> {
                        @Suppress("UNCHECKED_CAST")
                        setShortcuts(call.arguments as Map<String, String>)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        channel?.setMethodCallHandler(null)
        channel = null
        incoming?.close()
        incoming = null
        folder?.close()
        folder = null
        photos?.close()
        photos = null
        printer?.close()
        printer = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    private fun hasScreenLock() = getSystemService(KeyguardManager::class.java).isDeviceSecure

    private fun unlock(title: String, result: MethodChannel.Result) {
        finishUnlock("cancelled")
        if (!hasScreenLock()) return result.success("missing")
        unlocking = result
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            BiometricPrompt.Builder(this)
                .setTitle(title)
                .setAllowedAuthenticators(
                    Authenticators.BIOMETRIC_WEAK or Authenticators.DEVICE_CREDENTIAL,
                )
                .build()
                .authenticate(
                    CancellationSignal(),
                    mainExecutor,
                    object : BiometricPrompt.AuthenticationCallback() {
                        override fun onAuthenticationSucceeded(
                            answer: BiometricPrompt.AuthenticationResult,
                        ) = finishUnlock("opened")

                        override fun onAuthenticationError(code: Int, message: CharSequence) =
                            finishUnlock("cancelled")
                    },
                )
        } else {
            @Suppress("DEPRECATION")
            val question = getSystemService(KeyguardManager::class.java)
                .createConfirmDeviceCredentialIntent(title, null)
            if (question == null) {
                finishUnlock("missing")
            } else {
                @Suppress("DEPRECATION")
                startActivityForResult(question, UNLOCK_REQUEST)
            }
        }
    }

    @Deprecated("The way to hear from the pickers, and from the lock screen before Android 11")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (folder?.onPicked(requestCode, resultCode, data) == true) return
        if (photos?.onPicked(requestCode, resultCode, data) == true) return
        if (requestCode == UNLOCK_REQUEST) {
            finishUnlock(if (resultCode == RESULT_OK) "opened" else "cancelled")
        } else {
            @Suppress("DEPRECATION")
            super.onActivityResult(requestCode, resultCode, data)
        }
    }

    private fun finishUnlock(answer: String) {
        unlocking?.success(answer)
        unlocking = null
    }

    /** Before Android 13 an empty card is only possible together with a ban on screenshots. */
    private fun applyHidden(hidden: Boolean) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            setRecentsScreenshotEnabled(!hidden)
        } else if (hidden) {
            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
        }
    }

    private fun keepAwake(on: Boolean) {
        if (on) {
            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        }
    }

    private fun setShortcuts(labels: Map<String, String>) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.N_MR1) return
        val shortcuts = shortcutIcons.mapNotNull { (name, icon) ->
            labels[name]?.let { label ->
                ShortcutInfo.Builder(this, name)
                    .setShortLabel(label)
                    .setIcon(Icon.createWithResource(this, icon))
                    .setIntent(openIntent(this, name))
                    .build()
            }
        }
        getSystemService(ShortcutManager::class.java).dynamicShortcuts = shortcuts
    }

    companion object {
        private const val ENTRY = "com.vaelo.app.ENTRY"
        private const val HIDDEN = "hidden"
        private const val UNLOCK_REQUEST = 7301

        private val shortcutIcons = mapOf(
            "task" to R.drawable.shortcut_task,
            "note" to R.drawable.shortcut_note,
            "expense" to R.drawable.shortcut_expense,
            "focus" to R.drawable.shortcut_focus,
        )

        /** Opens the app at one of the entries in system_bridge.dart, or at a page. */
        fun openIntent(context: Context, entry: String): Intent =
            Intent(context, MainActivity::class.java)
                .setAction("com.vaelo.app.OPEN_$entry")
                .putExtra(ENTRY, entry)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)

        /** Opens the app with text that another app has shared. */
        fun shareIntent(context: Context, text: String): Intent =
            Intent(context, MainActivity::class.java)
                .setAction("com.vaelo.app.SHARE")
                .putExtra(Incoming.TEXT, text)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)

        /** The same with [files], which the app may read from then on. */
        fun filesIntent(context: Context, files: List<Uri>, type: String?): Intent =
            Intent(context, MainActivity::class.java)
                .setAction("com.vaelo.app.SHARE")
                .setType(type)
                .addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP or
                        Intent.FLAG_GRANT_READ_URI_PERMISSION,
                )
                .apply {
                    clipData = ClipData.newRawUri(null, files.first()).also { clip ->
                        files.drop(1).forEach { clip.addItem(ClipData.Item(it)) }
                    }
                }
    }
}
