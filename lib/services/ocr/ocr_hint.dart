import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Felajánlja-e az app a másik felismerőt, ha nem jön össze érték. Az egész
/// appra szól, nem egy profilra.
class OcrHint {
  OcrHint._();

  static const _key = 'ocr_try_other_hint';

  static final ValueNotifier<bool> enabled = ValueNotifier<bool>(true);

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    enabled.value = prefs.getBool(_key) ?? true;
  }

  static Future<void> setEnabled(bool value) async {
    enabled.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }
}
