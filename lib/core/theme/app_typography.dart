import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTypography {
  static const String? display = null;

  static const String? body = null;

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: display,
    fontSize: 17,
    height: 1.25,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
    color: AppColors.textPrimary,
  );

  static const TextStyle panelTitle = TextStyle(
    fontFamily: display,
    fontSize: 19,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: AppColors.textPrimary,
  );

  static const TextStyle appBarTitle = TextStyle(
    fontFamily: display,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle ringValue = TextStyle(
    fontFamily: body,
    fontSize: 36,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle markerValue = TextStyle(
    fontFamily: body,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle metricValue = TextStyle(
    fontFamily: display,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
  );

  static const TextStyle gaugeTick = TextStyle(
    fontFamily: body,
    fontSize: 8,
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: body,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle body14 = TextStyle(
    fontFamily: body,
    fontSize: 12.5,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static const TextStyle body12 = TextStyle(
    fontFamily: body,
    fontSize: 11,
    height: 1.45,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
  );

  static const TextStyle rowTitle = TextStyle(
    fontFamily: body,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle rowSubtitle = TextStyle(
    fontFamily: body,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
  );

  static const TextStyle chipValue = TextStyle(
    fontFamily: body,
    fontSize: 11,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle chipLabel = TextStyle(
    fontFamily: body,
    fontSize: 8.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle callout = TextStyle(
    fontFamily: body,
    fontSize: 8.5,
    height: 1.35,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle toggle = TextStyle(
    fontFamily: body,
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle organLabel = TextStyle(
    fontFamily: display,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle eyebrow = TextStyle(
    fontFamily: display,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.0,
    color: AppColors.textPrimary,
  );
}
