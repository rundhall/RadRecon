import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'phone_display.dart';
import 'phone_display_view.dart';
import 'traffic_icon_view.dart';
import 'traffic_icons.dart';

/// A telefonos kijelző kis feliratai az app nyelvén (a képhez nem kell más
/// szöveg, mint a LED-kijelzőn).
class PhoneDisplayLabels {
  const PhoneDisplayLabels({
    required this.pdShot,
    required this.pdGame,
    required this.pdScore,
    required this.pdExclusions,
    required this.pdTimeout,
    required this.pdLap,
    required this.pdTotal,
    required this.pdLaps,
    required this.pdTimeOfDay,
  });

  final String pdShot;
  final String pdGame;
  final String pdScore;
  final String pdExclusions;
  final String pdTimeout;
  final String pdLap;
  final String pdTotal;
  final String pdLaps;
  final String pdTimeOfDay;
}

/// A telefonos kijelző képe: ugyanazt mutatja, mint a LED-kijelző a kapott
/// parancsok szerint (idő, meccs, napszak, azonosító, mért érték, tábla,
/// lámpa), a telefon képernyőjéhez illően.
/// A kijelző képe: egy érték teljes méretben, vagy minden egyszerre.
class PhoneDisplayFace extends StatelessWidget {
  const PhoneDisplayFace({
    super.key,
    required this.display,
    required this.now,
    required this.everything,
    required this.labels,
    this.dimDigits = true,
  });

  final PhoneDisplay display;

  /// A kis feliratok az app nyelvén.
  final PhoneDisplayLabels labels;
  final int now;
  final bool everything;

  /// A fényerőt a számok színe követi (ha a háttérvilágítás nem állítható).
  final bool dimDigits;

  static const _second = Color(0xFF5AA5FF);

  /// A LED-kijelző színkódjai, telefonra világosítva.
  static Color color(int code) => switch (code) {
        2 => const Color(0xFF4F7DFF),
        3 => const Color(0xFFFF3B30),
        4 => const Color(0xFF34E05A),
        5 => const Color(0xFFFFE83D),
        6 => const Color(0xFF4DE6FF),
        7 => const Color(0xFFFF6FD8),
        8 => const Color(0xFFFFA01E),
        9 => const Color(0xFFFF5FA2),
        10 => const Color(0xFFC07BFF),
        _ => Colors.white,
      };

  static String _two(int v) => v.toString().padLeft(2, '0');

  static String minutes(int seconds) {
    final h = seconds ~/ 3600;
    final m = seconds ~/ 60;
    return m > 99
        ? '$h:${_two(m % 60)}:${_two(seconds % 60)}'
        : '${_two(m)}:${_two(seconds % 60)}';
  }

  /// Egy perc alatt csak a másodperc: így a legnagyobbak a számok.
  static String _short(int seconds) =>
      seconds < 60 ? _two(seconds) : minutes(seconds);

  @override
  Widget build(BuildContext context) {
    if (!display.on) return const SizedBox.expand();
    final t = labels;
    final light = dimDigits ? 0.25 + 0.75 * display.brightness / 255 : 1.0;
    Color dim(Color c) => Color.lerp(Colors.black, c, light)!;
    final main = dim(color(display.colorCode));
    final other = dim(_second);

    final id = display.identity(now);
    if (id != null) return _Value(text: '$id', color: main);

    // Mért érték, tábla, lámpa: mint a LED-kijelzőn, az időt eltakarja.
    switch (display.overlay) {
      case PhoneDisplayOverlay.measurement:
        return PhoneDisplayView(
          frame: display.measurement,
          brightness: dimDigits ? display.brightness : 255,
        );
      case PhoneDisplayOverlay.sign:
        return PhoneDisplayView(
          sign: display.sign,
          brightness: dimDigits ? display.brightness : 255,
        );
      case PhoneDisplayOverlay.traffic:
        final traffic = display.trafficView(now)!;
        final icon = traffic.code >= 0 && traffic.code < TrafficIcon.values.length
            ? TrafficIcon.values[traffic.code]
            : TrafficIcon.dark;
        return LayoutBuilder(
          builder: (context, c) => Center(
            child: TrafficIconView(
              icon: icon,
              size: c.biggest.shortestSide * 0.92,
              visible: traffic.visible,
            ),
          ),
        );
      case PhoneDisplayOverlay.none:
        break;
    }

    final clock = DateTime.now();
    final timeOfDay = _Value(
      label: t.pdTimeOfDay,
      text: '${_two(clock.hour)}:${_two(clock.minute)}',
      color: main,
    );
    if (display.source == PhoneDisplaySource.none) {
      return display.content == PhoneDisplayContent.timeOfDay
          ? timeOfDay
          : _Value(text: '--', color: main);
    }

    return display.source == PhoneDisplaySource.timer
        ? _timer(context, t, main, other, timeOfDay)
        : _match(context, t, main, other, timeOfDay);
  }

