import 'package:flutter/material.dart';

import '../../data/models/metric.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import 'section_title.dart';

class RiskAssessmentList extends StatelessWidget {
  const RiskAssessmentList({
    super.key,
    required this.assessment,
    this.onMetricTap,
    this.canOpen,
  });

  final RiskAssessment assessment;

  final void Function(RiskMetric metric)? onMetricTap;

  final bool Function(RiskMetric metric)? canOpen;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SectionTitle(assessment.title),
      for (final metric in assessment.metrics)
        Padding(
          padding: EdgeInsets.only(bottom: 8.s(context)),
          child: RiskMetricRow(
            metric: metric,
            onTap: onMetricTap == null || (canOpen?.call(metric) == false)
                ? null
                : () => onMetricTap!(metric),
          ),
        ),
    ],
  );
}

class RiskMetricRow extends StatelessWidget {
  const RiskMetricRow({super.key, required this.metric, this.onTap});

  final RiskMetric metric;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final accent = metric.status.color;
    final radius = BorderRadius.circular(10.s(context));

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Ink(
          padding: EdgeInsets.symmetric(
            horizontal: 10.s(context),
            vertical: 9.s(context),
          ),
          decoration: BoxDecoration(
            borderRadius: radius,
            gradient: AppColors.metricRow(accent),
            border: Border.all(color: accent.withValues(alpha: 0.45)),
          ),
          child: Row(
            children: [
              _StatusBadge(accent: accent),
              SizedBox(width: 10.s(context)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      metric.name,
                      style: AppTypography.rowTitle.copyWith(
                        fontSize: AppTypography.rowTitle.fontSize!.s(context),
                      ),
                    ),
                    Text(
                      metric.range,
                      style: AppTypography.rowSubtitle.copyWith(
                        fontSize: AppTypography.rowSubtitle.fontSize!.s(
                          context,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.s(context)),
              Text(
                metric.value,
                style: AppTypography.metricValue.copyWith(
                  fontSize: AppTypography.metricValue.fontSize!.s(context),
                  color: accent,
                  shadows: [
                    Shadow(
                      color: accent.withValues(alpha: 0.6),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.accent});

  final Color accent;

  @override
  Widget build(BuildContext context) {
    final size = 28.0.s(context);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.black.withValues(alpha: 0.55),
        border: Border.all(color: accent.withValues(alpha: 0.6)),
      ),
      child: Icon(Icons.check_circle_outline, size: size * 0.6, color: accent),
    );
  }
}
