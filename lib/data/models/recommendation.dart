import 'package:equatable/equatable.dart';

import '../../core/theme/app_colors.dart';
import 'metric.dart';

class Recommendation extends Equatable {
  const Recommendation({
    required this.title,
    required this.intro,
    required this.points,
    required this.numbered,
    required this.status,
  });

  final String title;

  final String? intro;
  final List<String> points;
  final bool numbered;
  final HealthStatus status;

  factory Recommendation.fromJson(Map<String, dynamic> json) => Recommendation(
    title: json['title'] as String,
    intro: json['intro'] as String?,
    points: (json['points'] as List).cast<String>(),
    numbered: json['numbered'] as bool? ?? false,
    status: statusFromJson(json['status']),
  );

  @override
  List<Object?> get props => [title, intro, points, numbered, status];
}
