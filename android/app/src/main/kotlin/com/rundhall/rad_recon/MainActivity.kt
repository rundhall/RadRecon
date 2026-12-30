package com.rundhall.rad_recon

import android.content.Context
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.net.wifi.WifiManager
import android.os.Build
import android.view.KeyEvent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * A telefon hangerő gombjai és a Bluetooth-os média gombok billentyű-
 * eseményként az előtérben lévő Activity-hez érkeznek. Itt továbbítjuk őket
 * a Dartnak, ahol a gombhoz rendelt parancs fut. A Dart mondja meg, melyik
 * gombot nyelje el az app; a "nincs" parancsú gomb rendszer-viselkedésű marad.
 */
class MainActivity : FlutterActivity() {
    private var channel: MethodChannel? = null
    private var ocr: OcrChannel? = null
    private val handled = mutableSetOf<String>()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val c = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        c.setMethodCallHandler { call, result ->
            when (call.method) {
                "setHandled" -> {
                    handled.clear()
                    (call.arguments as? List<*>)?.forEach { if (it is String) handled.add(it) }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        channel = c
        ocr = OcrChannel(flutterEngine.dartExecutor.binaryMessenger)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, NETWORK_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "hold" -> result.success(holdNetwork(call.arguments == true))
                    else -> result.notImplemented()
                }
            }
    }

    private var wifiLock: WifiManager.WifiLock? = null
    private var boundToWifi = false

    /**
     * Automatikus mérés közben: a wifi ne menjen energiatakarékos módba, és
     * ha a műszer wifijén nincs internet (ezért az Android a mobilnetet teszi
     * alapértelmezetté), a folyamat forgalma a wifin menjen. Leálláskor minden
     * visszaáll.
     */
    @Suppress("DEPRECATION")
    private fun holdNetwork(on: Boolean): Map<String, Boolean> {
        val wifi = applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager
        val cm = getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        if (on) {
            if (wifiLock == null) {
                val mode = if (Build.VERSION.SDK_INT >= 29) {
                    WifiManager.WIFI_MODE_FULL_LOW_LATENCY
                } else {
                    WifiManager.WIFI_MODE_FULL_HIGH_PERF
                }
                wifiLock = wifi.createWifiLock(mode, "radrecon:autolog").apply {
                    setReferenceCounted(false)
                    acquire()
                }
            }
            val active = cm.activeNetwork
            val activeIsWifi = active != null &&
                cm.getNetworkCapabilities(active)?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
            if (!activeIsWifi && !boundToWifi) {
                val wifiNet = cm.allNetworks.firstOrNull {
                    cm.getNetworkCapabilities(it)?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
                }
                if (wifiNet != null) boundToWifi = cm.bindProcessToNetwork(wifiNet)
            }
        } else {
            wifiLock?.let { if (it.isHeld) it.release() }
            wifiLock = null
            if (boundToWifi) {
                cm.bindProcessToNetwork(null)
                boundToWifi = false
            }
        }
        return mapOf("wifiLock" to (wifiLock?.isHeld == true), "boundToWifi" to boundToWifi)
    }

    override fun onDestroy() {
        holdNetwork(false)
        ocr?.close()
        ocr = null
        super.onDestroy()
    }

    private fun nameOf(code: Int): String? = when (code) {
        KeyEvent.KEYCODE_VOLUME_UP -> "volumeUp"
        KeyEvent.KEYCODE_VOLUME_DOWN -> "volumeDown"
        KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE,
        KeyEvent.KEYCODE_MEDIA_PLAY,
        KeyEvent.KEYCODE_MEDIA_PAUSE,
        KeyEvent.KEYCODE_HEADSETHOOK -> "play"
        KeyEvent.KEYCODE_MEDIA_NEXT -> "next"
        KeyEvent.KEYCODE_MEDIA_PREVIOUS -> "previous"
        else -> null
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        val name = nameOf(event.keyCode)
        if (name == null || name !in handled) return super.dispatchKeyEvent(event)
        // Csak a lenyomás számít, a nyomva tartás ismétlése nem.
        if (event.action == KeyEvent.ACTION_DOWN && event.repeatCount == 0) {
            channel?.invokeMethod("key", name)
        }
        return true // a gombot elnyeljük
    }

    companion object {
        private const val CHANNEL = "radrecon/keys"
        private const val NETWORK_CHANNEL = "radrecon/network"
    }
}
