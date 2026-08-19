import 'package:flutter/material.dart';

class BodySilhouettePainter extends CustomPainter {
  const BodySilhouettePainter({
    required this.accent,
    required this.progress,
    this.scanline = 0,
  });

  final Color accent;

  final double progress;

  final double scanline;

  static const List<Offset> _rightHalf = [
    Offset(0.500, 0.132),
    Offset(0.566, 0.152),
    Offset(0.658, 0.192),
    Offset(0.722, 0.234),
    Offset(0.760, 0.330),
    Offset(0.798, 0.452),
    Offset(0.820, 0.532),
    Offset(0.788, 0.548),
    Offset(0.736, 0.470),
    Offset(0.700, 0.358),
    Offset(0.660, 0.262),
    Offset(0.640, 0.332),
    Offset(0.616, 0.420),
    Offset(0.640, 0.482),
    Offset(0.646, 0.562),
    Offset(0.626, 0.700),
    Offset(0.601, 0.800),
    Offset(0.586, 0.930),
    Offset(0.602, 0.974),
    Offset(0.531, 0.980),
    Offset(0.536, 0.800),
    Offset(0.521, 0.640),
    Offset(0.500, 0.562),
  ];

  static const Offset _headCenter = Offset(0.5, 0.068);
  static const double _headRadius = 0.058;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final body = _bodyPath(size);
    final head = Rect.fromCircle(
      center: Offset(_headCenter.dx * size.width, _headCenter.dy * size.height),
      radius: _headRadius * size.height,
    );

    final outline = Path.from(body)..addOval(head);

    _paintFill(canvas, size, outline);
    _paintScanGrid(canvas, size, outline);
    _paintOutline(canvas, outline);
  }

  Path _bodyPath(Size size) {
    final points = <Offset>[
      for (final p in _rightHalf) Offset(p.dx * size.width, p.dy * size.height),
      for (final p in _rightHalf.reversed)
        Offset((1 - p.dx) * size.width, p.dy * size.height),
    ];

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length - 1; i++) {
      final mid = (points[i] + points[i + 1]) / 2;
      path.quadraticBezierTo(points[i].dx, points[i].dy, mid.dx, mid.dy);
    }
    return path..close();
  }

  void _paintFill(Canvas canvas, Size size, Path outline) {
    final rect = Offset.zero & size;
    canvas.drawPath(
      outline,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            accent.withValues(alpha: 0.16 * progress),
            accent.withValues(alpha: 0.05 * progress),
            accent.withValues(alpha: 0.12 * progress),
          ],
        ).createShader(rect),
    );
  }

  void _paintScanGrid(Canvas canvas, Size size, Path outline) {
    canvas.save();
    canvas.clipPath(outline);

    final rule = Paint()
      ..strokeWidth = 1
      ..color = accent.withValues(alpha: 0.13 * progress);
    for (var y = 0.0; y < size.height; y += 7) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), rule);
    }

    final bandY = size.height * scanline;
    final band = Rect.fromLTRB(0, bandY - 14, size.width, bandY + 14);
    canvas.drawRect(
      band,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            accent.withValues(alpha: 0),
            accent.withValues(alpha: 0.30 * progress),
            accent.withValues(alpha: 0),
          ],
        ).createShader(band),
    );

    canvas.restore();
  }

  void _paintOutline(Canvas canvas, Path outline) {
    canvas.drawPath(
      outline,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = accent.withValues(alpha: 0.45 * progress)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    canvas.drawPath(
      outline,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..color = accent.withValues(alpha: 0.80 * progress),
    );
  }

  @override
  bool shouldRepaint(BodySilhouettePainter old) =>
      old.progress != progress ||
      old.scanline != scanline ||
      old.accent != accent;
}
