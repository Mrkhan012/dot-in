import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_typography.dart';

abstract final class AppTheme {
  static const double designWidth = 390;

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.scaffold,
    fontFamily: AppTypography.body,
    colorScheme: const ColorScheme.dark(
      surface: AppColors.surface,
      primary: AppColors.green,
      secondary: AppColors.cyan,
      error: AppColors.red,
      onSurface: AppColors.textPrimary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppTypography.appBarTitle,
      iconTheme: IconThemeData(color: AppColors.textPrimary, size: 22),
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.hairline,
      thickness: 1,
      space: 1,
    ),
    splashFactory: InkSparkle.splashFactory,

    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );
}

extension ResponsiveX on num {
  double s(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final ratio = (width / AppTheme.designWidth).clamp(0.82, 1.35);
    return this * ratio;
  }
}

class NoGlowBehavior extends ScrollBehavior {
  const NoGlowBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;
}
