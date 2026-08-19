import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Size;

import 'package:dotsin/core/widgets/score_ring.dart';
import 'package:dotsin/data/datasources/health_local_data_source.dart';
import 'package:dotsin/data/models/health_data.dart';
import 'package:dotsin/data/repositories/health_repository.dart';
import 'package:dotsin/presentation/app.dart';
import 'package:flutter/widgets.dart' show CustomScrollView;
import 'package:flutter_test/flutter_test.dart';

HealthData _dataset() => HealthData.fromJson(
  json.decode(File(HealthLocalDataSource.assetPath).readAsStringSync())
      as Map<String, dynamic>,
);

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 1600));
}

Future<void> _pumpApp(
  WidgetTester tester, {
  Size size = const Size(390, 1600),
}) async {
  tester.view
    ..physicalSize = size * 3
    ..devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    HealthHubApp(repository: HealthRepository.preloaded(_dataset())),
  );
  await _settle(tester);
}

void main() {
  testWidgets('overview renders the body, the chart and the immune ring', (
    tester,
  ) async {
    await _pumpApp(tester);

    expect(find.text('Health Conditions Overview'), findsOneWidget);
    expect(
      find.text('Dopamine Levels During Physical Activity'),
      findsOneWidget,
    );
    expect(find.text('Immune system strength'), findsOneWidget);
    expect(find.byType(ScoreRing), findsOneWidget);
  });

  testWidgets('the mode switch swaps the chart for the genomic card', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Genotype'));
    await _settle(tester);

    expect(find.text('ABOUT Hyperprolactinemia'), findsOneWidget);
    expect(find.text('Dopamine Levels During Physical Activity'), findsNothing);
  });

  testWidgets('the drawer opens and an organ pushes its detail screen', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.byTooltip('Metrics'));
    await _settle(tester);
    expect(find.text('Organ Metrics'), findsOneWidget);

    await tester.tap(find.text('Lungs'));
    await _settle(tester);

    expect(find.text('Lungs Conditions Overview'), findsOneWidget);
  });

  testWidgets('a risk row with a marker behind it opens the marker screen', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.byTooltip('Metrics'));
    await _settle(tester);
    await tester.tap(find.text('Heart'));
    await _settle(tester);

    final row = find.text('Mentzer').first;
    await tester.dragUntilVisible(
      row,
      find.byType(CustomScrollView),
      const Offset(0, -240),
      maxIteration: 40,
    );
    await _settle(tester);
    await tester.tap(row);
    await _settle(tester);

    expect(find.text('RANGES'), findsOneWidget);
    expect(find.text('Moderate 36.7'), findsOneWidget);
  });

  for (final size in const [
    Size(320, 720),
    Size(390, 1600),
    Size(430, 1800),
    Size(768, 2000),
  ]) {
    testWidgets('overview and an organ screen lay out at ${size.width}', (
      tester,
    ) async {
      await _pumpApp(tester, size: size);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Metrics'));
      await _settle(tester);
      await tester.tap(find.text('kidneys'));
      await _settle(tester);

      expect(find.text('Kidney Conditions Overview'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
