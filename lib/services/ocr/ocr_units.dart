import '../../models/concentration_unit.dart';
import '../../models/count_rate_unit.dart';
import '../../models/dose_rate_unit.dart';
import '../../models/measurement_type.dart';
import '../../models/modbus_reading.dart';
import '../../models/unit_catalog.dart';
import '../display_units.dart';
import '../dose_unit_controller.dart';

/// Az adott mennyiséghez választható egységek: a Modbus-csatornákéi, gáznál a
/// kézi műszereken gyakori %LEL-lel kiegészítve.
List<String> ocrUnitsFor(MeasurementType type, [String? quantity]) => [
      if (type == MeasurementType.surfaceContamination)
        for (final u in UnitCatalog.unitsOf(UnitCategory.surfaceContamination))
          u.symbol
      else
        ...modbusUnitsFor(type, quantity),
      if (type == MeasurementType.gasMeasurement) RatioUnit.lelPercent.symbol,
    ];

/// Az appban beállított egység az adott mennyiséghez. Ahol nincs ilyen
/// beállítás (vagy a kamera nem ismeri), ott az alapegység.
String ocrAppUnitFor(MeasurementType type, [String? quantity]) {
  final units = ocrUnitsFor(type, quantity);
  final wanted = switch (type) {
    MeasurementType.doseRate => DoseUnitController.current.symbol,
    MeasurementType.surfaceContamination => DisplayUnits.surface.value,
    MeasurementType.meteorology => switch (quantity) {
        'air_temperature_c' => DisplayUnits.temperature.value,
        'pressure_hpa' => DisplayUnits.pressure.value,
        'wind_speed_ms' || 'gust_ms' => DisplayUnits.wind.value,
        _ => null,
      },
    _ => null,
  };
  if (wanted != null && units.contains(wanted)) return wanted;
  return units.isEmpty ? '' : units.first;
}

/// Összehasonlításhoz: kis- és nagybetű, szóköz, felső index és a kétféle µ
/// írásmódja nem számít. Hiányzó vagy más betűt nem pótol.
String normalizeUnitText(String s) => s
    .replaceAll(RegExp(r'[\s^]'), '')
    .replaceAll('\u00b5', '\u03bc')
    .toLowerCase()
    .replaceAll('\u03bc', '\u00b5')
    .replaceAll('²', '2')
    .replaceAll('³', '3')
    .replaceAll('℃', '°c')
    .replaceAll('℉', '°f')
    .replaceAll('º', '°')
    .replaceAll('˚', '°');

const _otherSpellings = <String, List<String>>{
  'vol%': ['%vol', 'vol.%', '%v/v'],
  '%LEL': ['lel%', '%ueg', 'ueg%'],
  'cps': ['c/s'],
  'cpm': ['c/min'],
  'cph': ['c/h'],
  'kn': ['kt', 'kts', 'knots'],
};

/// Egy felismert egység.
class OcrUnitMatch {
  const OcrUnitMatch(this.unit, this.text);

  /// A támogatott jelölés.
  final String unit;

  /// Az eredeti, felismert szöveg.
  final String text;
}

/// Egy szöveg egységre és maradékra bontva.
class OcrUnitSplit {
  const OcrUnitSplit(this.matches, this.rest, this.unknown);

  final List<OcrUnitMatch> matches;

  /// Az egység nélküli szöveg.
  final String rest;

  /// Egységnek látszó, de nem támogatott szövegrészek.
  final List<String> unknown;
}

/// Egységkereső egy mennyiséghez, a profil saját írásmódjaival.
class OcrUnitMatcher {
  OcrUnitMatcher(
    this.type,
    String? quantity, [
    Map<String, String> aliases = const {},
  ]) {
    final units = ocrUnitsFor(type, quantity);
    for (final u in units) {
      final n = normalizeUnitText(u);
      _byText[n] = u;
      // A µ helyett írt "u" a műszereken bevett jelölés.
      if (n.startsWith('µ')) _byText['u${n.substring(1)}'] = u;
      for (final s in _otherSpellings[u] ?? const <String>[]) {
        _byText[s] = u;
      }
    }
    if (type == MeasurementType.meteorology &&
        quantity == 'relative_humidity_pct') {
      _byText['%rh'] = '%';
    }
    for (final e in aliases.entries) {
      if (units.contains(e.value)) _byText[normalizeUnitText(e.key)] = e.value;
    }
  }

