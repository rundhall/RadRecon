import 'dart:math' as math;
import 'dart:typed_data';

import 'gray_image.dart';

/// Hétszegmenses számjegyek felismerése tisztán számítással, betűkészlet és
/// modell nélkül.
///
/// Összefüggő foltokat keres, a jobbra dőlő számjegyeket kiegyenesíti, majd
/// számjegyenként a hét szegmens helyét nézi. Az eredmény a kijelzőn látható
/// szöveg. Amit nem ismer fel, azt "?" jelöli, a gyenge vagy a számjegyhez
/// tapadt tizedespontnál pedig a megbízhatóság esik, mert egy elveszett
/// tizedespont nagyságrendi hibát adna.
class SevenSegmentResult {
  const SevenSegmentResult(this.text, this.confidence);

  static const none = SevenSegmentResult('', 0);

  final String text;
  final double confidence;
}

/// Ennél kisebb számjegymagasság alatt nem próbálkozik.
const sevenSegmentMinHeight = 16;

/// Ez alatt a tizedespont már elveszhet, ezért az eredmény bizonytalan.
const _reliableHeight = 28;

const _shears = [0.0, 0.1, 0.18];

/// Bitek felülről lefelé, balról jobbra: a f b g e c d.
const _segments = <int, String>{
  0x77: '0', // 1110111
  0x12: '1', // 0010010
  0x5D: '2', // 1011101
  0x5B: '3', // 1011011
  0x3A: '4', // 0111010
  0x6B: '5', // 1101011
  0x6F: '6', // 1101111
  0x2F: '6', // 0101111, felső vonal nélkül
  0x52: '7', // 1010010
  0x72: '7', // 1110010
  0x7F: '8', // 1111111
  0x7B: '9', // 1111011
  0x7A: '9', // 1111010, alsó vonal nélkül
  0x08: '-', // 0001000
  0x6D: 'E', // 1101101
  0x25: 'L', // 0100101
  0x0C: 'r', // 0001100
  0x0F: 'o', // 0001111
};

class _Blob {
  _Blob(this.points);

  final List<int> points;
}

class _Box {
  const _Box(this.x0, this.y0, this.x1, this.y1);

  final double x0;
  final double y0;
  final double x1;
  final double y1;
}

class _Glyph {
  const _Glyph(this.start, this.end, this.text);

  final double start;
  final double end;
  final String text;

  double get center => (start + end) / 2;
}

/// Felismerés. [bright]: világítanak-e a jelek; null esetén a háttérből dönt.
SevenSegmentResult recognizeSevenSegment(GrayImage image, {bool? bright}) {
  final w = image.width;
  final h = image.height;
  if (w < 8 || h < sevenSegmentMinHeight) return SevenSegmentResult.none;
  final px = _flatten(image.pixels, w, h);

  final hist = List<int>.filled(256, 0);
  for (final v in px) {
    hist[v]++;
  }
  final (threshold, separation) = _otsu(hist, px.length);
  if (separation < 25) return SevenSegmentResult.none;

  var light = bright;
  if (light == null) {
    // A keret mentén a háttér látszik.
    var over = 0;
    for (var x = 0; x < w; x++) {
      if (px[x] > threshold) over++;
      if (px[(h - 1) * w + x] > threshold) over++;
    }
    for (var y = 0; y < h; y++) {
      if (px[y * w] > threshold) over++;
      if (px[y * w + w - 1] > threshold) over++;
    }
    light = over * 2 < 2 * (w + h);
  }

  final mask = Uint8List(w * h);
  var fgSum = 0;
  var bgSum = 0;
  var fgCount = 0;
  for (var i = 0; i < px.length; i++) {
    if ((px[i] > threshold) == light) {
      mask[i] = 1;
      fgSum += px[i];
      fgCount++;
    } else {
      bgSum += px[i];
    }
  }
  final fg = fgSum / math.max(1, fgCount);
  final bg = bgSum / math.max(1, px.length - fgCount);

  final blobs = _withoutUnit(_blobs(mask, w, h), w);
  final reader = _Reader(blobs, px, w, h, fg, bg);
  final results = [for (final s in _shears) reader.read(s)];
  var best = SevenSegmentResult.none;
  for (final r in results) {
    if (r.confidence > best.confidence + 0.02 ||
        (best.text.isEmpty && r.text.isNotEmpty)) {
      best = r;
    }
  }
  // Ha másik dőlésnél más szám vagy egy tizedespont is kijön, nem biztos.
  for (final r in results) {
    if (r.text == best.text) continue;
    final dotOnly = r.confidence >= 0.25 &&
        !best.text.contains('.') &&
        r.text.replaceAll('.', '') == best.text;
    if (r.confidence >= 0.6 || dotOnly) {
      best = SevenSegmentResult(best.text, math.min(best.confidence, 0.3));
    }
  }
  return best;
}

