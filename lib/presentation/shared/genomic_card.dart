import 'package:flutter/material.dart';

import '../../core/painters/mini_arc_painter.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/organ.dart';

class GenomicCard extends StatelessWidget {
  const GenomicCard({super.key, required this.insight});

  final GenomicInsight insight;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(14.s(context)),
    decoration: BoxDecoration(
      color: AppColors.surface.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(14.s(context)),
      border: Border.all(color: AppColors.hairline),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          insight.title,
          style: AppTypography.eyebrow.copyWith(
            fontSize: AppTypography.eyebrow.fontSize!.s(context),
          ),
        ),
        SizedBox(height: 10.s(context)),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ScoreTile(insight: insight),
            SizedBox(width: 14.s(context)),
            Expanded(
              child: Text(
                insight.body,
                style: AppTypography.body14.copyWith(
                  fontSize: AppTypography.body14.fontSize!.s(context),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _ScoreTile extends StatelessWidget {
  const _ScoreTile({required this.insight});

  final GenomicInsight insight;

  @override
  Widget build(BuildContext context) {
    final width = 96.0.s(context);
    final accent = HealthStatusX.fromScore(insight.score).color;

    return SizedBox(
      width: width,
      child: Column(
        children: [
          SizedBox(
            width: width * 0.78,
            height: width * 0.44,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: insight.score / 100),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => CustomPaint(
                painter: MiniArcPainter(progress: value, accent: accent),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: width * 0.14),
                    child: Text(
                      '${(value * 100).round()}%',
                      style: AppTypography.chipValue.copyWith(
                        fontSize: 15.0.s(context),
                        color: accent,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 6.s(context)),
          Text(
            insight.scoreLabel,
            textAlign: TextAlign.center,
            style: AppTypography.chipLabel.copyWith(fontSize: 9.0.s(context)),
          ),
          Text(
            insight.scoreCaption,
            textAlign: TextAlign.center,
            style: AppTypography.rowSubtitle.copyWith(
              fontSize: AppTypography.rowSubtitle.fontSize!.s(context),
            ),
          ),
        ],
      ),
    );
  }
}
