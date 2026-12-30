package com.rundhall.rad_recon

import android.graphics.Bitmap
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.text.Text
import com.google.mlkit.vision.text.TextRecognition
import com.google.mlkit.vision.text.TextRecognizer
import com.google.mlkit.vision.text.latin.TextRecognizerOptions
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * Általános szövegfelismerés az eszközön, a beépített modellű ML Kittel
 * (internet és Play-szolgáltatás nélkül). A Dart szürke képet küld, és soronként
 * kap szöveget, megbízhatóságot és 0..1 közötti helyzetet; az iOS oldal
 * (AppDelegate.swift) ugyanezt a formát adja.
 */
class OcrChannel(messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, CHANNEL)
    private var recognizer: TextRecognizer? = null

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "recognize" -> recognize(call, result)
                else -> result.notImplemented()
            }
        }
    }

    private fun recognize(call: MethodCall, result: MethodChannel.Result) {
        val bytes = call.argument<ByteArray>("bytes")
        val width = call.argument<Int>("width") ?: 0
        val height = call.argument<Int>("height") ?: 0
        if (bytes == null || width <= 0 || height <= 0 || bytes.size < width * height) {
            result.error("bad_image", "Invalid image", null)
            return
        }
        val client = recognizer
            ?: TextRecognition.getClient(TextRecognizerOptions.DEFAULT_OPTIONS).also { recognizer = it }
        // Az eredmény a fő szálon érkezik vissza (a Task alapértelmezése).
        client.process(InputImage.fromBitmap(toBitmap(bytes, width, height), 0))
            .addOnSuccessListener { text -> result.success(linesOf(text, width, height)) }
            .addOnFailureListener { e -> result.error("ocr_failed", e.message, null) }
    }

    private fun toBitmap(gray: ByteArray, width: Int, height: Int): Bitmap {
        val pixels = IntArray(width * height)
        for (i in pixels.indices) {
            val v = gray[i].toInt() and 0xFF
            pixels[i] = (0xFF shl 24) or (v shl 16) or (v shl 8) or v
        }
        return Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888)
    }

    private fun linesOf(text: Text, width: Int, height: Int): List<Map<String, Any?>> =
        text.textBlocks.flatMap { it.lines }.map { line ->
            val box = line.boundingBox
            // A leggyengébb szó számít, nem az átlag: egy rossz számjegy is hiba.
            val confidence = line.elements.minOfOrNull { it.confidence } ?: line.confidence
            mapOf(
                "text" to line.text,
                "confidence" to confidence.toDouble(),
                "left" to (box?.left ?: 0).toDouble() / width,
                "top" to (box?.top ?: 0).toDouble() / height,
                "height" to (box?.height() ?: 0).toDouble() / height,
            )
        }

    fun close() {
        channel.setMethodCallHandler(null)
        recognizer?.close()
        recognizer = null
    }

    companion object {
        private const val CHANNEL = "radrecon/ocr"
    }
}
