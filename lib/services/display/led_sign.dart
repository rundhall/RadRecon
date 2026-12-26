import 'dart:convert';

/// Tájékoztató tábla a LED-kijelzőn (firmware 1.1.20, 31-es parancs).
///
/// `31,<ikon>,<mód>,<szín>,<villog>,<méret>,<px ms>,<szöveg>,a`
///  - ikon: [LedSignIcon] sorszáma (0 = nincs)
///  - mód: [LedSignMode]
///  - szín: a szöveg színe, a TimerSidekick színkódjai (1..10)
///  - villog: 1 = az ikon villog
///  - méret: 1 kicsi (8 pixel magas), 2 magas (16 pixel, normál szélesség),
///    3 nagy (dupla méret)
///  - px ms: a görgetés sebessége, ennyi ezredmásodperc egy pixel (15..250)
///  - szöveg: a parancs maradéka, vessző is lehet benne, UTF-8. A kis `a` a
///    parancs végét jelölné, ezért 0x7F megy helyette.
enum LedSignIcon { none, radiation, biohazard, chemical, toxic, warning, noEntry, info }

enum LedSignMode { icon, text, alternate }

/// A szöveg legfeljebb ennyi UTF-8 bájt (a kijelző 160 bájtos parancsába férjen).
const ledSignMaxBytes = 120;

/// Váltakozó módban ennyi ideig látszik az ikon a szöveg előtt.
const ledSignIconMs = 3000;

/// A sebesség-csúszka fokozatai (ms / pixel), a leglassabbtól a leggyorsabbig.
const ledSignSpeedSteps = [150, 120, 100, 80, 65, 50, 40, 32, 25, 20];
const ledSignDefaultSpeed = 4; // 65 ms: kb. 2,5 karakter másodpercenként

/// Betűméretek: 1 kicsi, 2 magas, 3 nagy.
const ledSignSizes = [1, 2, 3];

/// Egy karakter szélessége pixelben az adott méretnél.
int ledSignCharWidth(int size) => size == 3 ? 12 : 6;

String ledSignCommand({
  required LedSignIcon icon,
  required LedSignMode mode,
  required int colorCode,
  required bool blink,
  required String text,
  int size = 1,
  int pixelMs = 65,
}) {
  final clean = ledSignText(text).replaceAll('a', '\u007f');
  return '31,${icon.index},${mode.index},${colorCode.clamp(1, 10)},'
      '${blink ? 1 : 0},${size.clamp(1, 3)},${pixelMs.clamp(15, 250)},$clean,a';
}

/// A kiírható szöveg: sorvége és vezérlőkarakter nélkül, a bájtkorlátig.
String ledSignText(String text) {
  final buf = StringBuffer();
  var bytes = 0;
  for (final r in text.runes) {
    var c = r;
    if (c == 10 || c == 13 || c == 9) c = 32;
    if (c < 32 || c == 0x7f) continue;
    final s = String.fromCharCode(c);
    final n = utf8.encode(s).length;
    if (bytes + n > ledSignMaxBytes) break;
    bytes += n;
    buf.write(s);
  }
  return buf.toString().trim();
}

/// A 31-es parancs értelmezve (a telefonos kijelzőnek).
class LedSignFrame {
  const LedSignFrame({
    required this.icon,
    required this.mode,
    required this.colorCode,
    required this.blink,
    required this.text,
    this.size = 1,
    this.pixelMs = 65,
  });

  final LedSignIcon icon;
  final LedSignMode mode;
  final int colorCode;
  final bool blink;
  final String text;
  final int size;
  final int pixelMs;

  /// A tényleges mód: ikon nélkül szöveg, szöveg nélkül ikon (mint a firmware).
  LedSignMode get effectiveMode {
    final hasIcon = icon != LedSignIcon.none;
    final hasText = text.isNotEmpty;
    if (mode == LedSignMode.alternate && !hasText) return LedSignMode.icon;
    if (mode == LedSignMode.alternate && !hasIcon) return LedSignMode.text;
    if (mode == LedSignMode.icon && !hasIcon && hasText) return LedSignMode.text;
    return mode;
  }

  static LedSignFrame? tryParse(String command) {
    var c = command;
    if (c.endsWith(',a')) c = c.substring(0, c.length - 2);
    final parts = <String>[];
    var rest = c;
    for (var i = 0; i < 7; i++) {
      final at = rest.indexOf(',');
      if (at < 0) return null;
      parts.add(rest.substring(0, at));
      rest = rest.substring(at + 1);
    }
    if (parts[0].trim() != '31') return null;
    final icon = int.tryParse(parts[1]);
    final mode = int.tryParse(parts[2]);
    final color = int.tryParse(parts[3]);
    final blink = int.tryParse(parts[4]);
    final size = int.tryParse(parts[5]);
    final pixelMs = int.tryParse(parts[6]);
    if (size == null || size < 1 || size > 3) return null;
    if (pixelMs == null || pixelMs < 15 || pixelMs > 250) return null;
    if (icon == null || icon < 0 || icon >= LedSignIcon.values.length) return null;
    if (mode == null || mode < 0 || mode > 2) return null;
    if (color == null || color < 1 || color > 10 || blink == null) return null;
    return LedSignFrame(
      icon: LedSignIcon.values[icon],
      mode: LedSignMode.values[mode],
      colorCode: color,
      blink: blink == 1,
      text: rest.replaceAll('\u007f', 'a'),
      size: size,
      pixelMs: pixelMs,
    );
  }
}

