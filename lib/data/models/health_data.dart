import 'package:equatable/equatable.dart';

import 'blood_marker.dart';
import 'organ.dart';

export 'blood_marker.dart';
export 'chart_series.dart';
export 'metric.dart';
export 'organ.dart';
export 'recommendation.dart';

class HealthData extends Equatable {
  const HealthData({
    required this.overview,
    required this.sections,
    required this.details,
    required this.markers,
  });

  final HealthOverview overview;

  final List<PanelSection> sections;

  final Map<String, OrganDetail> details;

  final Map<String, BloodMarker> markers;

  List<Organ> get organs => [for (final s in sections) ...s.organs];

  Organ? organById(String id) => organs.where((o) => o.id == id).firstOrNull;

  String? markerIdFor(String label) {
    final slug = label.trim().toLowerCase().replaceAll(
      RegExp(r'[^a-z0-9]+'),
      '_',
    );
    if (markers.containsKey(slug)) return slug;

    const minSharedPrefix = 8;
    final near = markers.keys
        .where((id) => _sharedPrefix(id, slug) >= minSharedPrefix)
        .toList(growable: false);
    return near.length == 1 ? near.single : null;
  }

  static int _sharedPrefix(String a, String b) {
    final limit = a.length < b.length ? a.length : b.length;
    var i = 0;
    while (i < limit && a.codeUnitAt(i) == b.codeUnitAt(i)) {
      i++;
    }
    return i;
  }

  factory HealthData.fromJson(Map<String, dynamic> json) {
    final details = (json['details'] as List).map(
      (e) => OrganDetail.fromJson(e as Map<String, dynamic>),
    );
    final markers = (json['markers'] as List).map(
      (e) => BloodMarker.fromJson(e as Map<String, dynamic>),
    );

    return HealthData(
      overview: HealthOverview.fromJson(
        json['overview'] as Map<String, dynamic>,
      ),
      sections: (json['sections'] as List)
          .map((e) => PanelSection.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
      details: {for (final d in details) d.organId: d},
      markers: {for (final m in markers) m.id: m},
    );
  }

  @override
  List<Object?> get props => [overview, sections, details, markers];
}
