import 'package:flutter/material.dart';

import 'time_series_chart.dart' show TimeSample;

/// A mért érték helyzete a beállított szintekhez képest.
enum LevelState { normal, warning, alarm }

/// Az érték szintje: a riasztási szint elérése piros, a figyelmeztetésié
/// sárga. Hiányzó szint nem számít.
LevelState levelOf(double value, {double? warning, double? alarm}) {
  if (alarm != null && value >= alarm) return LevelState.alarm;
  if (warning != null && value >= warning) return LevelState.warning;
  return LevelState.normal;
}

/// A szintek színei, a kijelzőn és a diagramon ugyanazok.
class LevelColors {
  const LevelColors._();

  static const warning = Color(0xFFF2C400);
  static const onWarning = Color(0xFF2B2300);
  static const alarm = Color(0xFFD32F2F);
  static const onAlarm = Colors.white;

  static Color bar(LevelState s, ColorScheme scheme) => switch (s) {
        LevelState.normal => scheme.primary,
        LevelState.warning => warning,
        LevelState.alarm => alarm,
      };
}

/// Egy érték a kijelző fejlécében (például dózisteljesítmény és beütésszám).
class InstrumentReadout {
  const InstrumentReadout({
    required this.text,
    required this.unit,
    this.state = LevelState.normal,
  });

  /// A kijelzésre formázott érték.
  final String text;
  final String unit;
  final LevelState state;
}

/// Műszerkijelző: felül állapotsáv, alatta a mért érték(ek) nagy számokkal,
/// legalul oszlopdiagram az utolsó mintákról. Az oszlopok színe a minta
/// szintje szerint kék, sárga (figyelmeztetés) vagy piros (riasztás); a
/// szintek szaggatott vonalként is látszanak.
class InstrumentDisplay extends StatelessWidget {
  const InstrumentDisplay({
    super.key,
    required this.title,
    required this.readouts,
    required this.samples,
    required this.unit,
    required this.statusText,
    this.state = LevelState.normal,
    this.warning,
    this.alarm,
    this.nowLabel = 'now',
    this.chartHeight = 190,
  });

  /// A megjelenített csatorna neve (műszer · csatorna).
  final String title;
  final List<InstrumentReadout> readouts;

  /// A diagram mintái, alapegységben, időrendben.
  final List<TimeSample> samples;
  final String unit;

