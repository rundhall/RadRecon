import '../../models/ocr_profile.dart';
import '../../models/ocr_reading.dart';
import 'ocr_units.dart';

/// Miért nem fogadható el egy leolvasás.
enum OcrIssue {
  none,

  /// Nincs szöveg a kijelölt területen.
  noText,
  noNumber,
  multipleNumbers,

  /// Számjegynek is, betűnek is olvasható karakter (O, l, S …).
  ambiguousCharacters,

  /// Csonka szám, például "12.".
  incomplete,

  /// Több elválasztó, vagy nem dönthető el, hogy tizedes- vagy ezresjel.
  ambiguousSeparator,

  /// Nem a profilban megadott tizedesjel.
  separatorMismatch,

  /// Tizedesjel hiányára utaló szám, például "015".
  missingSeparator,
  decimalsMismatch,

  /// Az előző értékhez képest eltűnt a tizedesjel.
  separatorLost,

  /// A műszer túlcsordulást vagy hibát jelez (OL, OVER, Err).
  overRange,
  unitMissing,
  unitUnknown,
  unitConflict,

  /// Csak szám módban a kijelzőn más egység látszik, mint a beállított.
  unitDiffers,
  unitUnsupported,
  outOfRange,
  lowConfidence,
  methodsDisagree,
}

/// Egy számszöveg értelmezése. A karaktereket sosem javítja.
class OcrNumber {
  const OcrNumber(this.text, this.value, this.issue);

  final String text;
  final double? value;
  final OcrIssue issue;

  bool get hasSeparator => text.contains(RegExp('[.,]'));
}

final _plainNumber = RegExp(r'^([+-]?)([\d.,]*\d[.,]?|\d)$');
final _exponentNumber = RegExp(r'^([+-]?[\d.,]*\d)[eE]([+-]?\d{1,2})$');
final _digitLike = RegExp(r'^[-+.,\dOoQDlI|iSsBZz?]+$');
final _overRange = RegExp(
  r'^([o0q]\.?l\.?|ovl|ovr|ovf|ofl|over|overload|overrange|err|error|fault)$',
  caseSensitive: false,
);

OcrNumber parseOcrNumber(
  String text,
  OcrDecimalMode mode, {
  int? decimals,
}) {
  final tokens = text
      .replaceAll('\u2212', '-')
      .replaceAll('\u2013', '-')
      .split(RegExp(r'\s+'))
      .where((t) => t.isNotEmpty)
      .toList();
  if (tokens.isEmpty) return const OcrNumber('', null, OcrIssue.noText);

  final numbers = <String>[];
  String? ambiguous;
  for (final t in tokens) {
    if (_overRange.hasMatch(t)) return OcrNumber(t, null, OcrIssue.overRange);
    if (RegExp(r'^-{2,}$').hasMatch(t)) {
      return OcrNumber(t, null, OcrIssue.overRange);
    }
    if (_plainNumber.hasMatch(t) || _exponentNumber.hasMatch(t)) {
      numbers.add(t);
    } else if (t.contains(RegExp(r'\d')) || _digitLike.hasMatch(t)) {
      ambiguous ??= t;
    }
  }
  if (ambiguous != null) {
    return OcrNumber(ambiguous, null, OcrIssue.ambiguousCharacters);
  }
  if (numbers.isEmpty) {
    return OcrNumber(tokens.join(' '), null, OcrIssue.noNumber);
  }
  if (numbers.length > 1) {
    return OcrNumber(numbers.join(' '), null, OcrIssue.multipleNumbers);
  }

  final shown = numbers.single;
  final exp = _exponentNumber.firstMatch(shown);
  final mantissa = exp?.group(1) ?? shown;
  final body = mantissa.replaceFirst(RegExp('^[+-]'), '');
  final separators = body.replaceAll(RegExp(r'\d'), '');
  if (body.endsWith('.') || body.endsWith(',')) {
    return OcrNumber(shown, null, OcrIssue.incomplete);
  }
  if (separators.length > 1) {
    return OcrNumber(shown, null, OcrIssue.ambiguousSeparator);
  }
  final parts = body.split(RegExp('[.,]'));
  final whole = parts.first;
  final fraction = parts.length > 1 ? parts[1] : '';
  if (separators.isNotEmpty) {
    final expected = switch (mode) {
      OcrDecimalMode.auto => separators,
      OcrDecimalMode.dot => '.',
      OcrDecimalMode.comma => ',',
      OcrDecimalMode.none => '',
    };
    if (separators != expected) {
      return OcrNumber(shown, null, OcrIssue.separatorMismatch);
    }
    // "1.234" lehet ezerkétszázharmincnégy is: a profil tizedesjele dönti el.
    if (mode == OcrDecimalMode.auto &&
        fraction.length == 3 &&
        whole.isNotEmpty &&
        !whole.startsWith('0')) {
      return OcrNumber(shown, null, OcrIssue.ambiguousSeparator);
    }
  }
  if (mode != OcrDecimalMode.none &&
      whole.length > 1 &&
      whole.startsWith('0')) {
    return OcrNumber(shown, null, OcrIssue.missingSeparator);
  }
  if (decimals != null && fraction.length != decimals) {
    return OcrNumber(shown, null, OcrIssue.decimalsMismatch);
  }
  final sign = mantissa.startsWith('-') ? '-' : '';
  final number = '$sign${whole.isEmpty ? '0' : whole}'
      '${fraction.isEmpty ? '' : '.$fraction'}'
      '${exp == null ? '' : 'e${exp.group(2)}'}';
  final value = double.tryParse(number);
  return OcrNumber(
    shown,
    value,
    value == null || !value.isFinite ? OcrIssue.noNumber : OcrIssue.none,
  );
}

