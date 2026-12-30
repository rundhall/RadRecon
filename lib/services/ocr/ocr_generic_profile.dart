import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../models/ocr_profile.dart';
import 'ocr_units.dart';

/// A profil nélküli, általános kamerás leolvasás legutóbbi beállításai. Nem
/// adat, csak kényelmi beállítás, ezért a SharedPreferences-ben él.
class OcrGenericProfile {
  OcrGenericProfile._();

  static const _key = 'ocr_generic_profile_v3';

  /// A korábbi alapbeállítások: a v1 az egységet is a kijelzőről olvasta,
  /// és mindkettő általános szövegfelismerést használt.
  static const _v2Key = 'ocr_generic_profile_v2';
  static const _v1Key = 'ocr_generic_profile_v1';

  static Future<OcrProfile> load(String name) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      OcrProfile? read(String key) {
        final raw = prefs.getString(key);
        final j = raw == null ? null : jsonDecode(raw);
        return j is Map<String, dynamic>
            ? OcrProfile.fromJson(j, name: name)
            : null;
      }

      final current = read(_key);
      if (current != null) return _withAppUnit(current);
      final old = read(_v2Key) ??
          read(_v1Key)?.copyWith(unitMode: OcrUnitMode.app);
      if (old != null) {
        return _withAppUnit(old.unitMode.isNumberOnly
            ? old.copyWith(
                method: OcrMethod.sevenSegment,
                minConfidence: OcrMethod.sevenSegment.defaultConfidence,
              )
            : old);
      }
    } catch (_) {}
    return _withAppUnit(OcrProfile.handheld(
      name: name,
      unitMode: OcrUnitMode.app,
      unit: 'µSv/h',
    ));
  }

  /// Az app egységét minden betöltéskor újra kiolvassa, mert közben
  /// átállíthatták.
  static OcrProfile _withAppUnit(OcrProfile p) =>
      p.unitMode == OcrUnitMode.app
          ? p.copyWith(unit: ocrAppUnitFor(p.type, p.quantity))
          : p;

  static Future<void> save(OcrProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(profile.toJson()));
  }
}