  /// Az állapotsáv szövege (például „Riasztási szint túllépve”).
  final String statusText;
  final LevelState state;
  final double? warning;
  final double? alarm;
  final String nowLabel;
  final double chartHeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final (stripBg, stripFg) = switch (state) {
      LevelState.normal => (scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
      LevelState.warning => (LevelColors.warning, LevelColors.onWarning),
      LevelState.alarm => (LevelColors.alarm, LevelColors.onAlarm),
    };
    final border = switch (state) {
      LevelState.normal => scheme.outlineVariant,
      LevelState.warning => LevelColors.warning,
      LevelState.alarm => LevelColors.alarm,
    };

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border, width: state == LevelState.normal ? 1 : 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Állapotsáv
          Container(
            color: stripBg,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                Icon(
                  switch (state) {
                    LevelState.normal => Icons.sensors,
                    LevelState.warning => Icons.warning_amber_rounded,
                    LevelState.alarm => Icons.notifications_active,
                  },
                  size: 18,
                  color: stripFg,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    statusText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: stripFg,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
          // Mért értékek
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < readouts.length; i++)
                  Expanded(
                    flex: i == 0 ? 3 : 2,
                    child: _ReadoutView(readout: readouts[i], primary: i == 0),
                  ),
              ],
            ),
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 6, 0, 4),
            child: SizedBox(
              height: chartHeight,
              width: double.infinity,
              child: CustomPaint(
                painter: _BarChartPainter(
                  samples: samples,
                  unit: unit,
                  warning: warning,
                  alarm: alarm,
                  nowLabel: nowLabel,
                  normal: LevelColors.bar(LevelState.normal, scheme),
                  grid: scheme.outlineVariant,
                  text: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadoutView extends StatelessWidget {
  const _ReadoutView({required this.readout, required this.primary});

  final InstrumentReadout readout;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = switch (readout.state) {
      LevelState.normal => null,
      // A sárga szöveg világos háttéren nem olvasható: sötétebb árnyalat.
      LevelState.warning => const Color(0xFFB08A00),
      LevelState.alarm => LevelColors.alarm,
    };
    final style = (primary ? theme.textTheme.displayMedium : theme.textTheme.headlineMedium)
        ?.copyWith(fontWeight: FontWeight.w600, color: color, height: 1.1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(readout.text, style: style),
        ),
        Text(
          readout.unit,
          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

String _fmtAxis(double v) {
  final a = v.abs();
  if (a == 0) return '0';
  if (a >= 1e5 || a < 1e-3) return v.toStringAsExponential(0);
  if (a >= 100) return v.toStringAsFixed(0);
  if (a >= 10) return v.toStringAsFixed(1);
  if (a >= 1) return v.toStringAsFixed(2);
  return v.toStringAsPrecision(2);
}

String _fmtAgo(Duration d) {
  final s = d.inSeconds;
  if (s < 120) return '$s';
  final m = d.inMinutes;
  if (m < 60) return '$m:${(s % 60).toString().padLeft(2, '0')}';
  return '${d.inHours}:${(m % 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
}

/// „Szép” felső határ a tengelyhez: 1, 2, 2,5 vagy 5 × 10^n.
double _niceCeil(double v) {
  if (v <= 0) return 1;
  var mag = 1.0;
  while (mag * 10 <= v) {
    mag *= 10;
  }
  while (mag > v) {
    mag /= 10;
  }
  for (final f in const [1.0, 2.0, 2.5, 5.0, 10.0]) {
    if (f * mag >= v) return f * mag;
  }
  return 10 * mag;
}

class _BarChartPainter extends CustomPainter {
  _BarChartPainter({
    required this.samples,
    required this.unit,
    required this.warning,
    required this.alarm,
    required this.nowLabel,
    required this.normal,
    required this.grid,
    required this.text,
  });

  final List<TimeSample> samples;
  final String unit;
  final double? warning;
  final double? alarm;
  final String nowLabel;
  final Color normal, grid, text;

  TextPainter _tp(String s, {Color? color, double size = 10}) => TextPainter(
        text: TextSpan(text: s, style: TextStyle(fontSize: size, color: color ?? text)),
        textDirection: TextDirection.ltr,
      )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    // A tengelyfeliratok jobbra kerülnek, mint a műszeren.
    const left = 6.0, top = 14.0, bottom = 18.0;
    var right = 40.0;
    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    var maxV = 0.0, minV = 0.0;
    for (final s in samples) {
      if (s.value > maxV) maxV = s.value;
      if (s.value < minV) minV = s.value;
    }
    for (final l in [warning, alarm]) {
      if (l != null && l > maxV) maxV = l;
    }
    maxV = _niceCeil(maxV * 1.1);
    if (minV < 0) minV = -_niceCeil(-minV * 1.1);

    // A leghosszabb felirat szerint igazítjuk a jobb margót.
    for (var i = 0; i <= 4; i++) {
      final w = _tp(_fmtAxis(minV + (maxV - minV) * i / 4)).width + 8;
      if (w > right) right = w;
    }
    final plot = Rect.fromLTRB(left, top, size.width - right, size.height - bottom);
    double y(double v) => plot.bottom - plot.height * (v - minV) / (maxV - minV);

    _tp(unit).paint(canvas, Offset(plot.right + 4, 0));
    for (var i = 0; i <= 4; i++) {
      final v = minV + (maxV - minV) * i / 4;
      final yy = y(v);
      canvas.drawLine(Offset(plot.left, yy), Offset(plot.right, yy), gridPaint);
      final tp = _tp(_fmtAxis(v));
      tp.paint(canvas, Offset(plot.right + 4, yy - tp.height / 2));
    }

    if (samples.isNotEmpty) {
      final now = samples.last.time;
      final spanMs = now
          .difference(samples.first.time)
          .inMilliseconds
          .clamp(1000, 1 << 40)
          .toInt();
      // Az oszlopok szélessége a mintaszámból; legalább 1 képpont.
      final n = samples.length;
      final slot = plot.width / (n < 2 ? 1 : n);
      final barW = (slot * 0.8).clamp(1.0, 24.0).toDouble();
      final base = y(0);
      canvas.save();
      canvas.clipRect(plot);
      for (var i = 0; i < n; i++) {
        final s = samples[i];
        final xRight = plot.right - (n - 1 - i) * slot;
        final state = levelOf(s.value, warning: warning, alarm: alarm);
        final color = switch (state) {
          LevelState.normal => normal,
          LevelState.warning => LevelColors.warning,
          LevelState.alarm => LevelColors.alarm,
        };
        final top = y(s.value);
        canvas.drawRect(
          Rect.fromLTRB(xRight - barW, top < base ? top : base, xRight, top < base ? base : top),
          Paint()..color = color,
        );
      }
      canvas.restore();

      // Idő: „ennyi másodperce” a jobb széltől, a legutóbbi minta = most.
      for (var i = 0; i <= 4; i++) {
        final frac = i / 4;
        final ago = Duration(milliseconds: (spanMs * (1 - frac)).round());
        final label = i == 4 ? nowLabel : _fmtAgo(ago);
        final tp = _tp(label);
        final xx = plot.left + plot.width * frac;
        tp.paint(
          canvas,
          Offset((xx - tp.width / 2).clamp(0.0, size.width - tp.width).toDouble(), plot.bottom + 3),
        );
      }
    }

    // Szintvonalak szaggatva, a szint színével.
    for (final (level, color) in [(warning, LevelColors.warning), (alarm, LevelColors.alarm)]) {
      if (level == null) continue;
      final yy = y(level);
      final p = Paint()
        ..color = color
        ..strokeWidth = 1.5;
      for (var xx = plot.left; xx < plot.right; xx += 8) {
        canvas.drawLine(Offset(xx, yy), Offset((xx + 5).clamp(plot.left, plot.right).toDouble(), yy), p);
      }
    }
    canvas.drawRect(plot, gridPaint);
  }

  @override
  bool shouldRepaint(covariant _BarChartPainter old) => true;
}

/// Teljes képernyős műszerkijelző: sötét előlap, mint egy kézi műszeren.
/// Felül állapotsáv, középen nagy, egyenletes szélességű számjegyek, alattuk
/// a további csatornák, lent az oszlopdiagram, a legalján az utolsó esemény.
/// Fekvő helyzetben az érték és a diagram egymás mellé kerül.
class InstrumentPanel extends StatelessWidget {
  const InstrumentPanel({
    super.key,
    required this.title,
    required this.readouts,
    required this.samples,
    required this.unit,
    required this.statusText,
    this.state = LevelState.normal,
    this.warning,
    this.alarm,
    this.nowLabel = 'now',
    this.footer,
    this.running = true,
  });

  final String title;
  final List<InstrumentReadout> readouts;
  final List<TimeSample> samples;
  final String unit;
  final String statusText;
  final LevelState state;
  final double? warning;
  final double? alarm;
  final String nowLabel;

  /// Az utolsó esemény vagy egyéb tájékoztatás a kijelző alján.
  final String? footer;
  final bool running;

  static const _face = Color(0xFF0B0F0E);
  static const _lcd = Color(0xFF7CFFB2);
  static const _dim = Color(0xFF5E7A6C);
  static const _grid = Color(0xFF22302A);

  Color _valueColor(LevelState s) => switch (s) {
        LevelState.normal => _lcd,
        LevelState.warning => LevelColors.warning,
        LevelState.alarm => const Color(0xFFFF5252),
      };

  @override
  Widget build(BuildContext context) {
    final (stripBg, stripFg) = switch (state) {
      LevelState.normal => (const Color(0xFF15201C), _lcd),
      LevelState.warning => (LevelColors.warning, LevelColors.onWarning),
      LevelState.alarm => (LevelColors.alarm, LevelColors.onAlarm),
    };
    final main = readouts.isEmpty ? null : readouts.first;
    final others = readouts.length > 1 ? readouts.sublist(1) : const <InstrumentReadout>[];

    Widget value() => main == null
        ? const SizedBox.shrink()
        : LayoutBuilder(
            builder: (context, c) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: c.maxHeight * 0.62,
                  width: double.infinity,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Text(
                      main.text,
                      style: TextStyle(
                        color: running ? _valueColor(main.state) : _dim,
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        height: 1,
                      ),
                    ),
                  ),
                ),
                Text(
                  main.unit,
                  style: const TextStyle(color: _dim, fontSize: 22, fontWeight: FontWeight.w600),
                ),
                if (others.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 28,
                    runSpacing: 6,
                    children: [
                      for (final o in others)
                        Text.rich(
                          TextSpan(children: [
                            TextSpan(
                              text: o.text,
                              style: TextStyle(
                                color: _valueColor(o.state),
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [FontFeature.tabularFigures()],
                              ),
                            ),
                            TextSpan(
                              text: ' ${o.unit}',
                              style: const TextStyle(color: _dim, fontSize: 16),
                            ),
                          ]),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          );

    Widget chart() => CustomPaint(
          painter: _BarChartPainter(
            samples: samples,
            unit: unit,
            warning: warning,
            alarm: alarm,
            nowLabel: nowLabel,
            normal: const Color(0xFF3DDC97),
            grid: _grid,
            text: _dim,
          ),
        );

    return Container(
      color: _face,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: stripBg,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Icon(
                    switch (state) {
                      LevelState.normal => Icons.sensors,
                      LevelState.warning => Icons.warning_amber_rounded,
                      LevelState.alarm => Icons.notifications_active,
                    },
                    color: stripFg,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      statusText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: stripFg, fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: _dim, fontSize: 14),
              ),
            ),
            Expanded(
              child: OrientationBuilder(
                builder: (context, o) => o == Orientation.landscape
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 5,
                            child: Padding(padding: const EdgeInsets.all(12), child: value()),
                          ),
                          Expanded(
                            flex: 6,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(0, 12, 8, 12),
                              child: chart(),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 5,
                            child: Padding(padding: const EdgeInsets.all(12), child: value()),
                          ),
                          Expanded(
                            flex: 4,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                              child: chart(),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            if (footer != null)
              Container(
                color: const Color(0xFF111816),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  footer!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: _dim, fontSize: 14),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