/// Az egyenletes megvilágítás-különbség levonása a szegélyek alapján.
Uint8List _flatten(Uint8List px, int w, int h) {
  int median(List<int> v) => (v..sort())[v.length ~/ 2];
  final left = median([for (var y = 0; y < h; y++) px[y * w]]);
  final right = median([for (var y = 0; y < h; y++) px[y * w + w - 1]]);
  final top = median([for (var x = 0; x < w; x++) px[x]]);
  final bottom = median([for (var x = 0; x < w; x++) px[(h - 1) * w + x]]);
  final gx = (right - left) / math.max(1, w - 1);
  final gy = (bottom - top) / math.max(1, h - 1);
  final out = Uint8List(w * h);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final v = px[y * w + x] - gx * (x - w / 2) - gy * (y - h / 2);
      out[y * w + x] = v.toInt().clamp(0, 255);
    }
  }
  return out;
}

/// Otsu-küszöb, és a két osztály átlagának távolsága.
(int, double) _otsu(List<int> hist, int total) {
  var sum = 0.0;
  for (var i = 0; i < 256; i++) {
    sum += i * hist[i];
  }
  var bgSum = 0.0;
  var bgCount = 0;
  var best = -1.0;
  var threshold = 0;
  var separation = 0.0;
  for (var i = 0; i < 256; i++) {
    bgCount += hist[i];
    if (bgCount == 0) continue;
    final fgCount = total - bgCount;
    if (fgCount == 0) break;
    bgSum += i * hist[i];
    final d = (sum - bgSum) / fgCount - bgSum / bgCount;
    final variance = bgCount.toDouble() * fgCount * d * d;
    if (variance > best) {
      best = variance;
      threshold = i;
      separation = d;
    }
  }
  return (threshold, separation);
}

List<_Blob> _blobs(Uint8List mask, int w, int h) {
  final seen = Uint8List(w * h);
  final out = <_Blob>[];
  final minArea = math.max(6, w * h ~/ 8000);
  for (var start = 0; start < mask.length; start++) {
    if (mask[start] == 0 || seen[start] != 0) continue;
    final stack = [start];
    final points = <int>[];
    seen[start] = 1;
    var x0 = w;
    var x1 = 0;
    var y0 = h;
    var y1 = 0;
    void visit(int j) {
      if (mask[j] != 0 && seen[j] == 0) {
        seen[j] = 1;
        stack.add(j);
      }
    }

    while (stack.isNotEmpty) {
      final i = stack.removeLast();
      points.add(i);
      final x = i % w;
      final y = i ~/ w;
      if (x < x0) x0 = x;
      if (x > x1) x1 = x;
      if (y < y0) y0 = y;
      if (y > y1) y1 = y;
      if (x > 0) visit(i - 1);
      if (x < w - 1) visit(i + 1);
      if (y > 0) visit(i - w);
      if (y < h - 1) visit(i + w);
    }
    if (points.length < minArea) continue;
    // Hosszú, a képszélt érintő folt: a kijelző kerete vagy árnyék.
    final onEdge = x0 == 0 || x1 == w - 1 || y0 == 0 || y1 == h - 1;
    if (onEdge && (x1 - x0 > 0.5 * w || y1 - y0 > 0.9 * h)) continue;
    out.add(_Blob(points));
  }
  return out;
}

