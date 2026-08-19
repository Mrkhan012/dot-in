import 'package:flutter/material.dart';

import '../../core/painters/neuro_chart_painter.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/segmented_toggle.dart';
import '../../data/models/chart_series.dart';

class NeuroChartCard extends StatelessWidget {
  const NeuroChartCard({
    super.key,
    required this.chart,
    required this.series,
    required this.onSeriesChanged,
  });

  final NeuroChart chart;
  final ChartSeries series;
  final ValueChanged<String> onSeriesChanged;

  @override
  Widget build(BuildContext context) {
    final selected = chart.series.indexWhere((s) => s.id == series.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          chart.title,
          textAlign: TextAlign.center,
          style: AppTypography.sectionTitle.copyWith(
            fontSize: AppTypography.sectionTitle.fontSize!.s(context),
          ),
        ),
        SizedBox(height: 12.s(context)),
        Row(
          children: [
            _AxisLabel(text: chart.axisLabel),
            Expanded(
              child: _Plot(series: series, legend: chart.legend),
            ),
          ],
        ),
        SizedBox(height: 14.s(context)),
        Center(
          child: SegmentedToggle(
            labels: [for (final s in chart.series) s.name],
            selectedIndex: selected < 0 ? 0 : selected,
            thumbColor: AppColors.greenDeep,
            width: 210,
            onChanged: (index) => onSeriesChanged(chart.series[index].id),
          ),
        ),
      ],
    );
  }
}

class _AxisLabel extends StatelessWidget {
  const _AxisLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => RotatedBox(
    quarterTurns: 3,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.s(context)),
      child: Text(
        text,
        style: AppTypography.body12.copyWith(
          fontSize: AppTypography.body12.fontSize!.s(context),
          letterSpacing: 0.6,
          color: AppColors.textSecondary,
        ),
      ),
    ),
  );
}

class _Plot extends StatelessWidget {
  const _Plot({required this.series, required this.legend});

  final ChartSeries series;
  final List<String> legend;

  @override
  Widget build(BuildContext context) {
    final height = 168.0.s(context);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceSunken,
        borderRadius: BorderRadius.circular(10.s(context)),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: TweenAnimationBuilder<double>(
                key: ValueKey(series.id),
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) => CustomPaint(
                  painter: NeuroChartPainter(
                    points: series.points,
                    progress: value,
                    textScale: 1.0.s(context),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 8.s(context),
            right: 10.s(context),
            child: _Legend(entries: legend),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.entries});

  final List<String> entries;

  static const List<Color> _swatches = [
    AppColors.greenBright,
    AppColors.amberBright,
    AppColors.red,
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (var i = 0; i < entries.length; i++)
        Padding(
          padding: EdgeInsets.only(bottom: 3.s(context)),
          child: Row(
            children: [
              Container(
                width: 7.s(context),
                height: 7.s(context),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _swatches[i % _swatches.length],
                ),
              ),
              SizedBox(width: 5.s(context)),
              Text(
                entries[i],
                style: AppTypography.gaugeTick.copyWith(
                  fontSize: 8.0.s(context),
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
    ],
  );
}
