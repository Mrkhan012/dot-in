import 'package:equatable/equatable.dart';
import 'package:flutter/painting.dart';

import '../../core/theme/app_colors.dart';
import 'metric.dart';

class GaugeBand extends Equatable {
  const GaugeBand({
    required this.label,
    required this.color,
    required this.weight,
  });

  final String label;
  final Color color;

  final double weight;

  factory GaugeBand.fromJson(Map<String, dynamic> json) => GaugeBand(
    label: json['label'] as String,
    color: Color(int.parse(json['color'] as String, radix: 16)),
    weight: (json['weight'] as num).toDouble(),
  );

  @override
  List<Object?> get props => [label, color, weight];
}

class RangeRow extends Equatable {
  const RangeRow({
    required this.range,
    required this.label,
    required this.color,
  });

  final String range;
  final String label;
  final Color color;

  factory RangeRow.fromJson(Map<String, dynamic> json) => RangeRow(
    range: json['range'] as String,
    label: json['label'] as String,
    color: Color(int.parse(json['color'] as String, radix: 16)),
  );

  @override
  List<Object?> get props => [range, label, color];
}

class ImpactFactor extends Equatable {
  const ImpactFactor({required this.title, required this.detail});

  final String title;
  final String detail;

  factory ImpactFactor.fromJson(Map<String, dynamic> json) => ImpactFactor(
    title: json['title'] as String,
    detail: json['detail'] as String,
  );

  @override
  List<Object?> get props => [title, detail];
}

class BloodMarker extends Equatable {
  const BloodMarker({
    required this.id,
    required this.name,
    required this.value,
    required this.unit,
    required this.verdict,
    required this.status,
    required this.bands,
    required this.needleFraction,
    required this.badge,
    required this.ranges,
    required this.impactTitle,
    required this.impactFactors,
    required this.aboutTitle,
    required this.aboutBody,
  });

  final String id;
  final String name;

  final String value;

  final String unit;

  final String verdict;
  final HealthStatus status;
  final List<GaugeBand> bands;

  final double needleFraction;

  final String badge;
  final List<RangeRow> ranges;
  final String impactTitle;
  final List<ImpactFactor> impactFactors;
  final String aboutTitle;
  final String aboutBody;

  factory BloodMarker.fromJson(Map<String, dynamic> json) => BloodMarker(
    id: json['id'] as String,
    name: json['name'] as String,
    value: json['value'] as String,
    unit: json['unit'] as String,
    verdict: json['verdict'] as String,
    status: statusFromJson(json['status']),
    bands: (json['bands'] as List)
        .map((e) => GaugeBand.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    needleFraction: (json['needleFraction'] as num).toDouble(),
    badge: json['badge'] as String,
    ranges: (json['ranges'] as List)
        .map((e) => RangeRow.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    impactTitle: json['impactTitle'] as String,
    impactFactors: (json['impactFactors'] as List)
        .map((e) => ImpactFactor.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    aboutTitle: json['aboutTitle'] as String,
    aboutBody: json['aboutBody'] as String,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    value,
    unit,
    verdict,
    status,
    bands,
    needleFraction,
    badge,
    ranges,
    impactTitle,
    impactFactors,
    aboutTitle,
    aboutBody,
  ];
}
