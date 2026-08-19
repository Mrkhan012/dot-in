import 'package:flutter/material.dart';

import '../../data/models/organ.dart';
import '../theme/app_colors.dart';

class CalloutLeaderPainter extends CustomPainter {
  const CalloutLeaderPainter({
    required this.callouts,
    required this.pillSize,
    required this.opacity,
  });

  final List<OrganCallout> callouts;
  final Size pillSize;

  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0) return;

    for (final callout in callouts) {
      final color = callout.status.color;
      final from = _pillEdge(callout.position, size);
      final to = _point(callout.anchor, size);

      final path = Path()
        ..moveTo(from.dx, from.dy)
        ..lineTo(from.dx + (to.dx - from.dx) * 0.45, from.dy)
        ..lineTo(to.dx, to.dy);

      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = color.withValues(alpha: 0.55 * opacity),
      );
      canvas.drawCircle(
        to,
        3.4,
        Paint()
          ..color = color.withValues(alpha: 0.45 * opacity)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      canvas.drawCircle(
        to,
        2.2,
        Paint()..color = color.withValues(alpha: opacity),
      );
    }
  }

  Offset _pillEdge(Alignment alignment, Size size) {
    final left =
        (alignment.x + 1) /
        2 *
        (size.width - pillSize.width).clamp(0, size.width);
    final top =
        (alignment.y + 1) /
        2 *
        (size.height - pillSize.height).clamp(0, size.height);

    final x = alignment.x < 0 ? left + pillSize.width : left;
    return Offset(x, top + pillSize.height / 2);
  }

  Offset _point(Alignment alignment, Size size) => Offset(
    (alignment.x + 1) / 2 * size.width,
    (alignment.y + 1) / 2 * size.height,
  );

  @override
  bool shouldRepaint(CalloutLeaderPainter old) =>
      old.callouts != callouts ||
      old.pillSize != pillSize ||
      old.opacity != opacity;
}
