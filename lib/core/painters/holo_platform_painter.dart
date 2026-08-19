import 'dart:math' as math;

import 'package:flutter/material.dart';

class HoloPlatformPainter extends CustomPainter {
  const HoloPlatformPainter({
    required this.rotation,
    required this.accent,
    this.segments = 48,
  });

  final double rotation;
  final Color accent;
  final int segments;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final rx = size.width / 2;

    const flatten = 0.30;

    _paintHalo(canvas, center, rx, flatten);
    _paintSegmentRing(canvas, center, rx * 0.94, flatten);
    _paintRing(canvas, center, rx * 0.74, flatten, accent, 2.2, 0.75);
    _paintRing(canvas, center, rx * 0.60, flatten, accent, 1.4, 0.45);
    _paintCore(canvas, center, rx * 0.44, flatten);
  }

  Rect _ellipse(Offset center, double rx, double flatten) =>
      Rect.fromCenter(center: center, width: rx * 2, height: rx * 2 * flatten);

  void _paintHalo(Canvas canvas, Offset center, double rx, double flatten) {
    canvas.drawOval(
      _ellipse(center, rx, flatten),
      Paint()
        ..color = accent.withValues(alpha: 0.30)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 22),
    );
  }

  void _paintRing(
    Canvas canvas,
    Offset center,
    double rx,
    double flatten,
    Color color,
    double width,
    double alpha,
  ) {
    canvas.drawOval(
      _ellipse(center, rx, flatten),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = color.withValues(alpha: alpha),
    );
  }

  void _paintSegmentRing(
    Canvas canvas,
    Offset center,
    double rx,
    double flatten,
  ) {
    final ry = rx * flatten;
    final paint = Paint()
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final phase = rotation * 2 * math.pi;

    for (var i = 0; i < segments; i++) {
      final angle = phase + (i / segments) * 2 * math.pi;
      final direction = Offset(math.cos(angle) * rx, math.sin(angle) * ry);
      final unit = Offset(math.cos(angle), math.sin(angle));

      final brightness = 0.25 + 0.75 * ((math.sin(angle * 2) + 1) / 2);
      canvas.drawLine(
        center + direction,
        center + direction + Offset(unit.dx * 5, unit.dy * 5 * flatten),
        paint..color = accent.withValues(alpha: 0.20 + 0.55 * brightness),
      );
    }
  }

  void _paintCore(Canvas canvas, Offset center, double rx, double flatten) {
    final rect = _ellipse(center, rx, flatten);
    canvas.drawOval(
      rect,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.95),
            accent.withValues(alpha: 0.65),
            accent.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.55, 1.0],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(HoloPlatformPainter old) =>
      old.rotation != rotation ||
      old.accent != accent ||
      old.segments != segments;
}