  final MeasurementType type;
  final Map<String, String> _byText = {};

  static final _numberPrefix = RegExp(r'^[+-]?[\d.,]*\d[.,]?');

  OcrUnitSplit split(String text) {
    final tokens =
        text.split(RegExp(r'\s+')).where((t) => t.isNotEmpty).toList();
    final rest = <String>[];
    final matches = <OcrUnitMatch>[];
    final unknown = <String>[];
    var i = 0;
    while (i < tokens.length) {
      var found = false;
      // A legfeljebb három részre tört egység is egy egység ("% LEL").
      for (var n = 3; n >= 1 && !found; n--) {
        if (i + n > tokens.length) continue;
        final joined = tokens.sublist(i, i + n).join(' ');
        final prefix = _numberPrefix.firstMatch(joined)?.group(0) ?? '';
        final candidate = joined.substring(prefix.length).trim();
        final unit = _byText[normalizeUnitText(candidate)];
        if (unit == null) continue;
        if (prefix.isNotEmpty) rest.add(prefix);
        matches.add(OcrUnitMatch(unit, candidate));
        i += n;
        found = true;
      }
      if (found) continue;
      final t = tokens[i++];
      final prefix = _numberPrefix.firstMatch(t)?.group(0) ?? '';
      final tail = t.substring(prefix.length);
      if (tail.contains(RegExp(r'[/%°]')) ||
          RegExp(r'^[A-Za-zµμ²³]{2,}$').hasMatch(t)) {
        unknown.add(tail);
        if (prefix.isNotEmpty) rest.add(prefix);
        // A csupa betűs szó maradhat jelzés is ("OL"), azt a számértelmező nézi.
        if (prefix.isEmpty) rest.add(t);
      } else {
        rest.add(t);
      }
    }
    return OcrUnitSplit(matches, rest.join(' '), unknown);
  }

  static final _wholeNumber =
      RegExp(r'^[+-]?[\d.,]*\d([.,]|[eE][+-]?\d{1,2})?$');

  /// Szám után álló betűs rész, amely biztosan nem félreolvasott számjegy
  /// (nem O, S, l, B … kezdetű) és nem a kitevő eleje.
  static final _letterTail =
      RegExp(r'^(?![oOQDlIiSsBZzeE])[A-Za-zµμ%°][^\d]*(m[23])?$');
  static final _multiplier = RegExp(r'^[kKMGmn]$');
  static final _letter = RegExp('[A-Za-zµμ]');
  static final _digitLikeOnly = RegExp(r'^[-+.,\dOoQDlIiSsBZz]+$');
  static final _decimalPart = RegExp(r'[.,]\d');
  static final _powerOfTen = RegExp(r'^([xX*]\d|[eE][+-]?\d)');

