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

    await tester.tap(find.byKey(const ValueKey('nav-incidents')));
    await tester.pumpAndSettle();
    expect(find.text('Incidents'), findsWidgets);
    expect(find.text('Report incident'), findsOneWidget);
    expect(find.text('INC-1042'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('nav-cargo')));
    await tester.pumpAndSettle();
    expect(find.text('Cargo'), findsWidgets);
    expect(find.text('Shipping labels'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('nav-users')));
    await tester.pumpAndSettle();
    expect(find.text('Users & authentication'), findsOneWidget);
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
    await tester.tap(find.byKey(const ValueKey('nav-tasks')));
    await tester.pumpAndSettle();
    expect(find.text('Tasks'), findsWidgets);
    expect(find.text('Create task'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('open-navigation')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('nav-incidents')));
    await tester.pumpAndSettle();
    expect(find.text('Incidents'), findsWidgets);
    expect(find.text('Report incident'), findsOneWidget);
  });
}
