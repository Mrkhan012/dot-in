import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../data/models/blood_marker.dart';
import '../theme/app_typography.dart';

class MarkerGaugePainter extends CustomPainter {
  const MarkerGaugePainter({
    required this.bands,
    required this.needleFraction,
    required this.textScale,
  });

  final List<GaugeBand> bands;

  final double needleFraction;
  final double textScale;

  static const double _startAngle = 165 * math.pi / 180;
  static const double _sweepAngle = 210 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    if (bands.isEmpty) return;

    final center = Offset(size.width / 2, size.height * 0.82);
    final radius = math.min(size.width / 2, size.height * 0.82) * 0.80;

    _paintBands(canvas, center, radius);
    _paintNotches(canvas, center, radius);
    _paintLabels(canvas, center, radius);
    _paintNeedle(canvas, center, radius);
  }

  List<double> get _stops {
    final total = bands.fold<double>(0, (sum, b) => sum + b.weight);
    final stops = <double>[0];
    var running = 0.0;
    for (final band in bands) {
      running += band.weight / total;
      stops.add(running);
    }
    return stops;
  }

  void _paintBands(Canvas canvas, Offset center, double radius) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final stroke = radius * 0.22;
    final stops = _stops;

    for (var i = 0; i < bands.length; i++) {
      final from = _startAngle + _sweepAngle * stops[i];
      final to = _startAngle + _sweepAngle * stops[i + 1];
      final next = bands[(i + 1).clamp(0, bands.length - 1)].color;

      canvas.drawArc(
        rect,

        from - 0.004,
        (to - from) + 0.008,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..shader = SweepGradient(
            colors: [bands[i].color, Color.lerp(bands[i].color, next, 0.5)!],
            stops: const [0.0, 1.0],
            startAngle: from,
            endAngle: to,
          ).createShader(rect),
      );
    }

    canvas.drawArc(
      rect,
      _startAngle,
      _sweepAngle,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke * 1.15
        ..color = bands[bands.length ~/ 2].color.withValues(alpha: 0.16)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );
  }

  void _paintNotches(Canvas canvas, Offset center, double radius) {
    const count = 60;
    final paint = Paint()
      ..strokeWidth = 1
      ..color = Colors.black.withValues(alpha: 0.22);

    for (var i = 0; i <= count; i++) {
      final angle = _startAngle + _sweepAngle * (i / count);
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
        center + direction * (radius * 0.90),
        center + direction * (radius * 1.10),
        paint,
      );
    }
  }

  void _paintLabels(Canvas canvas, Offset center, double radius) {
    final stops = _stops;
    for (var i = 0; i < bands.length; i++) {
      final mid = (stops[i] + stops[i + 1]) / 2;
      final angle = _startAngle + _sweepAngle * mid;
      final position =
          center + Offset(math.cos(angle), math.sin(angle)) * (radius * 1.30);

      final painter = TextPainter(
        text: TextSpan(
          text: bands[i].label,
          style: AppTypography.gaugeTick.copyWith(
            fontSize: 7 * textScale,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
            color: Colors.white.withValues(alpha: 0.72),
          ),
        ),
        textDirection: ui.TextDirection.ltr,
      )..layout();
      painter.paint(canvas, position - painter.size.center(Offset.zero));
    }
  }

  void _paintNeedle(Canvas canvas, Offset center, double radius) {
    final angle = _startAngle + _sweepAngle * needleFraction.clamp(0.0, 1.0);
    final direction = Offset(math.cos(angle), math.sin(angle));
    final normal = Offset(-direction.dy, direction.dx);
    final tip = center + direction * (radius * 0.86);
    final baseWidth = radius * 0.045;

    final blade = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(
        center.dx + normal.dx * baseWidth,
        center.dy + normal.dy * baseWidth,
      )
      ..lineTo(
        center.dx - normal.dx * baseWidth,
        center.dy - normal.dy * baseWidth,
      )
      ..close();

    canvas.drawPath(
      blade,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawPath(blade, Paint()..color = const Color(0xFFE9EDF2));
    canvas.drawCircle(center, radius * 0.10, Paint()..color = Colors.white);
    canvas.drawCircle(
      center,
      radius * 0.10,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * 0.02
        ..color = Colors.black.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(MarkerGaugePainter old) =>
      old.needleFraction != needleFraction ||
      old.bands != bands ||
      old.textScale != textScale;
}
