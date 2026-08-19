import 'package:flutter/material.dart';

import '../../data/models/health_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import 'metric_chip_grid.dart';

class RecommendationCard extends StatelessWidget {
  const RecommendationCard({
    super.key,
    required this.recommendation,
    this.strengths = const [],
    this.weaknesses = const [],
  });

  final Recommendation recommendation;

  final List<MetricChip> strengths;
  final List<MetricChip> weaknesses;

  bool get _isCritical => recommendation.status == HealthStatus.critical;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14.s(context));
    final outline = _isCritical
        ? AppColors.red.withValues(alpha: 0.55)
        : AppColors.cyan;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        14.s(context),
        13.s(context),
        14.s(context),
        16.s(context),
      ),
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: outline, width: 1.2),
        gradient: _isCritical
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2A0A0A), Color(0xFF150505)],
              )
            : const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF07090B), Color(0xFF04070A)],
              ),
        boxShadow: [
          BoxShadow(color: outline.withValues(alpha: 0.28), blurRadius: 18),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            recommendation.title,
            style: AppTypography.cardTitle.copyWith(
              fontSize: (_isCritical ? 14.0 : 15.0).s(context),
              height: 1.35,
              color: _isCritical ? AppColors.redBright : AppColors.textPrimary,
            ),
          ),
          if (recommendation.intro case final intro?) ...[
            SizedBox(height: 8.s(context)),
            Text(
              intro,
              style: AppTypography.body14.copyWith(
                fontSize: AppTypography.body14.fontSize!.s(context),
                color: AppColors.textSecondary,
              ),
            ),
          ],
          SizedBox(height: 8.s(context)),
          for (var i = 0; i < recommendation.points.length; i++)
            _Point(
              marker: recommendation.numbered ? '${i + 1}.' : '•',
              text: recommendation.points[i],
              accent: _isCritical ? AppColors.redBright : AppColors.textMuted,
            ),
          if (strengths.isNotEmpty) ...[
            SizedBox(height: 12.s(context)),
            MetricChipGrid(label: 'Strengths :', chips: strengths),
          ],
          if (weaknesses.isNotEmpty) ...[
            SizedBox(height: 12.s(context)),
            MetricChipGrid(label: 'Weakness :', chips: weaknesses),
          ],
        ],
      ),
    );
  }
}

class _Point extends StatelessWidget {
  const _Point({
    required this.marker,
    required this.text,
    required this.accent,
  });

  final String marker;
  final String text;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final style = AppTypography.body14.copyWith(
      fontSize: AppTypography.body14.fontSize!.s(context),
    );

    return Padding(
      padding: EdgeInsets.only(bottom: 6.s(context)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 16.s(context),
            child: Text(
              marker,
              style: style.copyWith(color: accent, fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}
