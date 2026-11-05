import 'package:crane/main.dart';
import 'package:crane/operations/mock_data.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('desktop operations UI loads and navigates', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();

    expect(find.text('Good afternoon, Port Administrator'), findsOneWidget);
    expect(find.text('Open incidents'), findsOneWidget);
    expect(find.text('Recent incidents'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-incidents')));
    await tester.pumpAndSettle();
    expect(find.text('Incident Management'), findsOneWidget);
    expect(find.text('Report incident'), findsOneWidget);
    expect(find.text('INC-1042'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('nav-reports')));
    await tester.pumpAndSettle();
    expect(find.text('Operational Reports'), findsOneWidget);
    expect(find.text('Daily Operational Summary Report'), findsOneWidget);
    expect(find.text('Generate report'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('nav-notifications')));
    await tester.pumpAndSettle();
    expect(find.text('Notifications placeholder'), findsOneWidget);
  });

  test('incident and task status come from newest log timestamps', () {
    expect(
      MockData.incidents().first.currentStatus,
      IncidentStatus.investigating,
    );
    expect(MockData.tasks().first.currentStatus, TaskStatus.ongoing);
  });

  testWidgets('mobile staff UI loads and navigates', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();

    expect(find.text('Daily Operations'), findsOneWidget);
    expect(find.text('Hello, Nur Aisyah'), findsOneWidget);
    expect(find.text('Port Staff · Port Klang'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('mobile-nav-tasks')));
    await tester.pumpAndSettle();
    expect(find.text('My Tasks'), findsOneWidget);
    expect(find.text('Update task progress'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('mobile-nav-incidents')));
    await tester.pumpAndSettle();
    expect(find.text('Incident Reports'), findsOneWidget);
    expect(find.text('Submit incident report'), findsOneWidget);
  });
}
