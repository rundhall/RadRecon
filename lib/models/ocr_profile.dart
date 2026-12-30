import 'dart:convert';

import 'measurement_type.dart';
import 'modbus_reading.dart';

/// A kijelző fajtája. Az előfeldolgozás használja (világos vagy sötét jelek).
enum OcrDisplayType { lcd, led, dotMatrix, other }

/// A szám felismerésének módja.
enum OcrMethod {
  /// Általános és hétszegmenses együtt: ha mindkettő ad számot, egyezniük kell.
  auto,
  general,
  sevenSegment;

  /// Amit érdemes megpróbálni, ha ez nem ad eredményt.
  OcrMethod get other => this == sevenSegment ? general : sevenSegment;

  /// A hétszegmensesnél 60% alatt már előfordult elveszett tizedespont.
  double get defaultConfidence => this == sevenSegment ? 0.6 : 0.5;
}

/// Honnan jön a mértékegység.
enum OcrUnitMode {
  /// Csak a szám számít, az egység az app beállításából jön.
  app,

  /// Csak a szám számít, az egységet a profil adja meg.
  manual,
  together,
  separate,
  alternating;

  /// A kijelzőn látszó betűket kihagyja.
  bool get isNumberOnly => this == app || this == manual;
}

enum OcrDecimalMode { auto, dot, comma, none }

/// Mikor adja tovább a leolvasást a mérésnek.
enum OcrAcquisitionMode { time, change, combined }

T _enumOf<T extends Enum>(List<T> values, Object? name, T fallback) =>
    values.where((v) => v.name == name).firstOrNull ?? fallback;

/// Kijelölt terület az álló kameraképen, 0..1 közötti koordinátákkal, ezért
/// a felbontástól és a platformtól független.
class OcrRoi {
  const OcrRoi(this.left, this.top, this.width, this.height);

  static const minSize = 0.04;

  final double left;
  final double top;
  final double width;
  final double height;

  double get right => left + width;
  double get bottom => top + height;

  /// A képen belülre és a legkisebb méret fölé igazítva.
  OcrRoi normalized() {
    final w = width.clamp(minSize, 1.0).toDouble();
    final h = height.clamp(minSize, 1.0).toDouble();
    return OcrRoi(
      left.clamp(0.0, 1.0 - w).toDouble(),
      top.clamp(0.0, 1.0 - h).toDouble(),
      w,
      h,
    );
  }

  /// Eltolás, a képen belül maradva.
  OcrRoi moved(double dx, double dy) =>
      OcrRoi(left + dx, top + dy, width, height).normalized();

  /// Egy sarok húzása; a szemközti sarok a helyén marad.
  OcrRoi withCorner({
    required bool atLeft,
    required bool atTop,
    required double dx,
    required double dy,
  }) {
    final l = atLeft ? (left + dx).clamp(0.0, right - minSize) : left;
    final r = atLeft ? right : (right + dx).clamp(left + minSize, 1.0);
    final t = atTop ? (top + dy).clamp(0.0, bottom - minSize) : top;
    final b = atTop ? bottom : (bottom + dy).clamp(top + minSize, 1.0);
    return OcrRoi(l.toDouble(), t.toDouble(), (r - l).toDouble(),
            (b - t).toDouble())
        .normalized();
  }

  /// Nagyítás vagy kicsinyítés a középpontja körül.
  OcrRoi scaled(double factor) {
    final w = (width * factor).clamp(minSize, 1.0).toDouble();
    final h = (height * factor).clamp(minSize, 1.0).toDouble();
    return OcrRoi(left + (width - w) / 2, top + (height - h) / 2, w, h)
        .normalized();
  }

  List<double> toJson() => [left, top, width, height];

  static OcrRoi fromJson(Object? raw, OcrRoi fallback) {
    if (raw is! List || raw.length != 4 || raw.any((e) => e is! num)) {
      return fallback;
    }
    final v = [for (final e in raw) (e as num).toDouble()];
    return OcrRoi(v[0], v[1], v[2], v[3]).normalized();
  }
}

