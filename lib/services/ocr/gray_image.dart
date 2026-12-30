import 'dart:math' as math;
import 'dart:typed_data';

import '../../models/ocr_profile.dart';

/// 8 bites szürkeárnyalatos kép. Minden felismerő ezt kapja, ezért Androidon
/// és iOS-en ugyanaz az előfeldolgozás fut.
class GrayImage {
  const GrayImage(this.pixels, this.width, this.height);

  final Uint8List pixels;
  final int width;
  final int height;

  /// Elforgatás [turns] negyedfordulattal az óramutató szerint.
  GrayImage rotated(int turns) {
    final t = turns % 4;
    if (t == 0) return this;
    final w = t.isOdd ? height : width;
    final h = t.isOdd ? width : height;
    final out = Uint8List(w * h);
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        final (sx, sy) = _sourceOf(t, x, y, width, height);
        out[y * w + x] = pixels[sy * width + sx];
      }
    }
    return GrayImage(out, w, h);
  }

  /// Keret a kép köré: a szöveg szélére érő kivágást a felismerők rosszul bírják.
  GrayImage padded(int margin) {
    if (margin <= 0 || width == 0 || height == 0) return this;
    final w = width + 2 * margin;
    final h = height + 2 * margin;
    final out = Uint8List(w * h);
    for (var y = 0; y < h; y++) {
      final sy = (y - margin).clamp(0, height - 1);
      for (var x = 0; x < w; x++) {
        final sx = (x - margin).clamp(0, width - 1);
        out[y * w + x] = pixels[sy * width + sx];
      }
    }
    return GrayImage(out, w, h);
  }

  /// Egész számú nagyítás kis kivágáshoz.
  GrayImage enlarged(int factor) {
    if (factor <= 1) return this;
    final w = width * factor;
    final h = height * factor;
    final out = Uint8List(w * h);
    for (var y = 0; y < h; y++) {
      final fy = ((y + 0.5) / factor - 0.5).clamp(0.0, height - 1.0);
      final y0 = fy.floor();
      final y1 = math.min(y0 + 1, height - 1);
      final dy = fy - y0;
      for (var x = 0; x < w; x++) {
        final fx = ((x + 0.5) / factor - 0.5).clamp(0.0, width - 1.0);
        final x0 = fx.floor();
        final x1 = math.min(x0 + 1, width - 1);
        final dx = fx - x0;
        final top = pixels[y0 * width + x0] * (1 - dx) +
            pixels[y0 * width + x1] * dx;
        final bottom = pixels[y1 * width + x0] * (1 - dx) +
            pixels[y1 * width + x1] * dx;
        out[y * w + x] = (top * (1 - dy) + bottom * dy).round();
      }
    }
    return GrayImage(out, w, h);
  }
}

/// Az elforgatott kép (x, y) pontjához tartozó eredeti képpont.
(int, int) _sourceOf(int turns, int x, int y, int srcW, int srcH) =>
    switch (turns) {
      1 => (y, srcH - 1 - x),
      2 => (srcW - 1 - x, srcH - 1 - y),
      3 => (srcW - 1 - y, x),
      _ => (x, y),
    };

/// Egy kameraképből a kijelölt terület, álló helyzetbe forgatva.
///
/// [bytes]: a világosság-sík (YUV Y) vagy BGRA adat, [bytesPerPixel] 1 vagy 4.
/// [turns]: ennyi negyedfordulat állítja fel a szenzor képét. [roi] az álló
/// képre vonatkozik. A nagy kivágást egész számú átlagolással kicsinyíti.
GrayImage cropLuma({
  required Uint8List bytes,
  required int bytesPerRow,
  required int bytesPerPixel,
  required int width,
  required int height,
  required int turns,
  required OcrRoi roi,
  int maxWidth = 960,
}) {
  final t = turns % 4;
  final uprightW = t.isOdd ? height : width;
  final uprightH = t.isOdd ? width : height;
  final left = (roi.left * uprightW).floor().clamp(0, uprightW - 1);
  final top = (roi.top * uprightH).floor().clamp(0, uprightH - 1);
  final cropW = (roi.width * uprightW).round().clamp(1, uprightW - left);
  final cropH = (roi.height * uprightH).round().clamp(1, uprightH - top);
  final step = math.max(1, (math.max(cropW, cropH) / maxWidth).ceil());
  final outW = math.max(1, cropW ~/ step);
  final outH = math.max(1, cropH ~/ step);
  final out = Uint8List(outW * outH);
  for (var y = 0; y < outH; y++) {
    for (var x = 0; x < outW; x++) {
      var sum = 0;
      var n = 0;
      for (var j = 0; j < step; j++) {
        for (var i = 0; i < step; i++) {
          final ux = left + x * step + i;
          final uy = top + y * step + j;
          if (ux >= uprightW || uy >= uprightH) continue;
          final (sx, sy) = _sourceOf(t, ux, uy, width, height);
          final o = sy * bytesPerRow + sx * bytesPerPixel;
          if (o + bytesPerPixel > bytes.length) continue;
          sum += bytesPerPixel >= 3
              ? (bytes[o] * 29 + bytes[o + 1] * 150 + bytes[o + 2] * 77) >> 8
              : bytes[o];
          n++;
        }
      }
      out[y * outW + x] = n == 0 ? 0 : sum ~/ n;
    }
  }
  return GrayImage(out, outW, outH);
}

/// Kontraszt, fényerő és zajszűrés. Az alak nem változik.
GrayImage enhanceImage(
  GrayImage image, {
  double brightness = 0,
  double contrast = 1,
  bool denoise = false,
}) {
  var px = image.pixels;
  if (px.isEmpty) return image;
  if (denoise) px = _median3(px, image.width, image.height);
  final hist = List<int>.filled(256, 0);
  for (final v in px) {
    hist[v]++;
  }
  // Széthúzás az 1. és a 99. percentilis között.
  final cut = px.length ~/ 100;
  var lo = 0;
  for (var acc = hist[0]; acc <= cut && lo < 255;) {
    acc += hist[++lo];
  }
  var hi = 255;
  for (var acc = hist[255]; acc <= cut && hi > 0;) {
    acc += hist[--hi];
  }
  final span = math.max(24, hi - lo);
  final map = Uint8List(256);
  for (var v = 0; v < 256; v++) {
    final stretched = (v - lo) / span;
    final adjusted = (stretched - 0.5) * contrast + 0.5 + brightness;
    map[v] = (adjusted * 255).round().clamp(0, 255);
  }
  final out = Uint8List(px.length);
  for (var i = 0; i < px.length; i++) {
    out[i] = map[px[i]];
  }
  return GrayImage(out, image.width, image.height);
}

Uint8List _median3(Uint8List px, int w, int h) {
  final out = Uint8List.fromList(px);
  final window = List<int>.filled(9, 0);
  for (var y = 1; y < h - 1; y++) {
    for (var x = 1; x < w - 1; x++) {
      var k = 0;
      for (var j = -1; j <= 1; j++) {
        for (var i = -1; i <= 1; i++) {
          window[k++] = px[(y + j) * w + x + i];
        }
      }
      window.sort();
      out[y * w + x] = window[4];
    }
  }
  return out;
}
