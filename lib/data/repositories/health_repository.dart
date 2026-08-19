import 'package:flutter/foundation.dart' show SynchronousFuture;

import '../datasources/health_local_data_source.dart';
import '../models/health_data.dart';

class HealthRepository {
  HealthRepository({HealthLocalDataSource? dataSource})
    : _dataSource = dataSource ?? const HealthLocalDataSource();

  HealthRepository.preloaded(HealthData data)
    : _dataSource = const HealthLocalDataSource(),
      _cache = SynchronousFuture(data);

  final HealthLocalDataSource _dataSource;
  Future<HealthData>? _cache;

  Future<HealthData> fetch() => _cache ??= _dataSource.load();

  Future<HealthOverview> fetchOverview() async => (await fetch()).overview;

  Future<List<PanelSection>> fetchSections() async => (await fetch()).sections;

  Future<OrganDetail?> fetchOrganDetail(String organId) async =>
      (await fetch()).details[organId];

  Future<Organ?> fetchOrgan(String organId) async =>
      (await fetch()).organById(organId);

  Future<BloodMarker?> fetchMarker(String markerId) async =>
      (await fetch()).markers[markerId];

  Future<Map<String, String>> resolveMarkerIds(Iterable<String> labels) async {
    final data = await fetch();
    return {for (final label in labels) label: ?data.markerIdFor(label)};
  }

  void invalidate() => _cache = null;
}
