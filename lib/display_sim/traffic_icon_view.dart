import 'package:flutter/material.dart';

import 'traffic_icons.dart';

/// Egy lámpa- vagy táblakép úgy, ahogy a 16×16-os LED-kijelzőn látszik.
class TrafficIconView extends StatelessWidget {
  const TrafficIconView({super.key, required this.icon, this.size = 40, this.visible = true});

  final TrafficIcon icon;
  final double size;

  /// Villogásnál a sötét fázis: csak a háttér látszik.
  final bool visible;

  @override
  Widget build(BuildContext context) => SizedBox.square(
        dimension: size,
        child: CustomPaint(painter: _TrafficPainter(visible ? icon.rows : null)),
      );
}

class _TrafficPainter extends CustomPainter {
  _TrafficPainter(this.rows);

  final List<String>? rows;

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    final cell = side / 16;
    final dx = (size.width - side) / 2;
    final dy = (size.height - side) / 2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(dx, dy, side, side), Radius.circular(cell)),
      Paint()..color = const Color(0xFF101010),
    );
    final off = Paint()..color = const Color(0xFF1E1E1E);
    final r = cell * 0.42;
    for (var y = 0; y < 16; y++) {
      for (var x = 0; x < 16; x++) {
        final c = rows == null ? null : trafficPixelColor(rows![y][x]);
        final center = Offset(dx + (x + 0.5) * cell, dy + (y + 0.5) * cell);
        canvas.drawCircle(center, c == null ? r : r * 1.12, c == null ? off : (Paint()..color = c));
      }
    }
  }

  @override
  bool shouldRepaint(_TrafficPainter old) => old.rows != rows;
}
