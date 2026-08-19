import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

class SegmentedToggle extends StatelessWidget {
  const SegmentedToggle({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.thumbColor = AppColors.surfaceRaised,
    this.selectedLabelColor = AppColors.textPrimary,
    this.width = 250,
    this.height = 34,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  final Color thumbColor;
  final Color selectedLabelColor;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    assert(labels.length >= 2, 'SegmentedToggle needs at least two slots');

    final w = width.s(context);
    final h = height.s(context);
    final radius = BorderRadius.circular(h / 2);

    return Container(
      width: w,
      height: h,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.surfaceSunken,
        borderRadius: radius,
        border: Border.all(color: AppColors.hairline),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: Alignment(
              -1 + 2 * (selectedIndex / (labels.length - 1)),
              0,
            ),
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            child: Container(
              width: (w - 6) / labels.length,
              height: h - 6,
              decoration: BoxDecoration(
                color: thumbColor,
                borderRadius: BorderRadius.circular((h - 6) / 2),
                boxShadow: [
                  BoxShadow(
                    color: thumbColor.withValues(alpha: 0.45),
                    blurRadius: 12,
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              for (var i = 0; i < labels.length; i++)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onChanged(i),
                    child: Center(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 260),
                        style: AppTypography.toggle.copyWith(
                          fontSize: AppTypography.toggle.fontSize!.s(context),
                          color: i == selectedIndex
                              ? selectedLabelColor
                              : AppColors.textMuted,
                        ),
                        child: Text(labels[i]),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