/// Egymás mellett álló jel a képen: a foltjai és a határai.
class _Mark {
  _Mark(this.blobs, this.x0, this.y0, this.x1, this.y1);

  final List<_Blob> blobs;
  final int x0;
  int y0;
  int x1;
  int y1;

  int get height => y1 - y0 + 1;
}

/// A szám utáni kisebb betűk (mértékegység) elhagyása. Csak akkor vág, ha a
/// számjegyeknél jóval alacsonyabb jelekből legalább kettő áll a szám után,
/// és rés választja el őket tőle.
List<_Blob> _withoutUnit(List<_Blob> blobs, int w) {
  final boxes = <_Mark>[];
  for (final blob in blobs) {
    var x0 = w;
    var x1 = 0;
    var y0 = blob.points.first ~/ w;
    var y1 = y0;
    for (final p in blob.points) {
      final x = p % w;
      final y = p ~/ w;
      if (x < x0) x0 = x;
      if (x > x1) x1 = x;
      if (y < y0) y0 = y;
      if (y > y1) y1 = y;
    }
    boxes.add(_Mark([blob], x0, y0, x1, y1));
  }
  if (boxes.length < 3) return blobs;
  boxes.sort((a, b) => a.x0.compareTo(b.x0));
  final tallest = boxes.map((b) => b.height).reduce(math.max);
  final join = math.max(1.0, 0.05 * tallest);
  final marks = <_Mark>[];
  for (final b in boxes) {
    if (marks.isNotEmpty && b.x0 - marks.last.x1 <= join) {
      final m = marks.last;
      m.blobs.addAll(b.blobs);
      m.x1 = math.max(m.x1, b.x1);
      m.y0 = math.min(m.y0, b.y0);
      m.y1 = math.max(m.y1, b.y1);
    } else {
      marks.add(b);
    }
  }
  final full = marks.map((m) => m.height).reduce(math.max);
  var cut = marks.length;
  while (cut > 0 && marks[cut - 1].height <= 0.62 * full) {
    cut--;
  }
  if (cut == 0) return blobs;
  // A számhoz tapadó tizedespont még nem az egység.
  while (cut < marks.length &&
      marks[cut].x0 - marks[cut - 1].x1 < 0.2 * full) {
    cut++;
  }
  if (marks.length - cut < 2) return blobs;
  return [for (final m in marks.take(cut)) ...m.blobs];
}

class _Reader {
  _Reader(this.blobs, this.px, this.w, this.h, this.fg, this.bg);

  final List<_Blob> blobs;
  final Uint8List px;
  final int w;
  final int h;
  final double fg;
  final double bg;

