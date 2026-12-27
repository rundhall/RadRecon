import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Mi történjen, amikor a RadRecon háttérbe kerül (lezárt képernyő, másik
/// app), ugyanazokkal a lehetőségekkel, mint a TimerSidekick „Háttérben”
/// beállítása:
///  - automatic: a futó automatikus mérés háttérben is gyűjti az adatokat és
///    frissíti a kijelzőket; mérés nélkül a kijelzők portja felszabadul
///  - alwaysStop: az automatikus mérés leáll, a port felszabadul
///  - alwaysRun: a port háttérben sem szabadul fel
enum BackgroundMode { automatic, alwaysStop, alwaysRun }

class BackgroundModeController {
  BackgroundModeController._();

  static const _key = 'background_mode';

  static final ValueNotifier<BackgroundMode> mode =
      ValueNotifier<BackgroundMode>(BackgroundMode.automatic);

  /// A `main()`-ben, a `runApp()` előtt hívandó.
  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      mode.value = BackgroundMode.values
              .where((m) => m.name == raw)
              .firstOrNull ??
          BackgroundMode.automatic;
    } catch (_) {
      mode.value = BackgroundMode.automatic;
    }
  }

  static Future<void> set(BackgroundMode value) async {
    mode.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, value.name);
  }
}
