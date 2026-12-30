import 'ocr_parser.dart';

/// Egymás utáni, azonos leolvasásokat kér, mielőtt egy értéket elfogad. Nem
/// átlagol és nem simít: amint az új érték stabil, változatlanul átengedi.
class OcrStabilityFilter {
  OcrStabilityFilter(this.frames);

  /// Ennyi egymás utáni egyezés kell.
  int frames;
  String? _key;
  String? _acceptedUnit;
  int _count = 0;

  int get count => _count;

  /// Igaz, ha a jelölt stabil. Hibás leolvasás újraindítja a számlálást.
  /// Egységváltásnál kétszer annyi egyezés kell, mert egy félreolvasott
  /// előtag (µ helyett m) ezerszeres hibát jelentene.
  bool add(OcrCandidate c) {
    if (!c.isAccepted) {
      _key = null;
      _count = 0;
      return false;
    }
    if (c.key == _key) {
      _count++;
    } else {
      _key = c.key;
      _count = 1;
    }
    if (_count < neededFor(c)) return false;
    _acceptedUnit = c.unit;
    return true;
  }

  int neededFor(OcrCandidate c) {
    final n = frames < 1 ? 1 : frames;
    final unit = _acceptedUnit;
    return unit != null && c.unit != unit ? n * 2 : n;
  }

  void reset() {
    _key = null;
    _acceptedUnit = null;
    _count = 0;
  }
}

/// Eldönti, hogy egy stabil érték elég nagy változás-e a továbbadáshoz.
class OcrChangeDetector {
  OcrChangeDetector({required this.threshold, required this.isPercent});

  double threshold;
  bool isPercent;
  double? _last;

  bool shouldForward(double value) {
    final last = _last;
    if (last != null) {
      final delta = (value - last).abs();
      if (delta == 0) return false;
      final limit = isPercent ? last.abs() * threshold / 100 : threshold;
      if (delta < limit) return false;
    }
    _last = value;
    return true;
  }

  /// Más úton (kézzel, időzítve) továbbított érték.
  void noteForwarded(double value) => _last = value;

  void reset() => _last = null;
}
