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

    expect(find.byKey(const ValueKey('nav-terminals')), findsNothing);
    expect(find.byKey(const ValueKey('nav-group-port')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('nav-port')));
    await tester.pumpAndSettle();
    expect(find.text('Ports'), findsOneWidget);
    expect(find.textContaining('UI preview'), findsOneWidget);
    expect(find.byKey(const ValueKey('nav-terminals')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('nav-storage')));
    await tester.pumpAndSettle();
    expect(find.text('Storage facilities'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-map')));
    await tester.pumpAndSettle();
    expect(find.text('Port Klang infrastructure map'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-group-activities')));
    await tester.pumpAndSettle();
    expect(find.text('Operational activities'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('activities-task-calendar')),
      findsOneWidget,
    );
    expect(find.text('Task calendar'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('nav-group-toggle-activities')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('nav-incidents')));
    await tester.pumpAndSettle();
    expect(find.text('Incidents'), findsWidgets);
    expect(find.text('Report incident'), findsOneWidget);
    expect(find.text('INC-1042'), findsWidgets);

    final cargoNav = find.byKey(const ValueKey('nav-group-cargo'));
    await tester.ensureVisible(cargoNav);
    await tester.tap(cargoNav);
    await tester.pumpAndSettle();
    expect(find.text('Cargo'), findsWidgets);
    expect(find.text('Cargo catalogue'), findsWidgets);
    expect(find.text('Containers'), findsWidgets);

    expect(find.byKey(const ValueKey('nav-group-users')), findsNothing);
    final usersNav = find.byKey(const ValueKey('nav-users'));
    await tester.ensureVisible(usersNav);
    await tester.tap(usersNav);
    await tester.pumpAndSettle();
    expect(find.text('Roles'), findsOneWidget);
    expect(find.byKey(const ValueKey('nav-policies')), findsNothing);
    await tester.tap(find.text('Policies'));
    await tester.pumpAndSettle();
    expect(find.text('Available policies'), findsOneWidget);
  });

  test('incident and task status come from newest log timestamps', () {
    expect(
      MockData.incidents().first.currentStatus,
      IncidentStatus.investigating,
    );
    expect(MockData.tasks().first.currentStatus, TaskStatus.ongoing);
  });

  testWidgets('mobile main app opens the existing staff operations UI', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();

    expect(find.text('Daily Operations'), findsOneWidget);
    expect(find.text('Port Staff · Port Klang'), findsOneWidget);
    expect(find.text('Hello, Nur Aisyah'), findsOneWidget);
    expect(find.byKey(const ValueKey('open-navigation')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('mobile-nav-cargo')));
    await tester.pumpAndSettle();
    expect(find.text('Registered Cargo'), findsOneWidget);
    expect(find.text('Record cargo operation'), findsWidgets);
    expect(find.text('Register cargo'), findsNothing);
    expect(find.text('Manage links'), findsNothing);
  });
}
