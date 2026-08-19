import 'dart:math' as math;

import 'package:flutter/material.dart';

class MiniArcPainter extends CustomPainter {
  const MiniArcPainter({required this.progress, required this.accent});

  final double progress;
  final Color accent;

  static const double _startAngle = math.pi;
  static const double _sweepAngle = math.pi;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(2, 2, size.width - 4, (size.height - 4) * 2);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..color = Colors.white.withValues(alpha: 0.14);

    canvas.drawArc(rect, _startAngle, _sweepAngle, false, track);
    canvas.drawArc(
      rect,
      _startAngle,
      _sweepAngle * progress.clamp(0.0, 1.0),
      false,
      track
        ..color = accent
        ..strokeWidth = 2.4,
    );
  }

  @override
  bool shouldRepaint(MiniArcPainter old) =>
      old.progress != progress || old.accent != accent;
}
