import 'dart:convert';

/// Honnan származik a leolvasás mértékegysége.
enum OcrUnitSource {
  /// Ugyanazon a képen felismerve.
  recognized,

  /// Váltakozó kijelzőnél egy korábbi képről.
  remembered,

  /// A profilban vagy kézzel megadva.
  manual;

  static OcrUnitSource fromName(Object? name) =>
      values.where((v) => v.name == name).firstOrNull ?? manual;
}

/// Egy kamerás leolvasás eredeti adatai a visszakövethetőséghez.
class OcrReading {
  const OcrReading({
    required this.at,
    required this.rawText,
    required this.value,
    required this.unit,
    required this.unitSource,
    required this.method,
    this.recognizedText,
    this.recognizedValue,
    this.unitText,
    this.confidence,
    this.corrected = false,
  });

  final DateTime at;

  /// Az OCR teljes nyers szövege.
  final String rawText;

  /// A felismert szám, ahogy a kijelzőn állt (például "0,15").
  final String? recognizedText;
  final double? recognizedValue;

  /// Az egység felismert, eredeti írásmódja (például "uSv/h").
  final String? unitText;

  /// A továbbadott érték és egysége, átváltás előtt.
  final double value;
  final String unit;
  final OcrUnitSource unitSource;

  /// 0..1; null, ha a felismerő nem ad megbízhatóságot.
  final double? confidence;

  /// A felismerő azonosítója.
  final String method;

  /// A felhasználó kézzel javította vagy megerősítette.
  final bool corrected;

  Map<String, Object?> toJson() => {
        'at': at.toIso8601String(),
        'raw_text': rawText,
        'recognized_text': recognizedText,
        'recognized_value': recognizedValue,
        'unit_text': unitText,
        'value': value,
        'unit': unit,
        'unit_source': unitSource.name,
        'confidence': confidence,
        'method': method,
        'corrected': corrected,
      };

  static OcrReading? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final at = DateTime.tryParse('${raw['at']}');
    final value = raw['value'];
    final unit = raw['unit'];
    if (at == null || value is! num || unit is! String) return null;
    final text = raw['recognized_text'];
    final unitText = raw['unit_text'];
    return OcrReading(
      at: at,
      rawText: '${raw['raw_text'] ?? ''}',
      recognizedText: text is String ? text : null,
      recognizedValue: (raw['recognized_value'] as num?)?.toDouble(),
      unitText: unitText is String ? unitText : null,
      value: value.toDouble(),
      unit: unit,
      unitSource: OcrUnitSource.fromName(raw['unit_source']),
      confidence: (raw['confidence'] as num?)?.toDouble(),
      method: '${raw['method'] ?? ''}',
      corrected: raw['corrected'] == true,
    );
  }
}

/// Egy mérési ponthoz tartozó kamerás leolvasások. Átlagolt pontnál több is
/// van; a ponttal együtt, annak `ocr_json` oszlopában tárolódik.
class OcrTrace {
  const OcrTrace({
    required this.profile,
    required this.readings,
    required this.total,
  });

  /// Legfeljebb ennyi leolvasást tárol pontonként.
  static const maxStored = 600;

  final String profile;
  final List<OcrReading> readings;

  /// Az összes leolvasás száma (a tároltnál több is lehet).
  final int total;

  bool get corrected => readings.any((r) => r.corrected);

  /// A leggyengébb leolvasás megbízhatósága.
  double? get minConfidence {
    double? m;
    for (final r in readings) {
      final c = r.confidence;
      if (c != null && (m == null || c < m)) m = c;
    }
    return m;
  }

  factory OcrTrace.of(String profile, List<OcrReading> all) => OcrTrace(
        profile: profile,
        readings: all.length <= maxStored
            ? List.of(all)
            : all.sublist(all.length - maxStored),
        total: all.length,
      );

  String encode() => jsonEncode({
        'profile': profile,
        'total': total,
        'readings': [for (final r in readings) r.toJson()],
      });

  static OcrTrace? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final j = jsonDecode(raw);
      if (j is! Map) return null;
      final list = j['readings'];
      if (list is! List) return null;
      final readings = [
        for (final e in list) OcrReading.fromJson(e),
      ].whereType<OcrReading>().toList();
      if (readings.isEmpty) return null;
      final total = j['total'];
      return OcrTrace(
        profile: '${j['profile'] ?? ''}',
        readings: readings,
        total: total is int ? total : readings.length,
      );
    } catch (_) {
      return null;
    }
  }

  /// Nyelvfüggetlen rövid összegzés a CSV-hez.
  String get summary {
    final c = minConfidence;
    final conf = c == null ? '' : ', ${(c * 100).round()}%';
    if (total > 1) return 'OCR: n=$total$conf';
    return 'OCR: "${readings.first.rawText}"$conf';
  }
}
