import 'dart:math' as math;

/// A mérési érték a 16×16-os LED-kijelzőn (firmware 1.1.20, 30-as parancs).
///
/// `30,<kép>,<szint>,<villog>,<szín>,<szöveg>[,<oszlopok>],a`
///  - kép: [LedLayout]
///  - szint: 0 normál (a [színben]), 1 figyelmeztetés (sárga), 2 riasztás (piros)
///  - villog: 1 = riasztási szinten villog az érték
///  - szín: a TimerSidekick színkódjai (1..10)
///  - szöveg: az első két képen legfeljebb 4 karakter (0-9 . - k M), a
///    görgetőn bármi (vessző és kis `a` nélkül: az zárja a parancsot)
///  - oszlopok: 16 karakter, a legrégebbi elöl: `0`..`8` normál, `A`..`I`
///    sárga, `J`..`R` piros oszlop, 0..8 pixel magas
enum LedLayout { valueBars, bigValue, scroll }

enum LedLevel { normal, warning, alarm }

LedLevel ledLevelOf(double value, {double? warning, double? alarm}) {
  if (alarm != null && value >= alarm) return LedLevel.alarm;
  if (warning != null && value >= warning) return LedLevel.warning;
  return LedLevel.normal;
}

const ledColumns = 16;
const ledBarHeight = 8;

/// Az érték legfeljebb 4 karakteren, hogy a 3×5-ös betűkkel kiférjen a 16
/// oszlopba: `.123`, `1.23`, `12.3`, `123`, `1234`, `12k`, `1.2M`.
String ledValueText(double v) {
  if (v.isNaN || v.isInfinite) return '-';
  if (v < 0) {
    final a = (-v).round();
    return a >= 1000 ? '-999' : '-$a';
  }
  if (v == 0) return '0';
  if (v < 0.9995) {
    final s = v.toStringAsFixed(3); // 0.123
    return s.substring(1); // .123
  }
  if (v < 9.995) return v.toStringAsFixed(2);
  if (v < 99.95) return v.toStringAsFixed(1);
  if (v < 9999.5) return v.round().toString();
  if (v < 999500) return '${(v / 1000).round()}k';
  final m = v / 1e6;
  if (m < 9.95) return '${m.toStringAsFixed(1)}M';
  if (m < 999.5) return '${m.round()}M';
  return '999M';
}

/// A görgető szöveg: érték és mértékegység, csak ASCII. A kis `a` nagy lesz,
/// a vessző pont, mert a kijelző azokat a parancs részének venné.
String ledScrollText(String reading, String unit) {
  final raw = unit.isEmpty ? reading : '$reading $unit';
  final buf = StringBuffer();
  for (final r in raw.runes) {
    final c = String.fromCharCode(r);
    if (c == 'µ' || c == 'μ') {
      buf.write('u');
    } else if (c == 'a') {
      buf.write('A');
    } else if (c == ',') {
      buf.write('.');
    } else if (c == '\u00a0' || c == '\u202f') {
      buf.write(' ');
    } else if (r >= 32 && r < 127) {
      buf.write(c);
    }
  }
  final s = buf.toString();
  return s.length > 20 ? s.substring(0, 20) : s;
}

/// Az oszlopok: az utolsó legfeljebb 16 érték, a legmagasabbhoz (vagy a
/// riasztási szinthez, ha az a közelben van) méretezve.
String ledBars(List<double> values, {double? warning, double? alarm}) {
  final last = values.length > ledColumns
      ? values.sublist(values.length - ledColumns)
      : values;
  if (last.isEmpty) return '';
  var top = last.fold<double>(0, (m, v) => math.max(m, v));
  if (alarm != null && alarm > top && alarm <= top * 2) top = alarm;
  final buf = StringBuffer();
  for (final v in last) {
    var h = top <= 0 ? 0 : (v / top * ledBarHeight).round();
    if (v > 0 && h == 0) h = 1;
    h = h.clamp(0, ledBarHeight);
    final level = ledLevelOf(v, warning: warning, alarm: alarm);
    final base = switch (level) {
      LedLevel.normal => 0x30, // '0'
      LedLevel.warning => 0x41, // 'A'
      LedLevel.alarm => 0x4A, // 'J'
    };
    buf.writeCharCode(base + h);
  }
  return buf.toString();
}

