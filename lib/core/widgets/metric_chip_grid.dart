import 'package:flutter/material.dart';

import '../../data/models/metric.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

class MetricChipGrid extends StatelessWidget {
  const MetricChipGrid({
    super.key,
    required this.label,
    required this.chips,
    this.columns = 3,
  });

  final String label;
  final List<MetricChip> chips;
  final int columns;

  @override
  Widget build(BuildContext context) {
    if (chips.isEmpty) return const SizedBox.shrink();

    final gap = 6.0.s(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.cardTitle.copyWith(fontSize: 14.0.s(context)),
        ),
        SizedBox(height: gap),

        LayoutBuilder(
          builder: (context, constraints) {
            final width =
                (constraints.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final chip in chips)
                  SizedBox(
                    width: width,
                    child: _Chip(chip: chip),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.chip});

  final MetricChip chip;

  @override
  Widget build(BuildContext context) {
    final accent = chip.status.color;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 7.s(context),
        vertical: 5.s(context),
      ),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(5.s(context)),
        border: Border.all(color: accent.withValues(alpha: 0.85)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            chip.value,
            style: AppTypography.chipValue.copyWith(
              fontSize: AppTypography.chipValue.fontSize!.s(context),
              color: accent,
            ),
          ),
          Text(
            chip.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.chipLabel.copyWith(
              fontSize: AppTypography.chipLabel.fontSize!.s(context),
            ),
          ),
        ],
      ),
    );
  }
}
