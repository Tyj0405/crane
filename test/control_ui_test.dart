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

  testWidgets('desktop main app switches between both system modules', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();
    expect(find.text('Open incidents'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('switch-to-control')));
    await tester.pumpAndSettle();
    expect(find.text('Port Control & Safety Overview'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('switch-to-operations')));
    await tester.pumpAndSettle();
    expect(find.text('Open incidents'), findsOneWidget);
  });

  testWidgets('mobile main app switches between both staff modules', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CraneApp());
    await tester.pumpAndSettle();
    expect(find.text('Daily Operations'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('switch-to-control-mobile')));
    await tester.pumpAndSettle();
    expect(find.text('Port Control'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('switch-to-operations-mobile')));
    await tester.pumpAndSettle();
    expect(find.text('Daily Operations'), findsOneWidget);
  });
}
