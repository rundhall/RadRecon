import 'dart:io';

import 'package:flutter/services.dart';

/// Androidon az automatikus mérés idejére a wifit ébren tartja, és ha a
/// műszer wifijén nincs internet, a forgalmat a wifire köti (különben az
/// Android a mobilneten próbálná elérni a műszert). Más platformon nem tesz
/// semmit.
class NetworkHold {
  static const _channel = MethodChannel('radrecon/network');

  /// Az eredmény: sikerült-e a wifi-zár, és a wifire kellett-e kötni.
  static Future<({bool wifiLock, bool boundToWifi})?> hold(bool on) async {
    if (!Platform.isAndroid) return null;
    try {
      final r = await _channel.invokeMapMethod<String, bool>('hold', on);
      return (
        wifiLock: r?['wifiLock'] ?? false,
        boundToWifi: r?['boundToWifi'] ?? false,
      );
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}