  /// Csak a szám: a betűs részek nélküli szöveg, és a közben felismert
  /// egységek. Ami félreolvasott számjegy is lehet ("0.1S", "1.2k"), az
  /// benne marad, így a számértelmező bizonytalannak jelzi.
  ({String text, Set<String> units}) digitsOnly(String text) {
    final units = {for (final m in split(text).matches) m.unit};
    final rest = <String>[];
    var afterNumber = false;
    for (final t in text.split(RegExp(r'\s+'))) {
      if (t.isEmpty) continue;
      if (_wholeNumber.hasMatch(t)) {
        rest.add(t);
        afterNumber = true;
        continue;
      }
      final prefix = _numberPrefix.firstMatch(t)?.group(0) ?? '';
      final tail = t.substring(prefix.length);
      final unit = _doseUnitLike(tail);
      if (unit != null) units.add(unit);
      if (prefix.isNotEmpty) {
        final strip = _byText.containsKey(normalizeUnitText(tail)) ||
            (!_multiplier.hasMatch(tail) && _letterTail.hasMatch(tail));
        rest.add(strip ? prefix : t);
        afterNumber = true;
        continue;
      }
      if (_byText.containsKey(normalizeUnitText(t))) {
        // Ismert egység.
      } else if (afterNumber && _multiplier.hasMatch(t)) {
        // "1.2 k" ezerszeres is lehet.
        rest.last = '${rest.last}$t';
      } else if (type == MeasurementType.gasMeasurement &&
          t.toUpperCase() == 'O2') {
        // Az oxigén jele, nem szám.
      } else if (!t.contains(_letter) ||
          !t.contains(RegExp(r'\d')) ||
          _digitLikeOnly.hasMatch(t) ||
          _decimalPart.hasMatch(t) ||
          _powerOfTen.hasMatch(t)) {
        rest.add(t);
      }
      afterNumber = false;
    }
    return (text: rest.join(' '), units: units);
  }

  /// Dózisteljesítmény-egység a "/h" nélkül vagy 5-nek olvasott S betűvel is.
  String? _doseUnitLike(String text) {
    if (type != MeasurementType.doseRate || text.isEmpty) return null;
    final base =
        normalizeUnitText(text).replaceAll('5', 's').split('/').first;
    // Egyetlen betű még nem egység.
    if (base.length < 2) return null;
    for (final e in _byText.entries) {
      if (e.key.split('/').first == base) return e.value;
    }
    return null;
  }
}

/// Ellentmond-e a kijelzőn felismert egység a beállítottnak. A lemaradt µ, a
/// neutron-jelölés és az önálló % nem ellentmondás.
bool ocrUnitContradicts(String seen, String configured) =>
    seen != configured &&
    seen != '%' &&
    'µ$seen' != configured &&
    'n$seen' != configured;

/// Átváltás a felismert egységből a profil egységére. Csak ott vált, ahol az
/// app egységrendszere meghatározza; egyébként null.
double? convertOcrValue(
  MeasurementType type,
  String? quantity,
  String from,
  String to,
  double value,
) {
  if (from == to) return value;
  switch (type) {
    case MeasurementType.doseRate:
      final a = DoseRateUnit.fromSymbol(from);
      final b = DoseRateUnit.fromSymbol(to);
      return a == null || b == null ? null : a.convertTo(b, value);
    case MeasurementType.surfaceContamination:
      return convertSurfaceUnit(from, to, value);
    case MeasurementType.countRate:
      final a = CountRateOption.fromSymbol(from);
      final b = CountRateOption.fromSymbol(to);
      // A neutron- és a gamma-beütésszám nem ugyanaz a mennyiség.
      if (a == null || b == null || a.neutron != b.neutron) return null;
      return value * a.baseFactor / b.baseFactor;
    case MeasurementType.gasMeasurement:
      const ratio = {'ppb': 1e-9, 'ppm': 1e-6, 'vol%': 1e-2};
      final ra = ratio[from];
      final rb = ratio[to];
      if (ra != null && rb != null) return value * ra / rb;
      final a = ConcentrationUnit.fromSymbol(from);
      final b = ConcentrationUnit.fromSymbol(to);
      final am = a?.massUnit;
      final ab = a?.basisUnit;
      final bm = b?.massUnit;
      final bb = b?.basisUnit;
      if (am == null || ab == null || bm == null || bb == null) return null;
      if (ab.kind != bb.kind) return null;
      return value *
          (am.baseFactor / ab.baseFactor) /
          (bm.baseFactor / bb.baseFactor);
    case MeasurementType.meteorology:
      // Csak a tárolt alapegységre van átváltás az appban.
      final units = quantity == null ? null : kModbusMeteoUnits[quantity];
      if (quantity == null || units == null || !units.contains(from)) {
        return null;
      }
      return to == units.first
          ? meteoValueToStored(quantity, from, value)
          : null;
    default:
      return null;
  }
}
