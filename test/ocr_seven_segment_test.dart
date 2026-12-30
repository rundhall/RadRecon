import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/models/ocr_profile.dart';
import 'package:rad_recon/services/ocr/gray_image.dart';
import 'package:rad_recon/services/ocr/seven_segment.dart';

const _lit = {
  '0': 'abcdef',
  '1': 'bc',
  '2': 'abged',
  '3': 'abgcd',
  '4': 'fgbc',
  '5': 'afgcd',
  '6': 'afgedc',
  '7': 'abc',
  '8': 'abcdefg',
  '9': 'abcdfg',
};

/// Hétszegmenses kijelző rajza. [led]: világos jelek sötét alapon; [slant]: a
/// számjegyek jobbra dőlése; [dot]: a tizedespont fényessége (1 = teljes).
GrayImage _display(
  String text, {
  int h = 80,
  bool led = false,
  double slant = 0,
  int noise = 0,
  double dot = 1,
}) {
  final w = (h * 0.55).round();
  final t = math.max(2, (h * 0.12).round());
  final gap = math.max(1, (h * 0.025).round());
  final pitch = (w * 1.45).round();
  final pad = (h * 0.4).round();
  final digits = text.replaceAll('.', '').length;
  final width = 2 * pad + pitch * digits;
  final height = 2 * pad + h;
  final bg = led ? 25 : 170;
  final fg = led ? 220 : 45;
  final px = Uint8List(width * height)..fillRange(0, width * height, bg);
  final random = math.Random(1);

  void rect(num x0, num y0, num x1, num y1, [double strength = 1]) {
    for (var y = y0.round(); y < y1.round(); y++) {
      final shift = (slant * (y - height / 2)).round();
      for (var x = x0.round(); x < x1.round(); x++) {
        final xx = x - shift;
        if (xx < 0 || xx >= width || y < 0 || y >= height) continue;
        px[y * width + xx] = (bg + (fg - bg) * strength).round();
      }
    }
  }

  var x = pad;
  final top = pad;
  final mid = pad + h / 2;
  final bottom = pad + h;
  for (final c in text.split('')) {
    if (c == '.') {
      final cx = x - pitch + w + (pitch - w) / 2;
      rect(cx - t / 2, bottom - t, cx + t / 2, bottom, dot);
      continue;
    }
    for (final s in _lit[c]!.split('')) {
      switch (s) {
        case 'a':
          rect(x + gap + t, top, x + w - gap - t, top + t);
        case 'g':
          rect(x + gap + t, mid - t / 2, x + w - gap - t, mid + t / 2);
        case 'd':
          rect(x + gap + t, bottom - t, x + w - gap - t, bottom);
        case 'f':
          rect(x, top + gap, x + t, mid - gap);
        case 'b':
          rect(x + w - t, top + gap, x + w, mid - gap);
        case 'e':
          rect(x, mid + gap, x + t, bottom - gap);
        case 'c':
          rect(x + w - t, mid + gap, x + w, bottom - gap);
      }
    }
    x += pitch;
  }
  if (noise > 0) {
    for (var i = 0; i < px.length; i++) {
      px[i] = (px[i] + random.nextInt(2 * noise + 1) - noise).clamp(0, 255);
    }
  }
  return GrayImage(px, width, height);
}

void main() {
  test('minden számjegy, LCD és LED', () {
    for (final led in [false, true]) {
      for (final text in ['0123', '4567', '89', '0.15', '12.34', '7']) {
        final r = recognizeSevenSegment(_display(text, led: led));
        expect(r.text, text, reason: 'led=$led');
        expect(r.confidence, greaterThan(0.6), reason: '$text led=$led');
      }
    }
  });

  test('dőlt számjegyek és zaj', () {
    for (final slant in [0.08, 0.14]) {
      final r = recognizeSevenSegment(
          _display('258.6', led: true, slant: slant, noise: 12));
      expect(r.text, '258.6', reason: 'dőlés $slant');
    }
  });

  test('a szám utáni kisebb egységet kihagyja', () {
    for (final led in [false, true]) {
      final number = _display('0.15', led: led);
      final unit = _display('555', h: 32, led: led);
      // Az egység a számjegyek alapvonalán áll.
      final w = number.width + unit.width;
      final px = Uint8List(w * number.height)
        ..fillRange(0, w * number.height, led ? 25 : 170);
      for (var y = 0; y < number.height; y++) {
        for (var x = 0; x < number.width; x++) {
          px[y * w + x] = number.pixels[y * number.width + x];
        }
      }
      final shift = (32 + 80) - (13 + 32);
      for (var y = 0; y < unit.height; y++) {
        for (var x = 0; x < unit.width; x++) {
          final to = y + shift;
          if (to >= number.height) continue;
          px[to * w + number.width + x] = unit.pixels[y * unit.width + x];
        }
      }
      final r = recognizeSevenSegment(GrayImage(px, w, number.height));
      expect(r.text, '0.15', reason: 'led=$led');
      expect(r.confidence, greaterThan(0.6), reason: 'led=$led');
    }
  });

  test('túl kicsi számjegynél nem ad megbízható számot', () {
    expect(recognizeSevenSegment(_display('2.279', h: 24)).confidence,
        lessThan(0.5));
  });

  test('halvány tizedespontnál nem ad megbízható számot', () {
    final r = recognizeSevenSegment(_display('12.5', dot: 0.4));
    expect(r.text == '12.5' || r.confidence < 0.5, isTrue,
        reason: '${r.text} ${r.confidence}');
  });

  test('üres vagy túl kicsi kép', () {
    final flat = GrayImage(Uint8List(100 * 50), 100, 50);
    expect(recognizeSevenSegment(flat).text, isEmpty);
    expect(recognizeSevenSegment(_display('12', h: 8)).confidence,
        lessThan(0.5));
  });

  test('kivágás: a szenzor elforgatása és a sorkitöltés', () {
    // Álló 3×4-es kép, 0..11 számozva.
    final upright = GrayImage(
        Uint8List.fromList([for (var i = 0; i < 12; i++) i]), 3, 4);
    for (var turns = 0; turns < 4; turns++) {
      // A szenzor képe az álló kép visszaforgatva, 5 bájt sorkitöltéssel.
      final sensor = upright.rotated(4 - turns);
      final stride = sensor.width + 5;
      final bytes = Uint8List(stride * sensor.height);
      for (var y = 0; y < sensor.height; y++) {
        for (var x = 0; x < sensor.width; x++) {
          bytes[y * stride + x] = sensor.pixels[y * sensor.width + x];
        }
      }
      final crop = cropLuma(
        bytes: bytes,
        bytesPerRow: stride,
        bytesPerPixel: 1,
        width: sensor.width,
        height: sensor.height,
        turns: turns,
        roi: const OcrRoi(0, 0, 1, 1),
      );
      expect((crop.width, crop.height), (3, 4), reason: '$turns');
      expect(crop.pixels, upright.pixels, reason: '$turns');
    }
  });

  test('kontraszt széthúzása halvány képen', () {
    final dim = GrayImage(
        Uint8List.fromList([for (var i = 0; i < 400; i++) i.isEven ? 100 : 140]),
        20,
        20);
    final out = enhanceImage(dim);
    expect(out.pixels.reduce(math.min), 0);
    expect(out.pixels.reduce(math.max), 255);
  });
}
