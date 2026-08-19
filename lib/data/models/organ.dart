import 'package:equatable/equatable.dart';
import 'package:flutter/painting.dart';

import '../../core/theme/app_colors.dart';
import 'chart_series.dart';
import 'metric.dart';
import 'recommendation.dart';

class Organ extends Equatable {
  const Organ({
    required this.id,
    required this.name,
    required this.icon,
    required this.hero,
    required this.status,
  });

  final String id;
  final String name;

  final String icon;

  final String hero;
  final HealthStatus status;

  factory Organ.fromJson(Map<String, dynamic> json) => Organ(
    id: json['id'] as String,
    name: json['name'] as String,
    icon: json['icon'] as String,
    hero: json['hero'] as String? ?? json['icon'] as String,
    status: statusFromJson(json['status']),
  );

  @override
  List<Object?> get props => [id, name, icon, hero, status];
}

class OrganCallout extends Equatable {
  const OrganCallout({
    required this.text,
    required this.link,
    required this.status,
    required this.position,
    required this.anchor,
  });

  final String text;

  final String? link;
  final HealthStatus status;

  final Alignment position;

  final Alignment anchor;

  factory OrganCallout.fromJson(Map<String, dynamic> json) => OrganCallout(
    text: json['text'] as String,
    link: json['link'] as String?,
    status: statusFromJson(json['status']),
    position: _alignment(json['position'] as List),
    anchor: _alignment(json['anchor'] as List),
  );

  static Alignment _alignment(List<dynamic> xy) =>
      Alignment((xy[0] as num).toDouble(), (xy[1] as num).toDouble());

  @override
  List<Object?> get props => [text, link, status, position, anchor];
}

class OrganDetail extends Equatable {
  const OrganDetail({
    required this.organId,
    required this.overviewTitle,
    required this.callouts,
    required this.conditions,
    required this.recommendation,
    required this.strengths,
    required this.weaknesses,
    required this.riskAssessment,
  });

  final String organId;

  final String overviewTitle;
  final List<OrganCallout> callouts;

  final List<OrganCondition> conditions;

  final Recommendation recommendation;
  final List<MetricChip> strengths;
  final List<MetricChip> weaknesses;
  final RiskAssessment riskAssessment;

  factory OrganDetail.fromJson(Map<String, dynamic> json) => OrganDetail(
    organId: json['organId'] as String,
    overviewTitle: json['overviewTitle'] as String,
    callouts: (json['callouts'] as List)
        .map((e) => OrganCallout.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    conditions: (json['conditions'] as List)
        .map((e) => OrganCondition.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    recommendation: Recommendation.fromJson(
      json['recommendation'] as Map<String, dynamic>,
    ),
    strengths: (json['strengths'] as List)
        .map((e) => MetricChip.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    weaknesses: (json['weaknesses'] as List)
        .map((e) => MetricChip.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    riskAssessment: RiskAssessment.fromJson(
      json['riskAssessment'] as Map<String, dynamic>,
    ),
  );

  @override
  List<Object?> get props => [
    organId,
    overviewTitle,
    callouts,
    conditions,
    recommendation,
    strengths,
    weaknesses,
    riskAssessment,
  ];
}

class OrganCondition extends Equatable {
  const OrganCondition({
    required this.title,
    required this.score,
    required this.status,
    this.recommendation,
  });

  final String title;

  final double score;
  final HealthStatus status;

  final Recommendation? recommendation;

  factory OrganCondition.fromJson(Map<String, dynamic> json) => OrganCondition(
    title: json['title'] as String,
    score: (json['score'] as num).toDouble(),
    status: statusFromJson(json['status']),
    recommendation: json['recommendation'] == null
        ? null
        : Recommendation.fromJson(
            json['recommendation'] as Map<String, dynamic>,
          ),
  );

  @override
  List<Object?> get props => [title, score, status, recommendation];
}

class PanelSection extends Equatable {
  const PanelSection({
    required this.id,
    required this.title,
    required this.organs,
    required this.markerIds,
  });

  final String id;
  final String title;

  final List<Organ> organs;

  final List<String> markerIds;

  factory PanelSection.fromJson(Map<String, dynamic> json) => PanelSection(
    id: json['id'] as String,
    title: json['title'] as String,
    organs: (json['organs'] as List? ?? const [])
        .map((e) => Organ.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    markerIds: (json['markerIds'] as List? ?? const []).cast<String>(),
  );

  @override
  List<Object?> get props => [id, title, organs, markerIds];
}

class HealthOverview extends Equatable {
  const HealthOverview({
    required this.title,
    required this.callouts,
    required this.chart,
    required this.genomic,
    required this.immuneTitle,
    required this.immuneScore,
    required this.immuneStatus,
    required this.immuneRecommendation,
    required this.strengths,
    required this.weaknesses,
  });

  final String title;
  final List<OrganCallout> callouts;
  final NeuroChart chart;
  final GenomicInsight genomic;
  final String immuneTitle;
  final double immuneScore;
  final HealthStatus immuneStatus;
  final Recommendation immuneRecommendation;
  final List<MetricChip> strengths;
  final List<MetricChip> weaknesses;

  factory HealthOverview.fromJson(Map<String, dynamic> json) => HealthOverview(
    title: json['title'] as String,
    callouts: (json['callouts'] as List)
        .map((e) => OrganCallout.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    chart: NeuroChart.fromJson(json['chart'] as Map<String, dynamic>),
    genomic: GenomicInsight.fromJson(json['genomic'] as Map<String, dynamic>),
    immuneTitle: json['immuneTitle'] as String,
    immuneScore: (json['immuneScore'] as num).toDouble(),
    immuneStatus: statusFromJson(json['immuneStatus']),
    immuneRecommendation: Recommendation.fromJson(
      json['immuneRecommendation'] as Map<String, dynamic>,
    ),
    strengths: (json['strengths'] as List)
        .map((e) => MetricChip.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    weaknesses: (json['weaknesses'] as List)
        .map((e) => MetricChip.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
  );

  @override
  List<Object?> get props => [
    title,
    callouts,
    chart,
    genomic,
    immuneTitle,
    immuneScore,
    immuneStatus,
    immuneRecommendation,
    strengths,
    weaknesses,
  ];
}

class GenomicInsight extends Equatable {
  const GenomicInsight({
    required this.title,
    required this.body,
    required this.scoreLabel,
    required this.scoreCaption,
    required this.score,
  });

  final String title;
  final String body;

  final String scoreLabel;

  final String scoreCaption;
  final double score;

  factory GenomicInsight.fromJson(Map<String, dynamic> json) => GenomicInsight(
    title: json['title'] as String,
    body: json['body'] as String,
    scoreLabel: json['scoreLabel'] as String,
    scoreCaption: json['scoreCaption'] as String,
    score: (json['score'] as num).toDouble(),
  );

  @override
  List<Object?> get props => [title, body, scoreLabel, scoreCaption, score];
}