/// A firmware 31-es parancsának ikonjai (1-től számozva), soronként 16 pixel:
/// `.` nem világít, Y sárga, O narancs, R piros, W fehér, B kék, G zöld.
const ledSignIcons = <List<String>>[
  // radiation
  [
    '................',
    '................',
    '...YY......YY...',
    '..YYYY....YYYY..',
    '..YYYY....YYYY..',
    '.YYYYY....YYYYY.',
    '.YYYY..YY..YYYY.',
    '.YYYY.YYYY.YYYY.',
    '......YYYY......',
    '.......YY.......',
    '................',
    '......YYYY......',
    '.....YYYYYY.....',
    '.....YYYYYY.....',
    '.....YYYYYY.....',
    '................',
  ],
  // biohazard
  [
    '................',
    '.....O....O.....',
    '....OO....OO....',
    '....OO....OO....',
    '....OO....OO....',
    '....OOOOOOOO....',
    '...OOOOOOOOOO...',
    '..OOOOO..OOOOO..',
    '.O...OO..OO...O.',
    '.O...OOOOOO...O.',
    '.O....OOOO....O.',
    '.O....OOOO....O.',
    '..O..OOOOOO..O..',
    '...OOO....OOO...',
    '................',
    '................',
  ],
  // chemical
  [
    '................',
    '.....WWWWWW.....',
    '......W..W......',
    '......W..W......',
    '......W..W......',
    '.....W....W.....',
    '....W......W....',
    '....W......W....',
    '...W........W...',
    '...WGGGGGGGGW...',
    '..WGGGGGGGGGGW..',
    '..WGGG.GGGGGGW..',
    '.WGGGGGGGG.GGGW.',
    '.WGGGGGGGGGGGGW.',
    '.WWWWWWWWWWWWWW.',
    '................',
  ],
  // toxic
  [
    '................',
    '.....WWWWWW.....',
    '....WWWWWWWW....',
    '...WWWWWWWWWW...',
    '...WW..WW..WW...',
    '...WW..WW..WW...',
    '...WWWWWWWWWW...',
    '....WWW..WWW....',
    '.....WWWWWW.....',
    '.....W.WW.W.....',
    '................',
    '.WW..........WW.',
    '...WWW....WWW...',
    '......WWWW......',
    '...WWW....WWW...',
    '.WW..........WW.',
  ],
  // warning
  [
    '................',
    '................',
    '.......YY.......',
    '.......YY.......',
    '......YYYY......',
    '.....YY..YY.....',
    '.....YY..YY.....',
    '....YYY..YYY....',
    '....YYY..YYY....',
    '...YYYY..YYYY...',
    '...YYYY..YYYY...',
    '..YYYYYYYYYYYY..',
    '.YYYYYY..YYYYYY.',
    '.YYYYYYYYYYYYYY.',
    'YYYYYYYYYYYYYYYY',
    '................',
  ],
  // noentry
  [
    '................',
    '.....RRRRRR.....',
    '...RRRRRRRRRR...',
    '..RRRRRRRRRRRR..',
    '..RRRRRRRRRRRR..',
    '.RRRRRRRRRRRRRR.',
    '.RRWWWWWWWWWWRR.',
    '.RRWWWWWWWWWWRR.',
    '.RRWWWWWWWWWWRR.',
    '.RRWWWWWWWWWWRR.',
    '.RRRRRRRRRRRRRR.',
    '..RRRRRRRRRRRR..',
    '..RRRRRRRRRRRR..',
    '...RRRRRRRRRR...',
    '.....RRRRRR.....',
    '................',
  ],
  // info
  [
    '................',
    '.....BBBBBB.....',
    '...BBBBBBBBBB...',
    '..BBBBBWWBBBBB..',
    '..BBBBBWWBBBBB..',
    '.BBBBBBBBBBBBBB.',
    '.BBBBBWWWBBBBBB.',
    '.BBBBBBWWBBBBBB.',
    '.BBBBBBWWBBBBBB.',
    '.BBBBBBWWBBBBBB.',
    '.BBBBBBWWBBBBBB.',
    '..BBBBBWWBBBBB..',
    '..BBBBWWWWBBBB..',
    '...BBBBBBBBBB...',
    '.....BBBBBB.....',
    '................',
  ],
];
