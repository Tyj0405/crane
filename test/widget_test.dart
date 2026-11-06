import 'package:crane/main.dart';
import 'package:crane/operations/mock_data.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('desktop unified harbour UI loads and navigates', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();

    expect(find.text('Harbour Management Dashboard'), findsOneWidget);
    expect(find.text('Open incidents'), findsOneWidget);
    expect(find.text('Recent incidents'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-map')));
    await tester.pumpAndSettle();
    expect(find.text('Port Klang infrastructure map'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-incidents')));
    await tester.pumpAndSettle();
    expect(find.text('Incidents'), findsWidgets);
    expect(find.text('Report incident'), findsOneWidget);
    expect(find.text('INC-1042'), findsWidgets);

    final cargoNav = find.byKey(const ValueKey('nav-cargo'));
    await tester.ensureVisible(cargoNav);
    await tester.tap(cargoNav);
    await tester.pumpAndSettle();
    expect(find.text('Cargo'), findsWidgets);
    expect(find.text('Cargo catalogue'), findsWidgets);
    expect(find.text('Containers'), findsWidgets);

    final policiesNav = find.byKey(const ValueKey('nav-policies'));
    await tester.ensureVisible(policiesNav);
    await tester.tap(policiesNav);
    await tester.pumpAndSettle();
    expect(find.text('Resource policies'), findsOneWidget);
  });

  test('incident and task status come from newest log timestamps', () {
    expect(
      MockData.incidents().first.currentStatus,
      IncidentStatus.investigating,
    );
    expect(MockData.tasks().first.currentStatus, TaskStatus.ongoing);
  });

  testWidgets('mobile unified harbour UI uses the same navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();

    expect(find.text('Harbour Management Dashboard'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('open-navigation')));
    await tester.pumpAndSettle();
    final anchorageNav = find.byKey(const ValueKey('nav-anchorages'));
    await tester.ensureVisible(anchorageNav);
    await tester.tap(anchorageNav);
    await tester.pumpAndSettle();
    expect(find.text('Anchorages'), findsWidgets);
    expect(find.text('Anchorage A'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('open-navigation')));
    await tester.pumpAndSettle();
    final requestsNav = find.byKey(const ValueKey('nav-requests'));
    await tester.ensureVisible(requestsNav);
    await tester.tap(requestsNav);
    await tester.pumpAndSettle();
    expect(find.text('Requests'), findsWidgets);
    expect(find.textContaining('ENT-'), findsWidgets);
  });
}
