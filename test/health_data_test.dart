import 'package:dotsin/data/datasources/health_local_data_source.dart';
import 'package:dotsin/data/models/health_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HealthData data;

  setUpAll(() async {
    data = await const HealthLocalDataSource().load();
  });

  test('every organ in the panel has a detail payload', () {
    for (final organ in data.organs) {
      expect(
        data.details[organ.id],
        isNotNull,
        reason: 'no detail entry for "${organ.id}"',
      );
    }
  });

  test('every marker id listed by a section exists', () {
    for (final section in data.sections) {
      for (final id in section.markerIds) {
        expect(data.markers[id], isNotNull, reason: 'unknown marker "$id"');
      }
    }
  });

  test('organ conditions and callouts are populated', () {
    for (final detail in data.details.values) {
      expect(detail.conditions, isNotEmpty);
      expect(detail.callouts, isNotEmpty);
      expect(detail.riskAssessment.metrics, isNotEmpty);
    }
  });

  group('markerIdFor', () {
    test('matches a label that slugs straight onto a marker id', () {
      expect(data.markerIdFor('Mentzer'), 'mentzer');
      expect(data.markerIdFor('HCV AntiBody'), 'hcv_antibody');
    });

    test('matches a label the dataset spells differently', () {
      expect(data.markerIdFor('Apolipoprotine A1'), 'apolipoprotein_a1');
    });

    test('returns null rather than a loose near-match', () {
      expect(data.markerIdFor('Prothorombine Time'), isNull);
      expect(data.markerIdFor('Immunoglobulim E2'), isNull);
    });
  });
}
