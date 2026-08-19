import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class ScoreRingPainter extends CustomPainter {
  const ScoreRingPainter({
    required this.progress,
    required this.accent,
    required this.textScale,
  });

  final double progress;
  final Color accent;

  final double textScale;

  static const double _startAngle = 135 * math.pi / 180;
  static const double _sweepAngle = 270 * math.pi / 180;
  static const int _tickCount = 72;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;

    _paintTicks(canvas, center, radius);
    _paintProgressArc(canvas, center, radius);
    _paintScaleLabels(canvas, center, radius);
    _paintTopMarker(canvas, center, radius);
    _paintNeedle(canvas, center, radius);
  }

  void _paintTicks(Canvas canvas, Offset center, double radius) {
    final outer = radius * 0.98;
    final inner = radius * 0.80;
    final lit = progress * _tickCount;

    final bloom = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = radius * 0.045
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    final tick = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = radius * 0.028;

    for (var i = 0; i < _tickCount; i++) {
      final angle = _startAngle + _sweepAngle * (i / (_tickCount - 1));
      final direction = Offset(math.cos(angle), math.sin(angle));
      final from = center + direction * inner;
      final to = center + direction * outer;

      final fill = (lit - i).clamp(0.0, 1.0);
      if (fill > 0) {
        canvas.drawLine(
          from,
          to,
          bloom..color = accent.withValues(alpha: 0.30 * fill),
        );
        canvas.drawLine(
          from,
          to,
          tick
            ..color = Color.lerp(accent.withValues(alpha: 0.4), accent, fill)!,
        );
      } else {
        canvas.drawLine(from, to, tick..color = accent.withValues(alpha: 0.13));
      }
    }
  }

  void _paintProgressArc(Canvas canvas, Offset center, double radius) {
    final rect = Rect.fromCircle(center: center, radius: radius * 0.70);

    canvas.drawArc(
      rect,
      _startAngle,
      _sweepAngle,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * 0.035
        ..color = Colors.white.withValues(alpha: 0.05),
    );

    if (progress <= 0) return;

    canvas.drawArc(
      rect,
      _startAngle,
      _sweepAngle * progress,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = radius * 0.035
        ..shader = AppColors.ringSweep(accent, _startAngle).createShader(rect),
    );
  }

  void _paintScaleLabels(Canvas canvas, Offset center, double radius) {
    for (var i = 0; i <= 4; i++) {
      final fraction = i / 5;
      final angle = _startAngle + _sweepAngle * fraction;
      final position =
          center + Offset(math.cos(angle), math.sin(angle)) * (radius * 1.14);
      _drawText(
        canvas,
        '${i * 20}',
        position,
        AppTypography.gaugeTick.copyWith(
          fontSize: AppTypography.gaugeTick.fontSize! * textScale,
        ),
      );
    }
  }

  void _paintTopMarker(Canvas canvas, Offset center, double radius) {
    final apex = center + Offset(0, -radius * 1.06);
    final width = radius * 0.09;
    final path = Path()
      ..moveTo(apex.dx - width, apex.dy - width)
      ..lineTo(apex.dx + width, apex.dy - width)
      ..lineTo(apex.dx, apex.dy + width * 0.6)
      ..close();

    canvas.drawPath(
      path,
      Paint()
        ..color = accent
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawPath(path, Paint()..color = accent);
  }

  void _paintNeedle(Canvas canvas, Offset center, double radius) {
    final angle = _startAngle + _sweepAngle * progress;
    final direction = Offset(math.cos(angle), math.sin(angle));
    final normal = Offset(-direction.dy, direction.dx);
    final tip = center + direction * (radius * 0.66);
    final baseWidth = radius * 0.035;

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
        ..color = Colors.white.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawPath(blade, Paint()..color = Colors.white);
    canvas.drawCircle(
      center,
      radius * 0.045,
      Paint()..color = Colors.white.withValues(alpha: 0.9),
    );
  }

  void _drawText(Canvas canvas, String text, Offset center, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    painter.paint(canvas, center - painter.size.center(Offset.zero));
  }

  @override
  bool shouldRepaint(ScoreRingPainter old) =>
      old.progress != progress ||
      old.accent != accent ||
      old.textScale != textScale;
}