  SevenSegmentResult read(double shear) {
    if (blobs.isEmpty) return SevenSegmentResult.none;
    final boxes = <_Box>[];
    for (final blob in blobs) {
      var x0 = double.infinity;
      var y0 = double.infinity;
      var x1 = double.negativeInfinity;
      var y1 = double.negativeInfinity;
      for (final p in blob.points) {
        final y = p ~/ w;
        final x = p % w + shear * (y - h / 2);
        x0 = math.min(x0, x);
        x1 = math.max(x1, x);
        y0 = math.min(y0, y.toDouble());
        y1 = math.max(y1, y.toDouble());
      }
      boxes.add(_Box(x0, y0, x1, y1));
    }
    final allTop = boxes.map((b) => b.y0).reduce(math.min);
    final allBottom = boxes.map((b) => b.y1).reduce(math.max);
    final allHeight = allBottom - allTop + 1;
    if (allHeight < sevenSegmentMinHeight) return SevenSegmentResult.none;

    final dots = <int>[];
    final strokes = <int>[];
    for (var i = 0; i < boxes.length; i++) {
      final bw = boxes[i].x1 - boxes[i].x0 + 1;
      final bh = boxes[i].y1 - boxes[i].y0 + 1;
      final small = bw <= 0.24 * allHeight &&
          bh <= 0.24 * allHeight &&
          math.max(bw, bh) <= 2.2 * math.min(bw, bh);
      (small ? dots : strokes).add(i);
    }
    if (strokes.isEmpty) return SevenSegmentResult.none;

    final top = strokes.map((i) => boxes[i].y0).reduce(math.min);
    final bottom = strokes.map((i) => boxes[i].y1).reduce(math.max);
    final height = bottom - top + 1;
    final gridH = height.toInt();
    final originX = boxes.map((b) => b.x0).reduce(math.min).toInt() - 1;
    final gridW =
        boxes.map((b) => b.x1).reduce(math.max).toInt() - originX + 3;
    final grid = Uint8List(gridW * gridH);
    final columns = List<int>.filled(gridW, 0);
    for (final i in strokes) {
      for (final p in blobs[i].points) {
        final y = p ~/ w;
        final x = (p % w + shear * (y - h / 2)).toInt() - originX;
        final gy = y - top.toInt();
        if (gy < 0 || gy >= gridH || x < 0 || x >= gridW) continue;
        grid[gy * gridW + x] = 1;
        columns[x]++;
      }
    }

    var confidence = height < _reliableHeight ? 0.3 : 1.0;
    final glyphs = <_Glyph>[];
    final marks = <_Glyph>[];
    for (final (start, end) in _runs(columns, 0.045 * height)) {
      // Számjegyhez tapadt tizedespont: a jobb szélen csak lent van folt.
      var e = end;
      bool upperFilled(int x) {
        for (var y = 0; y < (0.74 * gridH).toInt(); y++) {
          if (grid[y * gridW + x] != 0) return true;
        }
        return false;
      }

      while (e > start && !upperFilled(e)) {
        e--;
      }
      var stop = end;
      final tail = end - e;
      if (tail > 0.05 * height && e > start) {
        if (tail >= 0.07 * height) {
          final x = (e + end) / 2 + 1;
          marks.add(_Glyph(x, x, '.'));
        } else {
          confidence = math.min(confidence, 0.3);
        }
        stop = e;
      }
      // Összeért számjegyek: nem találgat.
      if (stop - start + 1 > 0.95 * height) return SevenSegmentResult.none;
      final (text, c) = _digit(grid, gridW, gridH, start, stop);
      glyphs.add(_Glyph(start.toDouble(), stop.toDouble(), text));
      confidence = math.min(confidence, c);
    }

    for (final i in dots) {
      final b = boxes[i];
      final cy = (b.y0 + b.y1) / 2;
      final cx = (b.x0 + b.x1) / 2 - originX;
      if (cy > top + 0.78 * height && cy < bottom + 0.2 * height) {
        marks.add(_Glyph(cx, cx, '.'));
      } else if (cy > top && cy < bottom) {
        // Kettőspont vagy szennyeződés a számjegyek között.
        confidence = math.min(confidence, 0.3);
        marks.add(_Glyph(cx, cx, '?'));
      }
    }

    if (_hasWeakDot(glyphs, marks, shear, originX, top, height)) {
      confidence = math.min(confidence, 0.3);
    }

    final all = [...glyphs, ...marks]
      ..sort((a, b) => a.center.compareTo(b.center));
    return SevenSegmentResult(all.map((g) => g.text).join(), confidence);
  }

