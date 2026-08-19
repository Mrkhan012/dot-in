import 'package:flutter/material.dart';

import '../../data/models/blood_marker.dart';
import '../painters/marker_gauge_painter.dart';
import '../theme/app_theme.dart';

class MarkerGauge extends StatelessWidget {
  const MarkerGauge({
    super.key,
    required this.bands,
    required this.needleFraction,
    this.width = 250,
    this.animate = true,
  });

  final List<GaugeBand> bands;
  final double needleFraction;
  final double width;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final size = width.s(context);

    return RepaintBoundary(
      child: SizedBox(
        width: size,

        height: size * 0.66,
        child: TweenAnimationBuilder<double>(
          tween: Tween(
            begin: animate ? 0 : needleFraction,
            end: needleFraction,
          ),
          duration: Duration(milliseconds: animate ? 1100 : 0),
          curve: Curves.easeOutBack,
          builder: (context, value, _) => CustomPaint(
            painter: MarkerGaugePainter(
              bands: bands,
              needleFraction: value,
              textScale: size / width,
            ),
          ),
        ),
      ),
    );
  }
}
