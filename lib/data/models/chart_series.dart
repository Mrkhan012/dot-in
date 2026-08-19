import 'package:equatable/equatable.dart';

class ChartPoint extends Equatable {
  const ChartPoint(this.x, this.y);

  final double x;
  final double y;

  factory ChartPoint.fromJson(List<dynamic> json) =>
      ChartPoint((json[0] as num).toDouble(), (json[1] as num).toDouble());

  @override
  List<Object?> get props => [x, y];
}

class ChartSeries extends Equatable {
  const ChartSeries({
    required this.id,
    required this.name,
    required this.points,
  });

  final String id;
  final String name;
  final List<ChartPoint> points;

  factory ChartSeries.fromJson(Map<String, dynamic> json) => ChartSeries(
    id: json['id'] as String,
    name: json['name'] as String,
    points: (json['points'] as List)
        .map((e) => ChartPoint.fromJson(e as List<dynamic>))
        .toList(growable: false),
  );

  @override
  List<Object?> get props => [id, name, points];
}

class NeuroChart extends Equatable {
  const NeuroChart({
    required this.title,
    required this.axisLabel,
    required this.series,
    required this.legend,
  });

  final String title;

  final String axisLabel;
  final List<ChartSeries> series;

  final List<String> legend;

  factory NeuroChart.fromJson(Map<String, dynamic> json) => NeuroChart(
    title: json['title'] as String,
    axisLabel: json['axisLabel'] as String,
    series: (json['series'] as List)
        .map((e) => ChartSeries.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    legend: (json['legend'] as List).cast<String>(),
  );

  @override
  List<Object?> get props => [title, axisLabel, series, legend];
}