  /// Küszöb alatti, de látható folt a számjegyek között, az alapvonalnál.
  bool _hasWeakDot(
    List<_Glyph> glyphs,
    List<_Glyph> marks,
    double shear,
    int originX,
    double top,
    double height,
  ) {
    double level(double x, double from, double to) {
      var m = 0.0;
      final last = math.min(h - 1, (top + to * height).toInt() + 1);
      for (var y = (top + from * height).toInt(); y < last; y++) {
        final cx = (x + originX - shear * (y - h / 2)).toInt();
        if (y < 1 || cx < 1 || cx >= w - 1) continue;
        var sum = 0;
        for (var j = -1; j <= 1; j++) {
          for (var i = -1; i <= 1; i++) {
            sum += px[(y + j) * w + cx + i];
          }
        }
        m = math.max(m, (sum / 9 - bg) / (fg - bg));
      }
      return m;
    }

    for (var i = 0; i + 1 < glyphs.length; i++) {
      final a = glyphs[i].end;
      final b = glyphs[i + 1].start;
      final hasDot = marks.any((m) =>
          m.text == '.' &&
          m.start >= a - 0.1 * height &&
          m.start <= b + 0.1 * height);
      if (hasDot) continue;
      final to = math.min(b - 0.03 * height, a + 0.45 * height);
      for (var x = a + 0.03 * height; x <= to; x += 1) {
        if (level(x, 0.8, 1.02) - level(x, 0.22, 0.42) > 0.16) return true;
      }
    }
    return false;
  }
}

/// A foltos oszlopok szakaszai; a szegmensek közti kis rés nem választ el.
List<(int, int)> _runs(List<int> columns, double maxGap) {
  final gap = math.max(1, maxGap.toInt());
  final out = <(int, int)>[];
  var x = 0;
  while (x < columns.length) {
    if (columns[x] == 0) {
      x++;
      continue;
    }
    final start = x;
    var last = x;
    while (x < columns.length && x - last <= gap) {
      if (columns[x] != 0) last = x;
      x++;
    }
    out.add((start, last));
    x = last + 1;
  }
  return out;
}

(String, double) _digit(Uint8List grid, int gridW, int gridH, int a, int b) {
  final w = b - a + 1;

  // Az oszlopok hányad részében van folt a megadott sávban.
  double across(double x0, double x1, double y0, double y1) {
    final from = (x0 * w).toInt();
    final to = math.max(from + 1, (x1 * w).toInt());
    var hits = 0;
    for (var x = a + from; x < a + to; x++) {
      for (var y = (y0 * gridH).toInt(); y < (y1 * gridH).toInt(); y++) {
        if (grid[y * gridW + x] != 0) {
          hits++;
          break;
        }
      }
    }
    return hits / (to - from);
  }

  // A sorok hányad részében van folt a megadott sávban.
  double down(double x0, double x1, double y0, double y1) {
    final from = (x0 * w).toInt();
    final to = math.max(from + 1, (x1 * w).ceil());
    final top = (y0 * gridH).toInt();
    final bottom = (y1 * gridH).toInt();
    var hits = 0;
    for (var y = top; y < bottom; y++) {
      for (var x = a + from; x < a + to; x++) {
        if (grid[y * gridW + x] != 0) {
          hits++;
          break;
        }
      }
    }
    return hits / math.max(1, bottom - top);
  }

  if (w < 0.30 * gridH) {
    // Keskeny jel: 1-es, ha a felső és az alsó fele is ki van töltve.
    final m = math.min(down(0, 1, 0.12, 0.42), down(0, 1, 0.58, 0.88));
    return m > 0.6 ? ('1', math.min(1.0, m)) : ('?', 0.2);
  }
  final levels = [
    across(0.3, 0.7, 0, 0.24), // a
    down(0, 0.36, 0.2, 0.4), // f
    down(0.64, 1, 0.2, 0.4), // b
    across(0.3, 0.7, 0.38, 0.62), // g
    down(0, 0.36, 0.6, 0.8), // e
    down(0.64, 1, 0.6, 0.8), // c
    across(0.3, 0.7, 0.76, 1), // d
  ];
  var bits = 0;
  var confidence = 1.0;
  for (final v in levels) {
    bits = bits * 2 + (v >= 0.5 ? 1 : 0);
    confidence = math.min(confidence, (v - 0.5).abs() * 2);
  }
  final text = _segments[bits];
  return text == null ? ('?', math.min(confidence, 0.2)) : (text, confidence);
}
