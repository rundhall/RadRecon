import 'dart:async';

import 'package:flutter/material.dart';

import '../services/display/led_frame.dart';
import '../services/display/led_sign.dart';

/// A választható színek a színkódjaikkal. A 10-es (lila) nincs köztük: a
/// kijelzőn alig különbözik a 7-es rózsaszíntől.
const ledPickerColorCodes = [1, 2, 3, 4, 5, 6, 7, 8, 9];

/// A választható szín, ha egy régi beállítás a 10-est tárolta.
int ledPickerColor(int code) => ledPickerColorCodes.contains(code) ? code : 7;

/// A TimerSidekick színkódjai (1..10) a képernyőn.
const ledColorCodes = <int, Color>{
  1: Color(0xFFEDEDED),
  2: Color(0xFF3D6BFF),
  3: Color(0xFFFF3B30),
  4: Color(0xFF34C759),
  5: Color(0xFFFFD60A),
  6: Color(0xFF32D2F5),
  7: Color(0xFFFF4FD8),
  8: Color(0xFFFF9F0A),
  9: Color(0xFFFF6FA0),
  10: Color(0xFFB45CFF),
};

const _ledYellow = Color(0xFFFFD60A);
const _ledRed = Color(0xFFFF3B30);

/// A 16×16-os LED-mátrix képe: pontosan azt rajzolja, amit a firmware a
/// 30-as parancsra. A görgető szöveg a képernyő betűjével megy, ugyanolyan
/// sebességgel.
class LedMatrixView extends StatefulWidget {
  const LedMatrixView({
    super.key,
    this.frame,
    this.sign,
    this.on = true,
    this.brightness = 255,
    this.quarterTurns = 0,
  });

  /// Fényerő (1..255, 13-as parancs) és forgatás (0..3, 17-es parancs).
  final int brightness;
  final int quarterTurns;

  /// Mért érték (30-as parancs). Ha [sign] is van, a tábla látszik.
  final LedMeasurementFrame? frame;

  /// Tájékoztató tábla (31-es parancs).
  final LedSignFrame? sign;
  final bool on;

  @override
  State<LedMatrixView> createState() => _LedMatrixViewState();
}

class _LedMatrixViewState extends State<LedMatrixView> {
  Timer? _timer;
  final Stopwatch _clock = Stopwatch()..start();
  Object? _layout;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(LedMatrixView old) {
    super.didUpdateWidget(old);
    _sync();
  }

  bool get _animated {
    if (!widget.on) return false;
    final g = widget.sign;
    if (g != null) {
      return g.effectiveMode != LedSignMode.icon || g.blink;
    }
    final f = widget.frame;
    if (f == null) return false;
    return f.layout == LedLayout.scroll || (f.blink && f.level == LedLevel.alarm);
  }

