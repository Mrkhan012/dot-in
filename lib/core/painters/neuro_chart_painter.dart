import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../data/models/chart_series.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class NeuroChartPainter extends CustomPainter {
  const NeuroChartPainter({
    required this.points,
    required this.progress,
    required this.textScale,
  });

  final List<ChartPoint> points;

  final double progress;
  final double textScale;

  static const double _minY = 50;
  static const double _maxY = 100;
  static const double _dangerY = 70;

  static const EdgeInsets _padding = EdgeInsets.fromLTRB(26, 8, 8, 18);

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final plot = _padding.deflateRect(Offset.zero & size);
    final maxX = points.last.x;

    Offset toPixel(ChartPoint p) => Offset(
      plot.left + plot.width * (p.x / maxX),
      plot.bottom - plot.height * ((p.y - _minY) / (_maxY - _minY)),
    );

    _paintDangerZone(canvas, plot);
    _paintGrid(canvas, plot, maxX);
    _paintTrace(canvas, plot, points.map(toPixel).toList(growable: false));
  }

  double _yToPixel(Rect plot, double value) =>
      plot.bottom - plot.height * ((value - _minY) / (_maxY - _minY));

  void _paintDangerZone(Canvas canvas, Rect plot) {
    final top = _yToPixel(plot, _dangerY);
    final zone = Rect.fromLTRB(plot.left, top, plot.right, plot.bottom);

    canvas.drawRect(
      zone,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.red.withValues(alpha: 0.02),
            AppColors.red.withValues(alpha: 0.16),
          ],
        ).createShader(zone),
    );

    final hatch = Paint()
      ..strokeWidth = 1
      ..color = AppColors.red.withValues(alpha: 0.22);
    for (var x = plot.left; x < plot.right; x += 6) {
      canvas.drawLine(Offset(x, top), Offset(x, plot.bottom), hatch);
    }
  }

  void _paintGrid(Canvas canvas, Rect plot, double maxX) {
    final grid = Paint()
      ..strokeWidth = 1
      ..color = Colors.white.withValues(alpha: 0.06);

    for (var value = _minY; value <= _maxY; value += 10) {
      final y = _yToPixel(plot, value);
      canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), grid);
      _drawText(
        canvas,
        value.toInt().toString(),
        Offset(plot.left - 6, y),
        Alignment.centerRight,
      );
    }

    for (var value = 0.0; value <= maxX; value += 20) {
      final x = plot.left + plot.width * (value / maxX);
      canvas.drawLine(Offset(x, plot.top), Offset(x, plot.bottom), grid);
      _drawText(
        canvas,
        value.toInt().toString(),
        Offset(x, plot.bottom + 8),
        Alignment.center,
      );
    }

    _paintDashedLine(canvas, plot, _yToPixel(plot, 85));
  }

  void _paintDashedLine(Canvas canvas, Rect plot, double y) {
    final paint = Paint()
      ..strokeWidth = 1
      ..color = Colors.white.withValues(alpha: 0.45);
    for (var x = plot.left; x < plot.right; x += 8) {
      canvas.drawLine(
        Offset(x, y),
        Offset((x + 4).clamp(plot.left, plot.right), y),
        paint,
      );
    }
  }

  void _paintTrace(Canvas canvas, Rect plot, List<Offset> pixels) {
    final path = _smoothPath(pixels);
    final drawn = _trim(path, progress);

    final shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppColors.greenBright,
        AppColors.green,
        AppColors.amberBright,
        AppColors.red,
      ],
      stops: const [0.0, 0.35, 0.62, 1.0],
    ).createShader(plot);

    canvas.drawPath(
      drawn,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..shader = shader
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawPath(
      drawn,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..shader = shader,
    );

    final visible = (pixels.length * progress).ceil();
    for (var i = 0; i < visible && i < pixels.length; i++) {
      canvas.drawCircle(
        pixels[i],
        2.2,
        Paint()..color = AppColors.cyanBright.withValues(alpha: 0.9),
      );
    }
  }

  Path _smoothPath(List<Offset> p) {
    final path = Path()..moveTo(p.first.dx, p.first.dy);
    for (var i = 0; i < p.length - 1; i++) {
      final p0 = i == 0 ? p[0] : p[i - 1];
      final p1 = p[i];
      final p2 = p[i + 1];
      final p3 = i + 2 < p.length ? p[i + 2] : p2;

      path.cubicTo(
        p1.dx + (p2.dx - p0.dx) / 6,
        p1.dy + (p2.dy - p0.dy) / 6,
        p2.dx - (p3.dx - p1.dx) / 6,
        p2.dy - (p3.dy - p1.dy) / 6,
        p2.dx,
        p2.dy,
      );
    }
    return path;
  }

  Path _trim(Path path, double fraction) {
    if (fraction >= 1) return path;
    final result = Path();
    for (final metric in path.computeMetrics()) {
      result.addPath(
        metric.extractPath(0, metric.length * fraction.clamp(0.0, 1.0)),
        Offset.zero,
      );
    }
    return result;
  }

  void _drawText(Canvas canvas, String text, Offset anchor, Alignment align) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTypography.gaugeTick.copyWith(fontSize: 7.5 * textScale),
      ),
      textDirection: ui.TextDirection.ltr,
    )..layout();

    final size = painter.size;
    painter.paint(
      canvas,
      Offset(
        anchor.dx - size.width * (align.x + 1) / 2,
        anchor.dy - size.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(NeuroChartPainter old) =>
      old.points != points ||
      old.progress != progress ||
      old.textScale != textScale;
}
