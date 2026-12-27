import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../services/display/led_frame.dart';
import '../services/display/led_sign.dart';
import 'led_matrix_view.dart' show ledColorCodes;

const _yellow = Color(0xFFFFD60A);
const _red = Color(0xFFFF3B30);

/// A telefonos kijelző „normál” képe: a LED-kijelzőnek szóló parancsokat
/// (30 mért érték, 31 tábla) a telefon képernyőjéhez illően rajzolja: vektoros
/// jelek, nagy számok, a képernyő teljes szélességében futó szöveg. Az
/// időzítés (villogás, váltakozás, görgetés hossza) ugyanaz, mint a LED-en.
class PhoneDisplayView extends StatefulWidget {
  const PhoneDisplayView({
    super.key,
    this.frame,
    this.sign,
    this.on = true,
    this.brightness = 255,
    this.quarterTurns = 0,
  });

  final LedMeasurementFrame? frame;
  final LedSignFrame? sign;
  final bool on;
  final int brightness;
  final int quarterTurns;

  @override
  State<PhoneDisplayView> createState() => _PhoneDisplayViewState();
}

class _PhoneDisplayViewState extends State<PhoneDisplayView> {
  Timer? _timer;
  final Stopwatch _clock = Stopwatch()..start();
  Object? _key;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(PhoneDisplayView old) {
    super.didUpdateWidget(old);
    _sync();
  }

  bool get _animated {
    if (!widget.on) return false;
    final g = widget.sign;
    if (g != null) return g.effectiveMode != LedSignMode.icon || g.blink;
    final f = widget.frame;
    if (f == null) return false;
    return f.layout == LedLayout.scroll || (f.blink && f.level == LedLevel.alarm);
  }