  void _sync() {
    final g = widget.sign;
    final Object? layout = g != null ? (g.icon, g.effectiveMode) : widget.frame?.layout;
    if (layout != _layout) {
      _layout = layout;
      _clock.reset();
    }
    if (_animated) {
      _timer ??= Timer.periodic(
        const Duration(milliseconds: 40),
        (_) => setState(() {}),
      );
    } else {
      _timer?.cancel();
      _timer = null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF050505),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(8),
        child: RotatedBox(
          quarterTurns: widget.quarterTurns,
          child: Opacity(
            // Teljesen sötétre nem megy, hogy a telefonon látszódjon.
            opacity: 0.25 + 0.75 * (widget.brightness.clamp(1, 255) / 255),
            child: CustomPaint(
          painter: _LedPainter(
            frame: widget.on && widget.sign == null ? widget.frame : null,
            sign: widget.on ? widget.sign : null,
            ms: _clock.elapsedMilliseconds,
          ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LedPainter extends CustomPainter {
  _LedPainter({required this.frame, required this.ms, this.sign});

  final LedMeasurementFrame? frame;
  final LedSignFrame? sign;
  final int ms;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.shortestSide / ledColumns;
    final r = cell * 0.38;
    final off = Paint()..color = const Color(0xFF1A1A1A);
    final lit = <(int, int), Color>{};
    final f = frame;
    String? scroll;
    Color scrollColor = Colors.white;
    int? scrollStep;
    var scrollSize = 1;
    final g = sign;
    if (g != null) {
      final hidden = g.blink && (ms ~/ ledBlinkMs).isOdd;
      final span = g.text.length * ledSignCharWidth(g.size) + ledColumns;
      final px = g.pixelMs;
      var showIcon = false;
      var step = -1;
      switch (g.effectiveMode) {
        case LedSignMode.icon:
          showIcon = !hidden;
        case LedSignMode.text:
          if (g.text.isNotEmpty) step = (ms ~/ px) % span;
        case LedSignMode.alternate:
          final cycle = ledSignIconMs + span * px;
          final at = ms % cycle;
          if (at < ledSignIconMs) {
            showIcon = !hidden;
          } else {
            step = (at - ledSignIconMs) ~/ px;
          }
      }
      if (showIcon && g.icon != LedSignIcon.none) {
        final rows = ledSignIcons[g.icon.index - 1];
        for (var y = 0; y < ledColumns; y++) {
          for (var x = 0; x < ledColumns; x++) {
            final c = _iconColor(rows[y][x]);
            if (c != null) lit[(x, y)] = c;
          }
        }
      }
      if (step >= 0) {
        scroll = g.text;
        scrollColor = ledColorCodes[g.colorCode] ?? Colors.white;
        scrollStep = step;
        scrollSize = g.size;
      }
    }
    if (f != null) {
      final normal = ledColorCodes[f.colorCode] ?? ledColorCodes[4]!;
      final color = switch (f.level) {
        LedLevel.alarm => _ledRed,
        LedLevel.warning => _ledYellow,
        LedLevel.normal => normal,
      };
      final hidden = f.blink && f.level == LedLevel.alarm && (ms ~/ ledBlinkMs).isOdd;
      switch (f.layout) {
        case LedLayout.valueBars:
          if (!hidden) {
            for (final p in ledTinyPixels(f.text, top: 1)) {
              lit[p] = color;
            }
          }
          final n = f.bars.length;
          for (var i = 0; i < n; i++) {
            final b = f.bars[i];
            final bc = switch (b.level) {
              LedLevel.alarm => _ledRed,
              LedLevel.warning => _ledYellow,
              LedLevel.normal => normal,
            };
            final x = ledColumns - n + i;
            for (var k = 0; k < b.height; k++) {
              lit[(x, 15 - k)] = bc;
            }
          }
        case LedLayout.bigValue:
          if (!hidden) {
            for (final p in ledTinyPixels(f.text, top: 3, scaleY: 2)) {
              lit[p] = color;
            }
          }
        case LedLayout.valueUnit:
          if (!hidden) {
            for (final p in ledTinyPixels(f.text, top: 0, scaleY: 2)) {
              lit[p] = color;
            }
          }
          for (final p in ledUnitPixels(f.unit, top: 11)) {
            lit[p] = color;
          }
        case LedLayout.scroll:
          if (!hidden) {
            scroll = f.text;
            scrollColor = color;
          }
      }
    }
    for (var y = 0; y < ledColumns; y++) {
      for (var x = 0; x < ledColumns; x++) {
        final c = lit[(x, y)];
        final center = Offset((x + 0.5) * cell, (y + 0.5) * cell);
        if (c == null) {
          canvas.drawCircle(center, r, off);
        } else {
          canvas.drawCircle(center, r * 1.15, Paint()..color = c);
        }
      }
    }
    final text = scroll;
    if (text != null) {
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: scrollColor,
            fontSize: cell * 7.5 * (scrollSize == 1 ? 1 : 2),
            height: 1,
            fontWeight: FontWeight.w700,
            fontFamily: 'monospace',
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();
      // Mint a firmware: karakterenként 6 pixel, jobbról be, balra ki.
      final charPx = ledSignCharWidth(scrollSize);
      final span = text.length * charPx + ledColumns;
      final step = scrollStep ?? (ms ~/ ledScrollPixelMs) % span;
      final widthCells = tp.width / cell;
      final scale = text.isEmpty ? 1.0 : (text.length * charPx) / widthCells;
      canvas.save();
      canvas.clipRect(Offset.zero & Size(cell * ledColumns, cell * ledColumns));
      // Mint a firmware: kicsinél 8 pixeles sor középen, magasnál és nagynál a teljes magasság.
      canvas.translate((ledColumns - step) * cell, (scrollSize == 1 ? 4 : 0.5) * cell);
      canvas.scale(scale.clamp(0.25, 2.0), 1);
      tp.paint(canvas, Offset.zero);
      canvas.restore();
    }
  }

  static Color? _iconColor(String c) => switch (c) {
        'Y' => _ledYellow,
        'O' => const Color(0xFFFF9F0A),
        'R' => _ledRed,
        'W' => const Color(0xFFEDEDED),
        'B' => const Color(0xFF3D6BFF),
        'G' => const Color(0xFF34C759),
        _ => null,
      };

  @override
  bool shouldRepaint(_LedPainter old) =>
      old.frame != frame || old.sign != sign || old.ms != ms;
}
