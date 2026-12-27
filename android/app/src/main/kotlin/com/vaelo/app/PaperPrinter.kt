package com.vaelo.app

import android.app.Activity
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Typeface
import android.graphics.pdf.PdfDocument
import android.text.Layout
import android.text.SpannableString
import android.text.Spanned
import android.text.StaticLayout
import android.text.TextDirectionHeuristics
import android.text.TextPaint
import android.text.style.BackgroundColorSpan
import android.text.style.StrikethroughSpan
import android.text.style.StyleSpan
import android.text.style.UnderlineSpan
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.util.concurrent.Executors
import kotlin.math.max
import kotlin.math.min

/** Answers lib/features/export/data/paper_printer.dart. */
class PaperPrinter(activity: Activity, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "vaelo/paper")
    private val worker = Executors.newSingleThreadExecutor()

    init {
        channel.setMethodCallHandler { call, result ->
            if (call.method != "pdf") return@setMethodCallHandler result.notImplemented()
            val blocks = call.argument<List<Map<String, Any>>>("blocks")!!
            val rightToLeft = call.argument<Boolean>("rightToLeft")!!
            worker.execute {
                try {
                    val file = print(blocks, rightToLeft)
                    activity.runOnUiThread { result.success(file) }
                } catch (error: Exception) {
                    activity.runOnUiThread { result.error("paper", error.toString(), null) }
                }
            }
        }
    }

    fun close() {
        channel.setMethodCallHandler(null)
        worker.shutdown()
    }

    /** How a paragraph looks and how much room is above it. */
    private class Look(
        val size: Float,
        val above: Float,
        val color: Int = INK,
        val bold: Boolean = false,
        val italic: Boolean = false,
        val indent: Float = 0f,
    )

    private fun lookOf(style: String) = when (style) {
        "title" -> Look(24f, 0f, bold = true)
        "heading" -> Look(17f, 30f, bold = true)
        "detail" -> Look(9.5f, 3f, color = FAINT)
        "label" -> Look(11.5f, 14f, bold = true)
        "quote" -> Look(11f, 4f, color = SOFT, italic = true, indent = 14f)
        else -> Look(11f, 4f)
    }

    private fun print(blocks: List<Map<String, Any>>, rightToLeft: Boolean): ByteArray {
        val document = PdfDocument()
        try {
            val sheet = Sheet(document)
            for (block in blocks) sheet.add(block, rightToLeft)
            sheet.finish()
            return ByteArrayOutputStream().also(document::writeTo).toByteArray()
        } finally {
            document.close()
        }
    }

    /** Fills one page after the other. */
    private inner class Sheet(private val document: PdfDocument) {
        private var number = 0
        private var page: PdfDocument.Page? = null
        private var y = 0f

        private fun open(): Canvas = (page ?: run {
            number++
            y = MARGIN
            document.startPage(PdfDocument.PageInfo.Builder(WIDTH, HEIGHT, number).create())
                .also { page = it }
        }).canvas

        fun finish() {
            val current = page ?: return
            val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                textSize = 9f
                color = FAINT
                textAlign = Paint.Align.CENTER
            }
            current.canvas.drawText("$number", WIDTH / 2f, HEIGHT - MARGIN / 2, paint)
            document.finishPage(current)
            page = null
        }

        /** Photos stand alone between the paragraphs, on the side where reading begins. */
        private fun addPhoto(content: ByteArray, rightToLeft: Boolean) {
            val photo = decode(content) ?: return
            val room = WIDTH - 2 * MARGIN
            val scale = min(1f, min(room / photo.width, PHOTO_HEIGHT / photo.height))
            val width = photo.width * scale
            val height = photo.height * scale
            open()
            if (y > MARGIN) y += PHOTO_GAP
            if (y > MARGIN && y + height > BOTTOM) finish()
            val canvas = open()
            val left = if (rightToLeft) WIDTH - MARGIN - width else MARGIN
            val paint = Paint(Paint.FILTER_BITMAP_FLAG)
            canvas.drawBitmap(photo, null, RectF(left, y, left + width, y + height), paint)
            y += height
        }

        fun add(block: Map<String, Any>, rightToLeft: Boolean) {
            (block["photo"] as? ByteArray)?.let { return addPhoto(it, rightToLeft) }
            val look = lookOf(block["style"] as String)
            val text = textOf(block)
            val layout = layoutOf(text, look, rightToLeft)
            open()
            if (y > MARGIN) y += look.above
            // A heading never stands alone at the foot of a page.
            val company = if (look.bold) 2 * LINE else 0f
            if (y > MARGIN && y + layout.getLineBottom(0) + company > BOTTOM) finish()
            var line = 0
            while (line < layout.lineCount) {
                val canvas = open()
                val top = layout.getLineTop(line)
                var end = line
                while (end < layout.lineCount && y + layout.getLineBottom(end) - top <= BOTTOM) end++
                // A line higher than a page would never fit.
                if (end == line && y == MARGIN) end++
                if (end > line) {
                    val height = (layout.getLineBottom(end - 1) - top).toFloat()
                    canvas.save()
                    canvas.translate(MARGIN + if (rightToLeft) 0f else look.indent, y)
                    canvas.clipRect(0f, 0f, layout.width.toFloat(), height)
                    canvas.translate(0f, -top.toFloat())
                    layout.draw(canvas)
                    canvas.restore()
                    y += height
                    line = end
                }
                if (line < layout.lineCount) finish()
            }
        }
    }

    /** Only as large as the paper can show, or the file would grow for nothing. */
    private fun decode(content: ByteArray): Bitmap? {
        val size = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeByteArray(content, 0, content.size, size)
        val shrink = max(size.outWidth / (2 * WIDTH), size.outHeight / (2 * PHOTO_HEIGHT.toInt()))
        val options = BitmapFactory.Options().apply {
            inSampleSize = Integer.highestOneBit(max(1, shrink))
        }
        return BitmapFactory.decodeByteArray(content, 0, content.size, options)
    }

    private fun layoutOf(text: CharSequence, look: Look, rightToLeft: Boolean): StaticLayout {
        val paint = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
            textSize = look.size
            color = look.color
            typeface = Typeface.create(
                Typeface.SANS_SERIF,
                (if (look.bold) Typeface.BOLD else 0) or (if (look.italic) Typeface.ITALIC else 0),
            )
        }
        val width = (WIDTH - 2 * MARGIN - look.indent).toInt()
        return StaticLayout.Builder.obtain(text, 0, text.length, paint, width)
            .setAlignment(Layout.Alignment.ALIGN_NORMAL)
            .setLineSpacing(0f, 1.25f)
            .setTextDirection(
                if (rightToLeft) {
                    TextDirectionHeuristics.FIRSTSTRONG_RTL
                } else {
                    TextDirectionHeuristics.FIRSTSTRONG_LTR
                },
            )
            .build()
    }

    private fun textOf(block: Map<String, Any>): CharSequence {
        // An empty line still takes its room.
        val text = SpannableString((block["text"] as String).ifEmpty { " " })
        @Suppress("UNCHECKED_CAST")
        for ((start, end, marks) in block["spans"] as List<List<String>>) {
            for (mark in marks.split(' ')) {
                val span = when (mark) {
                    "bold" -> StyleSpan(Typeface.BOLD)
                    "italic" -> StyleSpan(Typeface.ITALIC)
                    "underline" -> UnderlineSpan()
                    "strike" -> StrikethroughSpan()
                    "highlight" -> BackgroundColorSpan(HIGHLIGHT)
                    else -> continue
                }
                text.setSpan(span, start.toInt(), end.toInt(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
            }
        }
        return text
    }

    private companion object {
        /** A4 in points. */
        const val WIDTH = 595
        const val HEIGHT = 842
        const val MARGIN = 56f
        const val BOTTOM = HEIGHT - MARGIN
        const val LINE = 17f
        const val PHOTO_HEIGHT = 340f
        const val PHOTO_GAP = 10f
        val INK = Color.rgb(28, 27, 36)
        val SOFT = Color.rgb(78, 76, 92)
        val FAINT = Color.rgb(120, 118, 134)
        val HIGHLIGHT = Color.rgb(255, 232, 170)
    }
}
