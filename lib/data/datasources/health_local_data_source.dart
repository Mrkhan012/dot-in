import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../models/health_data.dart';

class HealthLocalDataSource {
  const HealthLocalDataSource({AssetBundle? bundle}) : _bundle = bundle;

  static const String assetPath = 'assets/data/health_data.json';

  final AssetBundle? _bundle;

  AssetBundle get _resolved => _bundle ?? rootBundle;

  Future<HealthData> load() async {
    final raw = await _resolved.loadString(assetPath);
    return HealthData.fromJson(json.decode(raw) as Map<String, dynamic>);
  }
}
