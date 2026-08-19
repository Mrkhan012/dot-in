import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/score_ring.dart';
import '../../core/widgets/section_title.dart';

class ConditionSection extends StatelessWidget {
  const ConditionSection({
    super.key,
    required this.title,
    required this.score,
    required this.accent,
    this.diameter = 186,
    this.statusLabel,
  });

  final String title;
  final double score;
  final Color accent;
  final double diameter;

  final String? statusLabel;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SectionTitle(title),

      Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 10.s(context)),
            child: ScoreRing(score: score, accent: accent, diameter: diameter),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: RingUnderglow(accent: accent),
          ),
        ],
      ),
      if (statusLabel case final label?) ...[
        SizedBox(height: 6.s(context)),
        Text(
          label,
          style: AppTypography.cardTitle.copyWith(
            fontSize: 13.0.s(context),
            color: accent,
            letterSpacing: 0.6,
          ),
        ),
      ],
    ],
  );
}

class ConditionSwitcher extends StatelessWidget {
  const ConditionSwitcher({
    super.key,
    required this.titles,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> titles;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    spacing: 8.s(context),
    runSpacing: 8.s(context),
    children: [
      for (var i = 0; i < titles.length; i++)
        _ConditionChip(
          label: titles[i],
          selected: i == selectedIndex,
          onTap: () => onChanged(i),
        ),
    ],
  );
}

class _ConditionChip extends StatelessWidget {
  const _ConditionChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20.s(context));

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          padding: EdgeInsets.symmetric(
            horizontal: 12.s(context),
            vertical: 7.s(context),
          ),
          decoration: BoxDecoration(
            borderRadius: radius,
            color: selected
                ? AppColors.cyan.withValues(alpha: 0.16)
                : AppColors.surfaceSunken,
            border: Border.all(
              color: selected ? AppColors.cyan : AppColors.hairline,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.toggle.copyWith(
              fontSize: 11.5.s(context),
              color: selected ? AppColors.cyanBright : AppColors.textTertiary,
            ),
          ),
        ),
      ),
    );
  }
}