/// Eltűnt-e a tizedesjel: az előző érték számjegyei tizedesjel nélkül közel
/// ugyanazt adják (1.23 → 123 vagy 124). Valódi ugrásnál (1.23 → 150) nem jelez.
bool looksLikeLostSeparator(OcrNumber? previous, OcrNumber current) {
  final value = current.value;
  if (previous == null || value == null) return false;
  if (!previous.hasSeparator || current.hasSeparator) return false;
  final digits =
      double.tryParse(previous.text.replaceAll(RegExp(r'[^\d]'), ''));
  if (digits == null || digits == 0) return false;
  final old = previous.value;
  if (old == null || value.abs() < old.abs() * 5) return false;
  return (value.abs() - digits).abs() <= digits * 0.15;
}

/// Egy felismerési kör értelmezett eredménye.
class OcrCandidate {
  const OcrCandidate({
    required this.at,
    required this.rawText,
    required this.number,
    required this.issue,
    required this.method,
    this.unit,
    this.unitText,
    this.unitSource = OcrUnitSource.manual,
    this.confidence,
  });

  final DateTime at;
  final String rawText;
  final OcrNumber number;
  final OcrIssue issue;
  final String method;
  final String? unit;
  final String? unitText;
  final OcrUnitSource unitSource;
  final double? confidence;

  bool get isAccepted => issue == OcrIssue.none;

  /// Az azonosnak számító leolvasások kulcsa.
  String get key => '${number.text}|$unit';

  OcrReading toReading() => OcrReading(
        at: at,
        rawText: rawText,
        recognizedText: number.text,
        recognizedValue: number.value,
        unitText: unitText,
        value: number.value!,
        unit: unit!,
        unitSource: unitSource,
        confidence: confidence,
        method: method,
      );
}

/// A hétszegmenses felismerő azonosítója az eredményekben.
const kSevenSegmentMethod = 'seven_segment';

/// Egy felismerő szövege egy területről.
class OcrTextResult {
  const OcrTextResult(this.method, this.text, this.confidence);

  static const empty = OcrTextResult('', '', null);

  final String method;
  final String text;
  final double? confidence;
}

/// Váltakozó kijelzőnél az utoljára látott egység.
class OcrUnitMemory {
  static const keep = Duration(seconds: 15);

  OcrUnitMatch? _last;
  DateTime? _at;

  void remember(OcrUnitMatch match, DateTime now) {
    _last = match;
    _at = now;
  }

  OcrUnitMatch? recall(DateTime now) {
    final at = _at;
    return at == null || now.difference(at) > keep ? null : _last;
  }

  void clear() {
    _last = null;
    _at = null;
  }
}

double? _lower(double? a, double? b) {
  if (a == null || b == null) return null;
  return a < b ? a : b;
}

