import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color black = Color(0xFF000000);
  static const Color scaffold = Color(0xFF010203);
  static const Color surface = Color(0xFF101214);
  static const Color surfaceRaised = Color(0xFF17191C);
  static const Color surfaceSunken = Color(0xFF0A0C0E);
  static const Color hairline = Color(0xFF232629);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB6BCC2);
  static const Color textTertiary = Color(0xFF7E868E);
  static const Color textMuted = Color(0xFF565D64);

  static const Color green = Color(0xFF2FD35B);
  static const Color greenBright = Color(0xFF63F07E);
  static const Color greenDeep = Color(0xFF0B7A34);

  static const Color amber = Color(0xFFF5A524);
  static const Color amberBright = Color(0xFFFFD027);
  static const Color amberDeep = Color(0xFF6B4A05);

  static const Color red = Color(0xFFF03D3D);
  static const Color redBright = Color(0xFFFF6B6B);
  static const Color redDeep = Color(0xFF6E1414);

  static const Color cyan = Color(0xFF29D6F5);
  static const Color cyanBright = Color(0xFF7FEFFF);
  static const Color blue = Color(0xFF1F6FEB);

  static const Color glowGreen = Color(0xFF0E4D22);
  static const Color glowRed = Color(0xFF4A0F0F);
  static const Color glowAmber = Color(0xFF4A3505);

  static LinearGradient ambientWash(Color tint) => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [black, black, tint.withValues(alpha: 0.35), tint],
    stops: const [0.0, 0.45, 0.8, 1.0],
  );

  static LinearGradient metricRow(Color tint) => LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [tint.withValues(alpha: 0.30), tint.withValues(alpha: 0.04)],
  );

  static SweepGradient ringSweep(Color tint, double rotation) => SweepGradient(
    colors: [tint.withValues(alpha: 0.25), tint, tint.withValues(alpha: 0.95)],
    stops: const [0.0, 0.6, 1.0],
    transform: GradientRotation(rotation),
  );
}

enum HealthStatus { critical, warning, healthy, optimal }

extension HealthStatusX on HealthStatus {
  Color get color => switch (this) {
    HealthStatus.critical => AppColors.red,
    HealthStatus.warning => AppColors.amber,
    HealthStatus.healthy => AppColors.green,
    HealthStatus.optimal => AppColors.greenBright,
  };

  Color get glow => switch (this) {
    HealthStatus.critical => AppColors.glowRed,
    HealthStatus.warning => AppColors.glowAmber,
    HealthStatus.healthy || HealthStatus.optimal => AppColors.glowGreen,
  };

  String get label => switch (this) {
    HealthStatus.critical => 'Critical',
    HealthStatus.warning => 'Moderate',
    HealthStatus.healthy => 'Healthy',
    HealthStatus.optimal => 'Optimal',
  };

  static HealthStatus fromScore(double score) {
    if (score < 40) return HealthStatus.critical;
    if (score < 70) return HealthStatus.warning;
    if (score < 85) return HealthStatus.healthy;
    return HealthStatus.optimal;
  }
}
