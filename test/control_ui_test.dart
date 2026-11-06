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
    expect(find.text('Company profiles'), findsOneWidget);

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
    expect(find.text('Company profiles'), findsOneWidget);

    final vesselsNav = find.byKey(const ValueKey('nav-vessels'));
    await tester.ensureVisible(vesselsNav);
    await tester.tap(vesselsNav);
    await tester.pumpAndSettle();
    expect(find.text('Register vessel'), findsOneWidget);

    final requestsNav = find.byKey(const ValueKey('nav-requests'));
    await tester.ensureVisible(requestsNav);
    await tester.tap(requestsNav);
    await tester.pumpAndSettle();
    expect(find.textContaining('ENT-'), findsWidgets);
  });

  testWidgets('mobile main app uses one integrated drawer', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();
    expect(find.text('Harbour Management Dashboard'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('open-navigation')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('nav-terminals')));
    await tester.pumpAndSettle();
    expect(find.text('Terminals'), findsOneWidget);
    expect(find.text('Westport Cargo Terminal'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('open-navigation')));
    await tester.pumpAndSettle();
    final shipLogNav = find.byKey(const ValueKey('nav-shipLog'));
    await tester.ensureVisible(shipLogNav);
    await tester.tap(shipLogNav);
    await tester.pumpAndSettle();
    expect(find.text('Shipping vessel docking state'), findsOneWidget);
  });
}