  Widget _timer(BuildContext context, PhoneDisplayLabels t, Color main, Color other,
      Widget timeOfDay) {
    final total = _Value(
      label: t.pdTotal,
      text: minutes(display.totalSeconds(now)),
      color: main,
    );
    final lap = _Value(
      label: t.pdLap,
      text: _short(display.lapSeconds(now)),
      color: everything ? other : main,
    );
    final laps = _Value(
      label: t.pdLaps,
      text: '${display.laps}',
      color: everything ? other : main,
    );
    if (everything) {
      return _split(context, [total], [lap, laps]);
    }
    return switch (display.content) {
      PhoneDisplayContent.primary || PhoneDisplayContent.exclusions => lap,
      PhoneDisplayContent.clock => total,
      PhoneDisplayContent.score => laps,
      PhoneDisplayContent.timeOfDay => timeOfDay,
    };
  }

  Widget _match(BuildContext context, PhoneDisplayLabels t, Color main, Color other,
      Widget timeOfDay) {
    final timeout = display.timeoutSeconds(now);
    final timeoutValue = timeout == null
        ? null
        : _Value(label: t.pdTimeout, text: minutes(timeout), color: main);
    final shot = _Value(
      label: t.pdShot,
      text: _short(display.shotSeconds(now)),
      color: main,
    );
    final game = _Value(
      label: t.pdGame,
      text: minutes(display.periodSeconds(now)),
      color: main,
    );
    final score = _Pair(
      label: t.pdScore,
      one: '${display.scoreOne}',
      two: '${display.scoreTwo}',
      separator: ':',
      colorOne: main,
      colorTwo: other,
    );
    final ex1 = display.exclusionOneSeconds(now);
    final ex2 = display.exclusionTwoSeconds(now);
    String ex(int v) => v == 0 ? '–' : _short(v);
    final exclusions = _Pair(
      label: t.pdExclusions,
      one: ex(ex1),
      two: ex(ex2),
      separator: ' ',
      colorOne: main,
      colorTwo: other,
    );

    if (everything) {
      return _split(
        context,
        [
          score,
          game,
        ],
        [
          if (timeoutValue != null)
            timeoutValue
          else if (display.hasShotClock)
            shot,
          if (ex1 > 0 || ex2 > 0) exclusions,
        ],
      );
    }
    return switch (display.content) {
      PhoneDisplayContent.primary => timeoutValue ?? shot,
      PhoneDisplayContent.clock => timeoutValue ?? game,
      PhoneDisplayContent.score => score,
      PhoneDisplayContent.exclusions => exclusions,
      PhoneDisplayContent.timeOfDay => timeOfDay,
    };
  }

  /// Széles helyen két oszlop, keskenyen egymás alatt. A rendelkezésre álló
  /// hely számít, nem a képernyő: elforgatott képnél a kettő eltér.
  Widget _split(BuildContext context, List<Widget> a, List<Widget> b) {
    Widget column(List<Widget> children) =>
        Column(children: [for (final c in children) Expanded(child: c)]);
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth <= box.maxHeight
          ? column([...a, ...b])
          : Row(
              children: [
                Expanded(child: column(a)),
                if (b.isNotEmpty) Expanded(child: column(b)),
              ],
            ),
    );
  }
}

const _digits = TextStyle(
  fontSize: 200,
  height: 0.9,
  fontWeight: FontWeight.w700,
  fontFeatures: [FontFeature.tabularFigures()],
);

/// Kis felirat, alatta a hely kitöltéséig nagyított tartalom.
class _Panel extends StatelessWidget {
  const _Panel({this.label, required this.color, required this.child});

  final String? label;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final labelSize = (math.min(size.width, size.height) / 22).clamp(14, 40);
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          if (label != null)
            Text(
              label!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color.withAlpha(170),
                fontSize: labelSize.toDouble(),
              ),
            ),
          Expanded(
            child: SizedBox.expand(child: FittedBox(child: child)),
          ),
        ],
      ),
    );
  }
}

class _Value extends StatelessWidget {
  const _Value({this.label, required this.text, required this.color});

  final String? label;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => _Panel(
        label: label,
        color: color,
        child: Text(text, style: _digits.copyWith(color: color)),
      );
}

/// A két csapat értéke egymás mellett, a saját színükkel.
class _Pair extends StatelessWidget {
  const _Pair({
    required this.label,
    required this.one,
    required this.two,
    required this.separator,
    required this.colorOne,
    required this.colorTwo,
  });

  final String label;
  final String one;
  final String two;
  final String separator;
  final Color colorOne;
  final Color colorTwo;

  @override
  Widget build(BuildContext context) => _Panel(
        label: label,
        color: colorOne,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(one, style: _digits.copyWith(color: colorOne)),
            Text(separator, style: _digits.copyWith(color: Colors.white54)),
            Text(two, style: _digits.copyWith(color: colorTwo)),
          ],
        ),
      );
}
