import 'package:equatable/equatable.dart';

import '../../core/theme/app_colors.dart';

HealthStatus statusFromJson(Object? raw) => switch (raw) {
  'critical' => HealthStatus.critical,
  'warning' => HealthStatus.warning,
  'optimal' => HealthStatus.optimal,
  _ => HealthStatus.healthy,
};

class MetricChip extends Equatable {
  const MetricChip({
    required this.value,
    required this.label,
    required this.status,
  });

  final String value;
  final String label;
  final HealthStatus status;

  factory MetricChip.fromJson(Map<String, dynamic> json) => MetricChip(
    value: json['value'] as String,
    label: json['label'] as String,
    status: statusFromJson(json['status']),
  );

  @override
  List<Object?> get props => [value, label, status];
}

class RiskMetric extends Equatable {
  const RiskMetric({
    required this.name,
    required this.range,
    required this.value,
    required this.status,
  });

  final String name;

  final String range;
  final String value;
  final HealthStatus status;

  factory RiskMetric.fromJson(Map<String, dynamic> json) => RiskMetric(
    name: json['name'] as String,
    range: json['range'] as String,
    value: json['value'] as String,
    status: statusFromJson(json['status']),
  );

  @override
  List<Object?> get props => [name, range, value, status];
}

class RiskAssessment extends Equatable {
  const RiskAssessment({required this.title, required this.metrics});

  final String title;
  final List<RiskMetric> metrics;

  factory RiskAssessment.fromJson(Map<String, dynamic> json) => RiskAssessment(
    title: json['title'] as String,
    metrics: (json['metrics'] as List)
        .map((e) => RiskMetric.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
  );

  @override
  List<Object?> get props => [title, metrics];
}