/// Kamerás műszerprofil: csak azt írja le, hogyan kell a kijelzőt olvasni.
/// A mérések ugyanoda kerülnek, mint a Modbus-műszerekéi.
class OcrProfile {
  const OcrProfile({
    this.id,
    required this.name,
    this.manufacturer = '',
    this.model = '',
    this.instrumentId,
    this.type = MeasurementType.doseRate,
    this.quantity,
    this.unit = 'µSv/h',
    this.unitAliases = const {},
    this.displayType = OcrDisplayType.lcd,
    this.valueRoi = defaultValueRoi,
    this.unitRoi = defaultUnitRoi,
    this.unitMode = OcrUnitMode.together,
    this.decimalMode = OcrDecimalMode.auto,
    this.decimals,
    this.rangeMin,
    this.rangeMax,
    this.method = OcrMethod.general,
    this.minConfidence = 0.5,
    this.stableFrames = 3,
    this.rotation = 0,
    this.brightness = 0,
    this.contrast = 1,
    this.denoise = false,
    this.recognitionsPerSecond = 4,
    this.acquisitionMode = OcrAcquisitionMode.time,
    this.changeThreshold = 0,
    this.changeIsPercent = false,
  });

  /// Ajánlott kezdő beállítás kézi, szegmenses LCD- vagy LED-műszerhez.
  factory OcrProfile.handheld({
    required String name,
    required OcrUnitMode unitMode,
    required String unit,
  }) =>
      OcrProfile(
        name: name,
        unitMode: unitMode,
        unit: unit,
        method: OcrMethod.sevenSegment,
        minConfidence: OcrMethod.sevenSegment.defaultConfidence,
      );

  /// A leolvasás beállításai alaphelyzetben. Megmarad, hogy melyik műszerről
  /// és milyen mennyiségről van szó.
  OcrProfile withDefaults({
    required OcrUnitMode unitMode,
    required String unit,
  }) =>
      OcrProfile.handheld(name: name, unitMode: unitMode, unit: unit).copyWith(
        id: id,
        manufacturer: manufacturer,
        model: model,
        instrumentId: instrumentId,
        type: type,
        quantity: quantity,
      );

  /// Új, még nem mentett profil ezekkel a beállításokkal. Mentett profilban az
  /// egység rögzített, nem követi az app beállítását.
  OcrProfile asNewProfile(String name, {int? instrumentId}) => copyWith(
        clearId: true,
        name: name,
        instrumentId: this.instrumentId ?? instrumentId,
        unitMode: unitMode == OcrUnitMode.app ? OcrUnitMode.manual : unitMode,
      );

  /// Ugyanez a profil a másik felismerővel. A hétszegmenses az egységet nem
  /// tudja a szám mellől leolvasni, ott a beállított egység marad.
  OcrProfile withOtherMethod() {
    final next = method.other;
    final readsUnitBeside = unitMode == OcrUnitMode.together ||
        unitMode == OcrUnitMode.alternating;
    return copyWith(
      method: next,
      minConfidence: next.defaultConfidence,
      unitMode: next == OcrMethod.sevenSegment && readsUnitBeside
          ? OcrUnitMode.manual
          : unitMode,
    );
  }

  static const defaultValueRoi = OcrRoi(0.15, 0.40, 0.70, 0.14);
  static const defaultUnitRoi = OcrRoi(0.55, 0.56, 0.30, 0.08);

  final int? id;
  final String name;
  final String manufacturer;
  final String model;

  /// A műszertár tételéhez kötve a pontok megkapják a műszert és a kalibrációt.
  final int? instrumentId;
  final MeasurementType type;

  /// Meteorológiánál a mennyiség kulcsa, gázmérésnél a vegyület neve.
  final String? quantity;

