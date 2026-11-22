import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:crane/control/control_app.dart';
import 'package:crane/main.dart';

void main() {
  testWidgets('desktop port control UI loads and navigates', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortControlApp());
    await tester.pumpAndSettle();

    expect(find.text('Port Control & Safety Overview'), findsOneWidget);
    expect(find.text('Vessels in view'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('control-nav-organizations')));
    await tester.pumpAndSettle();
    expect(find.text('Create company'), findsOneWidget);
    expect(find.text('Sign in to load company records.'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('control-nav-vessels')));
    await tester.pumpAndSettle();
    expect(find.text('Registered vessels'), findsOneWidget);
    expect(find.text('Port entry requests'), findsOneWidget);
  });

  testWidgets('mobile port staff control UI loads and navigates', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortControlApp());
    await tester.pumpAndSettle();

    expect(find.text('Port Control'), findsOneWidget);
    expect(find.text('Vessels requiring attention'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('control-mobile-vessels')));
    await tester.pumpAndSettle();
    expect(find.text('MV Ocean Star'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('control-mobile-map')));
    await tester.pumpAndSettle();
    expect(
      find.text('Schematic manual map · No GPS/AIS tracking'),
      findsOneWidget,
    );
  });

  testWidgets('desktop main app presents one integrated system', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();
    expect(find.text('Harbour Management Dashboard'), findsOneWidget);
    expect(find.text('Open incidents'), findsOneWidget);
    expect(find.text('Pending entries'), findsOneWidget);

    expect(find.byKey(const ValueKey('switch-to-control')), findsNothing);
    final companiesNav = find.byKey(const ValueKey('nav-companies'));
    await tester.ensureVisible(companiesNav);
    await tester.tap(companiesNav);
    await tester.pumpAndSettle();
    expect(find.text('Create company'), findsOneWidget);
    expect(find.text('Sign in to load company records.'), findsOneWidget);

    final vesselsNav = find.byKey(const ValueKey('nav-group-vessels'));
    await tester.ensureVisible(vesselsNav);
    await tester.tap(vesselsNav);
    await tester.pumpAndSettle();
    expect(find.text('Register vessel'), findsOneWidget);
    expect(find.byKey(const ValueKey('nav-shipLog')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('nav-group-toggle-vessels')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('nav-shipLog')), findsOneWidget);

    final arrivalsGroup = find.byKey(const ValueKey('nav-group-arrivals'));
    await tester.ensureVisible(arrivalsGroup);
    await tester.tap(arrivalsGroup);
    await tester.pumpAndSettle();
    expect(find.text('Arrivals and shipping'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('nav-group-toggle-arrivals')));
    await tester.pumpAndSettle();
    final requestsNav = find.byKey(const ValueKey('nav-requests'));
    await tester.ensureVisible(requestsNav);
    await tester.tap(requestsNav);
    await tester.pumpAndSettle();
    expect(find.textContaining('ENT-'), findsWidgets);
  });

  testWidgets('mobile main app uses the staff operations shell', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();
    expect(find.text('Daily Operations'), findsOneWidget);
    expect(find.text('Port Staff · Port Klang'), findsOneWidget);
    expect(find.byKey(const ValueKey('open-navigation')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('mobile-nav-cargo')));
    await tester.pumpAndSettle();
    expect(find.text('Registered Cargo'), findsOneWidget);
    expect(find.text('CGO-301'), findsOneWidget);
    expect(find.text('Register cargo'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('mobile-nav-tasks')));
    await tester.pumpAndSettle();
    expect(find.text('My Tasks'), findsOneWidget);
  });
}