  void _sync() {
    final g = widget.sign;
    final Object? key = g != null ? (g.icon, g.effectiveMode, g.text) : widget.frame?.layout;
    if (key != _key) {
      _key = key;
      _clock.reset();
    }
    if (_animated) {
      _timer ??= Timer.periodic(const Duration(milliseconds: 33), (_) => setState(() {}));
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
    final ms = _clock.elapsedMilliseconds;
    Widget child = const SizedBox.expand();
    if (widget.on) {
      final g = widget.sign;
      final f = widget.frame;
      if (g != null) {
        child = _buildSign(g, ms);
      } else if (f != null) {
        child = _buildMeasurement(f, ms);
      }
    }
    return RotatedBox(
      quarterTurns: widget.quarterTurns,
      child: Opacity(
        opacity: 0.25 + 0.75 * (widget.brightness.clamp(1, 255) / 255),
        child: ColoredBox(color: Colors.black, child: child),
      ),
    );
  }

  Widget _buildSign(LedSignFrame g, int ms) {
    final hidden = g.blink && (ms ~/ ledBlinkMs).isOdd;
    // Ugyanannyi idő alatt fut végig, mint a LED-en.
    final scrollMs = (g.text.length * ledSignCharWidth(g.size) + ledColumns) * g.pixelMs;
    final color = ledColorCodes[g.colorCode] ?? Colors.white;
    Widget icon() => hidden || g.icon == LedSignIcon.none
        ? const SizedBox.expand()
        : Center(
            child: FractionallySizedBox(
              widthFactor: 0.8,
              heightFactor: 0.8,
              child: FittedBox(child: SignIcon(icon: g.icon, size: 200)),
            ),
          );
    switch (g.effectiveMode) {
      case LedSignMode.icon:
        return icon();
      case LedSignMode.text:
        if (g.text.isEmpty) return const SizedBox.expand();
        return _Marquee(text: g.text, color: color, progress: (ms % scrollMs) / scrollMs);
      case LedSignMode.alternate:
        final cycle = ledSignIconMs + scrollMs;
        final at = ms % cycle;
        if (at < ledSignIconMs) return icon();
        return _Marquee(text: g.text, color: color, progress: (at - ledSignIconMs) / scrollMs);
    }
  }

  Widget _buildMeasurement(LedMeasurementFrame f, int ms) {
    final normal = ledColorCodes[f.colorCode] ?? ledColorCodes[4]!;
    final color = switch (f.level) {
      LedLevel.alarm => _red,
      LedLevel.warning => _yellow,
      LedLevel.normal => normal,
    };
    final hidden = f.blink && f.level == LedLevel.alarm && (ms ~/ ledBlinkMs).isOdd;
    final value = f.text.startsWith('.') ? '0${f.text}' : f.text;
    Widget big(double factor) => hidden
        ? const SizedBox.expand()
        : Center(
            child: FractionallySizedBox(
              widthFactor: 0.92,
              heightFactor: factor,
              child: FittedBox(
                child: Text(
                  value,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    height: 1,
                  ),
                ),
              ),
            ),
          );
    switch (f.layout) {
      case LedLayout.bigValue:
        return big(0.7);
      case LedLayout.valueUnit:
        // A kijelző betűkészletében nincs µ: visszaírjuk.
        final unit = f.unit.startsWith('u') ? 'µ${f.unit.substring(1)}' : f.unit;
        return Column(
          children: [
            Expanded(flex: 3, child: big(0.85)),
            Expanded(
              child: Center(
                child: FractionallySizedBox(
                  widthFactor: 0.7,
                  heightFactor: 0.7,
                  child: FittedBox(
                    child: Text(
                      unit,
                      style: TextStyle(color: color, fontWeight: FontWeight.w600, height: 1),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case LedLayout.valueBars:
        return Column(
          children: [
            Expanded(flex: 5, child: big(0.85)),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                child: CustomPaint(
                  size: Size.infinite,
                  painter: _BarsPainter(bars: f.bars, normal: normal),
                ),
              ),
            ),
          ],
        );
      case LedLayout.scroll:
        if (hidden) return const SizedBox.expand();
        final scrollMs = (f.text.length * 6 + ledColumns) * ledScrollPixelMs;
        return _Marquee(text: f.text, color: color, progress: (ms % scrollMs) / scrollMs);
    }
  }
}

/// A képernyő teljes szélességében jobbról balra futó szöveg. [progress]
/// 0-nál a szöveg épp belép jobbról, 1-nél épp kiment balra.
class _Marquee extends StatelessWidget {
  const _Marquee({required this.text, required this.color, required this.progress});

  final String text;
  final Color color;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final fontSize = math.min(c.maxHeight * 0.45, c.maxWidth * 0.35);
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700, height: 1),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();
      final travel = c.maxWidth + tp.width;
      final x = c.maxWidth - travel * progress.clamp(0.0, 1.0);
      return ClipRect(
        child: Stack(
          children: [
            Positioned(
              left: x,
              top: (c.maxHeight - tp.height) / 2,
              child: Text(
                text,
                maxLines: 1,
                softWrap: false,
                style: TextStyle(
                  color: color,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _BarsPainter extends CustomPainter {
  _BarsPainter({required this.bars, required this.normal});

  final List<LedBar> bars;
  final Color normal;

  @override
  void paint(Canvas canvas, Size size) {
    if (bars.isEmpty) return;
    final slot = size.width / ledColumns;
    final w = slot * 0.7;
    final n = bars.length;
    for (var i = 0; i < n; i++) {
      final b = bars[i];
      if (b.height == 0) continue;
      final h = size.height * b.height / ledBarHeight;
      final x = (ledColumns - n + i) * slot + (slot - w) / 2;
      final paint = Paint()
        ..color = switch (b.level) {
          LedLevel.alarm => _red,
          LedLevel.warning => _yellow,
          LedLevel.normal => normal,
        };
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, size.height - h, w, h),
          Radius.circular(w * 0.15),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_BarsPainter old) => old.bars != bars || old.normal != normal;
}

/// A tábla jelei vektorosan, a figyelmeztető táblák szokásos színeivel.
class SignIcon extends StatelessWidget {
  const SignIcon({super.key, required this.icon, this.size = 96});

  final LedSignIcon icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    switch (icon) {
      case LedSignIcon.none:
        return SizedBox(width: size, height: size);
      case LedSignIcon.chemical:
        return Icon(Icons.science, size: size, color: const Color(0xFF34C759));
      case LedSignIcon.warning:
        return Icon(Icons.warning_rounded, size: size, color: _yellow);
      case LedSignIcon.noEntry:
        return Icon(Icons.do_not_disturb_on, size: size, color: _red);
      case LedSignIcon.info:
        return Icon(Icons.info, size: size, color: const Color(0xFF3D8BFF));
      case LedSignIcon.radiation:
      case LedSignIcon.biohazard:
      case LedSignIcon.toxic:
        return CustomPaint(size: Size.square(size), painter: _SignPainter(icon));
    }
  }
}

class _SignPainter extends CustomPainter {
  _SignPainter(this.icon);

  final LedSignIcon icon;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2;
    final c = Offset(size.width / 2, size.height / 2);
    switch (icon) {
      case LedSignIcon.radiation:
        _radiation(canvas, c, r);
      case LedSignIcon.biohazard:
        _biohazard(canvas, c, r);
      case LedSignIcon.toxic:
        _toxic(canvas, c, r);
      default:
        break;
    }
  }

  /// Sugárveszély: fekete háromlevelű jel sárga korongon.
  void _radiation(Canvas canvas, Offset c, double r) {
    canvas.drawCircle(c, r, Paint()..color = _yellow);
    final black = Paint()..color = Colors.black;
    canvas.drawCircle(c, r * 0.15, black);
    final inner = r * 0.25, outer = r * 0.85;
    // Felül kettő, alul egy lapát, 60° szélesek.
    for (final mid in const [-150.0, -30.0, 90.0]) {
      final a0 = (mid - 30) * math.pi / 180;
      const sweep = 60 * math.pi / 180;
      final p = Path()
        ..arcTo(Rect.fromCircle(center: c, radius: outer), a0, sweep, true)
        ..arcTo(Rect.fromCircle(center: c, radius: inner), a0 + sweep, -sweep, false)
        ..close();
      canvas.drawPath(p, black);
    }
  }

  /// Biológiai veszély: három nyitott gyűrű és a középső kör, narancssárgán.
  void _biohazard(Canvas canvas, Offset c, double r) {
    var shape = Path();
    for (final deg in const [-90.0, 30.0, 150.0]) {
      final a = deg * math.pi / 180;
      final dir = Offset(math.cos(a), math.sin(a));
      final lobe = Path()..addOval(Rect.fromCircle(center: c + dir * (r * 0.36), radius: r * 0.44));
      final hole = Path()..addOval(Rect.fromCircle(center: c + dir * (r * 0.48), radius: r * 0.33));
      shape = Path.combine(PathOperation.union, shape, Path.combine(PathOperation.difference, lobe, hole));
    }
    final ring = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: c, radius: r * 0.34)),
      Path()..addOval(Rect.fromCircle(center: c, radius: r * 0.24)),
    );
    shape = Path.combine(PathOperation.union, shape, ring);
    shape = Path.combine(
      PathOperation.difference,
      shape,
      Path()..addOval(Rect.fromCircle(center: c, radius: r * 0.12)),
    );
    canvas.drawPath(shape, Paint()..color = const Color(0xFFFF9F0A));
  }

  /// Mérgező anyag: koponya keresztbe tett csontokkal, fehéren.
  void _toxic(Canvas canvas, Offset c, double r) {
    final white = Paint()..color = const Color(0xFFEDEDED);
    final bone = Paint()
      ..color = const Color(0xFFEDEDED)
      ..strokeWidth = r * 0.13
      ..strokeCap = StrokeCap.round;
    final bc = c + Offset(0, r * 0.45);
    canvas.drawLine(bc + Offset(-r * 0.75, -r * 0.3), bc + Offset(r * 0.75, r * 0.3), bone);
    canvas.drawLine(bc + Offset(-r * 0.75, r * 0.3), bc + Offset(r * 0.75, -r * 0.3), bone);
    final head = c + Offset(0, -r * 0.2);
    canvas.drawCircle(head, r * 0.55, white);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: head + Offset(0, r * 0.5), width: r * 0.6, height: r * 0.32),
        Radius.circular(r * 0.08),
      ),
      white,
    );
    final black = Paint()..color = Colors.black;
    canvas.drawCircle(head + Offset(-r * 0.22, -r * 0.02), r * 0.15, black);
    canvas.drawCircle(head + Offset(r * 0.22, -r * 0.02), r * 0.15, black);
    final nose = Path()
      ..moveTo(head.dx, head.dy + r * 0.12)
      ..lineTo(head.dx - r * 0.07, head.dy + r * 0.25)
      ..lineTo(head.dx + r * 0.07, head.dy + r * 0.25)
      ..close();
    canvas.drawPath(nose, black);
  }

  @override
  bool shouldRepaint(_SignPainter old) => old.icon != icon;
}
