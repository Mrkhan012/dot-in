import 'package:flutter/material.dart';

import '../painters/score_ring_painter.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

class ScoreRing extends StatelessWidget {
  const ScoreRing({
    super.key,
    required this.score,
    required this.accent,
    this.diameter = 190,
    this.animate = true,
  });

  final double score;
  final Color accent;
  final double diameter;

  final bool animate;

  @override
  Widget build(BuildContext context) {
    final size = diameter.s(context);
    final scale = size / diameter;

    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: animate ? 0 : score / 100, end: score / 100),
          duration: Duration(milliseconds: animate ? 1200 : 0),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => CustomPaint(
            painter: ScoreRingPainter(
              progress: value,
              accent: accent,
              textScale: scale,
            ),
            child: Center(
              child: Text(
                '${(value * 100).round()}%',
                style: AppTypography.ringValue.copyWith(
                  fontSize: AppTypography.ringValue.fontSize! * scale,
                  shadows: [
                    Shadow(
                      color: accent.withValues(alpha: 0.55),
                      blurRadius: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RingUnderglow extends StatelessWidget {
  const RingUnderglow({super.key, required this.accent, this.height = 46});

  final Color accent;
  final double height;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Container(
      height: height.s(context),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 0.9,
          colors: [
            accent.withValues(alpha: 0.55),
            accent.withValues(alpha: 0.12),
            AppColors.black.withValues(alpha: 0),
          ],
          stops: const [0.0, 0.45, 1.0],
        ),
      ),
    ),
  );
}