String ledMeasurementCommand({
  required LedLayout layout,
  required LedLevel level,
  required bool blink,
  required int colorCode,
  required String text,
  String bars = '',
}) {
  final tail = layout == LedLayout.valueBars && bars.isNotEmpty ? ',$bars' : '';
  return '30,${layout.index},${level.index},${blink ? 1 : 0},'
      '${colorCode.clamp(1, 10)},$text$tail,a';
}

/// Egy oszlop a kijelzőn.
typedef LedBar = ({int height, LedLevel level});

/// A 30-as parancs értelmezve (a telefonos kijelzőnek).
class LedMeasurementFrame {
  const LedMeasurementFrame({
    required this.layout,
    required this.level,
    required this.blink,
    required this.colorCode,
    required this.text,
    this.bars = const [],
  });

  final LedLayout layout;
  final LedLevel level;
  final bool blink;
  final int colorCode;
  final String text;
  final List<LedBar> bars;

  /// `null`, ha nem 30-as parancs vagy hibás.
  static LedMeasurementFrame? tryParse(String command) {
    var c = command.trim();
    if (c.endsWith(',a')) c = c.substring(0, c.length - 2);
    final p = c.split(',');
    if (p.length < 6 || p[0] != '30') return null;
    final mode = int.tryParse(p[1]);
    final level = int.tryParse(p[2]);
    final blink = int.tryParse(p[3]);
    final color = int.tryParse(p[4]);
    if (mode == null || mode < 0 || mode > 2) return null;
    if (level == null || level < 0 || level > 2) return null;
    if (blink == null || color == null || color < 1 || color > 10) return null;
    final bars = <LedBar>[];
    if (p.length > 6) {
      for (final r in p[6].runes.take(ledColumns)) {
        if (r >= 0x30 && r <= 0x38) {
          bars.add((height: r - 0x30, level: LedLevel.normal));
        } else if (r >= 0x41 && r <= 0x49) {
          bars.add((height: r - 0x41, level: LedLevel.warning));
        } else if (r >= 0x4A && r <= 0x52) {
          bars.add((height: r - 0x4A, level: LedLevel.alarm));
        }
      }
    }
    return LedMeasurementFrame(
      layout: LedLayout.values[mode],
      level: LedLevel.values[level],
      blink: blink == 1,
      colorCode: color,
      text: p[5],
      bars: bars,
    );
  }
}

/// A firmware 3×5-ös betűi, oszloponként, a 0. bit a felső sor.
const Map<String, List<int>> ledTinyFont = {
  '0': [0x1F, 0x11, 0x1F],
  '1': [0x12, 0x1F, 0x10],
  '2': [0x1D, 0x15, 0x17],
  '3': [0x15, 0x15, 0x1F],
  '4': [0x07, 0x04, 0x1F],
  '5': [0x17, 0x15, 0x1D],
  '6': [0x1F, 0x15, 0x1D],
  '7': [0x01, 0x01, 0x1F],
  '8': [0x1F, 0x15, 0x1F],
  '9': [0x17, 0x15, 0x1F],
  '.': [0x10],
  '-': [0x04, 0x04, 0x04],
  'k': [0x1F, 0x04, 0x1B],
  'M': [0x1F, 0x02, 0x1F],
};

/// A szöveg kirajzolt pixelei (x, sor) a 16 oszlopba középre igazítva, mint a
/// firmware-ben. [scaleY] 2: dupla magas.
List<(int, int)> ledTinyPixels(String text, {int top = 0, int scaleY = 1}) {
  final glyphs = [
    for (final ch in text.split('').take(5))
      if (ledTinyFont.containsKey(ch)) ledTinyFont[ch]!,
  ];
  var total = 0;
  for (final g in glyphs) {
    total += g.length + 1;
  }
  if (total > 0) total--;
  var x = math.max(0, (ledColumns - total) ~/ 2);
  final out = <(int, int)>[];
  for (final g in glyphs) {
    for (var cx = 0; cx < g.length; cx++) {
      for (var row = 0; row < 5; row++) {
        if (g[cx] & (1 << row) != 0) {
          for (var k = 0; k < scaleY; k++) {
            out.add((x + cx, top + row * scaleY + k));
          }
        }
      }
    }
    x += g.length + 1;
  }
  return out;
}

/// Görgetés: egy pixel 60 ms, egy karakter 6 pixel (mint a firmware).
const ledScrollPixelMs = 60;
const ledBlinkMs = 400;
