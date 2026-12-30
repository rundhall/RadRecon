import 'package:shared_preferences/shared_preferences.dart';

import '../models/gas_reading.dart';

/// Az utoljára mentett vegyi pont anyagai: a következő új pont ezekkel a
/// sorokkal indul. A koncentráció nem kerül át, azt mindig mérni kell.
class LastGasesController {
  LastGasesController._();

  static const _key = 'last_gases_v1';

  static List<GasReading> _current = const [];

  /// A név, a képlet, a halmazállapot és az egység számít.
  static List<GasReading> get current => _current;

  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _current = GasReading.listFromJsonString(prefs.getString(_key));
    } catch (_) {
      _current = const [];
    }
  }

  static Future<void> remember(List<GasReading> gases) async {
    if (gases.isEmpty) return;
    _current = [
      for (final g in gases)
        GasReading(
          name: g.name,
          formula: g.formula,
          concentration: 0,
          unit: g.unit,
          state: g.state,
        ),
    ];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, GasReading.listToJsonString(_current));
  }
}