/// A felismert szövegekből leolvasás-jelölt. [values]: a számterület szövege
/// felismerőnként, [unitText]: a külön egységterületé. Csak szám módban az
/// utóbbi a számterület betűit adja, és csak az ellentmondó egységet szűri.
OcrCandidate interpretOcr({
  required OcrProfile profile,
  required List<OcrTextResult> values,
  required OcrUnitMatcher matcher,
  required DateTime now,
  OcrTextResult unitText = OcrTextResult.empty,
  OcrUnitMemory? memory,
  OcrNumber? previous,
}) {
  // Csak az látható szöveggel bíró felismerők számítanak.
  final seen = [
    for (final v in values)
      if (v.text.trim().isNotEmpty) v,
  ];
  final raw = {
    for (final v in seen) v.text.trim(),
    if (unitText.text.trim().isNotEmpty) unitText.text.trim(),
  }.join(' | ');

  OcrCandidate result(
    OcrNumber number,
    OcrIssue issue, {
    String method = '',
    double? confidence,
    OcrUnitMatch? unit,
    OcrUnitSource source = OcrUnitSource.manual,
  }) =>
      OcrCandidate(
        at: now,
        rawText: raw,
        number: number,
        issue: issue,
        method: method,
        unit: unit?.unit,
        unitText: source == OcrUnitSource.manual ? null : unit?.text,
        unitSource: source,
        confidence: confidence,
      );

  // Az egység előbb, mert váltakozó kijelzőn a szám nélküli kép is hoz egységet.
  final numberOnly = profile.unitMode.isNumberOnly;
  final splits = [for (final v in seen) matcher.split(v.text)];
  final digits = [
    if (numberOnly)
      for (final v in seen) matcher.digitsOnly(v.text),
  ];
  OcrUnitMatch? unit;
  var source = OcrUnitSource.manual;
  var unitIssue = OcrIssue.none;
  double? unitConfidence = 1;
  if (numberOnly) {
    if (profile.unit.isEmpty) {
      unitIssue = OcrIssue.unitMissing;
    } else {
      unit = OcrUnitMatch(profile.unit, profile.unit);
      final visible = {
        for (final d in digits) ...d.units,
        ...matcher.digitsOnly(unitText.text).units,
      };
      if (visible.any((u) => ocrUnitContradicts(u, profile.unit))) {
        unitIssue = OcrIssue.unitDiffers;
      }
    }
  } else {
    final separate = profile.unitMode == OcrUnitMode.separate;
    final from = separate ? [matcher.split(unitText.text)] : splits;
    final matches = [for (final s in from) ...s.matches];
    final units = {for (final m in matches) m.unit};
    if (units.length > 1) {
      unitIssue = OcrIssue.unitConflict;
    } else if (matches.isNotEmpty) {
      unit = matches.first;
      source = OcrUnitSource.recognized;
      if (separate) unitConfidence = unitText.confidence;
      if (profile.unitMode == OcrUnitMode.alternating) {
        memory?.remember(matches.first, now);
      }
    } else {
      unitIssue = from.any((s) => s.unknown.isNotEmpty)
          ? OcrIssue.unitUnknown
          : OcrIssue.unitMissing;
      if (profile.unitMode == OcrUnitMode.alternating &&
          unitIssue == OcrIssue.unitMissing) {
        unit = memory?.recall(now);
        if (unit != null) {
          source = OcrUnitSource.remembered;
          unitIssue = OcrIssue.none;
        }
      }
    }
  }

  if (seen.isEmpty) {
    return result(const OcrNumber('', null, OcrIssue.noText), OcrIssue.noText,
        unit: unit, source: source);
  }

  final texts = numberOnly
      ? [for (final d in digits) d.text]
      : [for (final s in splits) s.rest];
  final parsed = [
    for (var i = 0; i < seen.length; i++)
      parseOcrNumber(
        texts[i],
        // A hétszegmenses a kijelző pontját adja, vesszőnél is. Ez mindig
        // tizedesjel, ezért az "1.234" itt egyértelmű.
        seen[i].method == kSevenSegmentMethod &&
                profile.decimalMode != OcrDecimalMode.none
            ? OcrDecimalMode.dot
            : profile.decimalMode,
        decimals: profile.decimals,
      ),
  ];
  // Két felismerőnél: ha mindkettő megbízható számot ad, egyezniük kell.
  bool reliable(int i) =>
      parsed[i].issue == OcrIssue.none &&
      (seen[i].confidence ?? 0) >= profile.minConfidence;
  final indexes = [for (var i = 0; i < parsed.length; i++) i];
  var pick = indexes.indexWhere(reliable);
  if (pick < 0) pick = parsed.indexWhere((n) => n.issue == OcrIssue.none);
  if (pick < 0) pick = 0;
  final over = parsed.indexWhere((n) => n.issue == OcrIssue.overRange);
  if (over >= 0) pick = over;
  final number = parsed[pick];
  final chosen = seen[pick];
  final confidence = _lower(chosen.confidence, unitConfidence);

  OcrCandidate done(OcrIssue issue) => result(
        number,
        issue,
        method: chosen.method,
        confidence: confidence,
        unit: unit,
        source: source,
      );

  if (number.issue != OcrIssue.none) return done(number.issue);
  final value = number.value!;
  for (var i = 0; i < parsed.length; i++) {
    final other = parsed[i];
    if (i != pick && reliable(i) && other.value != value) {
      return done(OcrIssue.methodsDisagree);
    }
  }
  if (unitIssue != OcrIssue.none) return done(unitIssue);
  // Ismeretlen megbízhatóság nem számít jónak, hacsak a küszöb nem nulla.
  if (profile.minConfidence > 0 &&
      (confidence == null || confidence < profile.minConfidence)) {
    return done(OcrIssue.lowConfidence);
  }
  final converted = convertOcrValue(
      profile.type, profile.quantity, unit!.unit, profile.unit, value);
  if (converted == null) return done(OcrIssue.unitUnsupported);
  if (looksLikeLostSeparator(previous, number)) {
    return done(OcrIssue.separatorLost);
  }
  final min = profile.rangeMin;
  final max = profile.rangeMax;
  if ((min != null && converted < min) || (max != null && converted > max)) {
    return done(OcrIssue.outOfRange);
  }
  return done(OcrIssue.none);
}