  /// A beállított egység; a mérés ebben kapja az értéket.
  final String unit;

  /// Felismert írásmód → támogatott egység (például "pSv/h" → "µSv/h").
  final Map<String, String> unitAliases;
  final OcrDisplayType displayType;
  final OcrRoi valueRoi;
  final OcrRoi unitRoi;
  final OcrUnitMode unitMode;
  final OcrDecimalMode decimalMode;

  /// Ha adott, a tizedesjegyek kötelező száma.
  final int? decimals;
  final double? rangeMin;
  final double? rangeMax;
  final OcrMethod method;
  final double minConfidence;
  final int stableFrames;

  /// A kijelölt kép forgatása, negyedfordulatokban (óramutató szerint).
  final int rotation;
  final double brightness;
  final double contrast;
  final bool denoise;
  final double recognitionsPerSecond;
  final OcrAcquisitionMode acquisitionMode;

  /// 0: minden értékváltozás számít.
  final double changeThreshold;
  final bool changeIsPercent;

  /// Ugyanaz a csatorna-leírás, mint a Modbus-műszereknél (cím nélkül).
  ModbusChannel get channel =>
      ModbusChannel(type: type, quantity: quantity, address: 0, unit: unit);

  Duration get interval => Duration(
      milliseconds: (1000 / recognitionsPerSecond.clamp(0.5, 10.0)).round());

  OcrProfile copyWith({
    int? id,
    bool clearId = false,
    String? name,
    String? manufacturer,
    String? model,
    int? instrumentId,
    bool clearInstrument = false,
    MeasurementType? type,
    String? quantity,
    bool clearQuantity = false,
    String? unit,
    Map<String, String>? unitAliases,
    OcrDisplayType? displayType,
    OcrRoi? valueRoi,
    OcrRoi? unitRoi,
    OcrUnitMode? unitMode,
    OcrDecimalMode? decimalMode,
    int? decimals,
    bool clearDecimals = false,
    double? rangeMin,
    double? rangeMax,
    bool clearRange = false,
    OcrMethod? method,
    double? minConfidence,
    int? stableFrames,
    int? rotation,
    double? brightness,
    double? contrast,
    bool? denoise,
    double? recognitionsPerSecond,
    OcrAcquisitionMode? acquisitionMode,
    double? changeThreshold,
    bool? changeIsPercent,
  }) {
    return OcrProfile(
      id: clearId ? null : id ?? this.id,
      name: name ?? this.name,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      instrumentId: clearInstrument ? null : instrumentId ?? this.instrumentId,
      type: type ?? this.type,
      quantity: clearQuantity ? null : quantity ?? this.quantity,
      unit: unit ?? this.unit,
      unitAliases: unitAliases ?? this.unitAliases,
      displayType: displayType ?? this.displayType,
      valueRoi: valueRoi ?? this.valueRoi,
      unitRoi: unitRoi ?? this.unitRoi,
      unitMode: unitMode ?? this.unitMode,
      decimalMode: decimalMode ?? this.decimalMode,
      decimals: clearDecimals ? null : decimals ?? this.decimals,
      rangeMin: clearRange ? rangeMin : rangeMin ?? this.rangeMin,
      rangeMax: clearRange ? rangeMax : rangeMax ?? this.rangeMax,
      method: method ?? this.method,
      minConfidence: minConfidence ?? this.minConfidence,
      stableFrames: stableFrames ?? this.stableFrames,
      rotation: rotation ?? this.rotation,
      brightness: brightness ?? this.brightness,
      contrast: contrast ?? this.contrast,
      denoise: denoise ?? this.denoise,
      recognitionsPerSecond:
          recognitionsPerSecond ?? this.recognitionsPerSecond,
      acquisitionMode: acquisitionMode ?? this.acquisitionMode,
      changeThreshold: changeThreshold ?? this.changeThreshold,
      changeIsPercent: changeIsPercent ?? this.changeIsPercent,
    );
  }

  /// A beállítások JSON-ja; platformfüggő adat nincs benne.
  Map<String, Object?> toJson() => {
        'manufacturer': manufacturer,
        'model': model,
        'type': type.dbValue,
        'quantity': quantity,
        'unit': unit,
        'unit_aliases': unitAliases,
        'display_type': displayType.name,
        'value_roi': valueRoi.toJson(),
        'unit_roi': unitRoi.toJson(),
        'unit_mode': unitMode.name,
        'decimal_mode': decimalMode.name,
        'decimals': decimals,
        'range_min': rangeMin,
        'range_max': rangeMax,
        'method': method.name,
        'min_confidence': minConfidence,
        'stable_frames': stableFrames,
        'rotation': rotation,
        'brightness': brightness,
        'contrast': contrast,
        'denoise': denoise,
        'recognitions_per_second': recognitionsPerSecond,
        'acquisition_mode': acquisitionMode.name,
        'change_threshold': changeThreshold,
        'change_is_percent': changeIsPercent,
      };

  static OcrProfile fromJson(
    Map<String, Object?> j, {
    int? id,
    required String name,
    int? instrumentId,
  }) {
    double? number(String key) => (j[key] as num?)?.toDouble();
    final type = kModbusMeasurableTypes
            .where((t) => t.dbValue == j['type'])
            .firstOrNull ??
        MeasurementType.doseRate;
    final quantity = j['quantity'];
    final aliases = j['unit_aliases'];
    final unit = j['unit'];
    return OcrProfile(
      id: id,
      name: name,
      instrumentId: instrumentId,
      manufacturer: '${j['manufacturer'] ?? ''}',
      model: '${j['model'] ?? ''}',
      type: type,
      quantity: quantity is String ? quantity : null,
      unit: unit is String ? unit : defaultModbusUnitFor(type),
      unitAliases: aliases is Map
          ? {for (final e in aliases.entries) '${e.key}': '${e.value}'}
          : const {},
      displayType: _enumOf(
          OcrDisplayType.values, j['display_type'], OcrDisplayType.lcd),
      valueRoi: OcrRoi.fromJson(j['value_roi'], defaultValueRoi),
      unitRoi: OcrRoi.fromJson(j['unit_roi'], defaultUnitRoi),
      unitMode:
          _enumOf(OcrUnitMode.values, j['unit_mode'], OcrUnitMode.together),
      decimalMode: _enumOf(
          OcrDecimalMode.values, j['decimal_mode'], OcrDecimalMode.auto),
      decimals: (j['decimals'] as num?)?.toInt(),
      rangeMin: number('range_min'),
      rangeMax: number('range_max'),
      method: _enumOf(OcrMethod.values, j['method'], OcrMethod.general),
      minConfidence: number('min_confidence') ?? 0.5,
      stableFrames: (j['stable_frames'] as num?)?.toInt() ?? 3,
      rotation: (j['rotation'] as num?)?.toInt() ?? 0,
      brightness: number('brightness') ?? 0,
      contrast: number('contrast') ?? 1,
      denoise: j['denoise'] == true,
      recognitionsPerSecond: number('recognitions_per_second') ?? 4,
      acquisitionMode: _enumOf(OcrAcquisitionMode.values,
          j['acquisition_mode'], OcrAcquisitionMode.time),
      changeThreshold: number('change_threshold') ?? 0,
      changeIsPercent: j['change_is_percent'] == true,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'instrument_id': instrumentId,
        'settings': jsonEncode(toJson()),
      };

  static OcrProfile fromMap(Map<String, Object?> map) {
    Map<String, Object?> settings = const {};
    try {
      final j = jsonDecode('${map['settings']}');
      if (j is Map<String, dynamic>) settings = j;
    } catch (_) {}
    return fromJson(
      settings,
      id: map['id'] as int?,
      name: map['name'] as String,
      instrumentId: map['instrument_id'] as int?,
    );
  }
}
