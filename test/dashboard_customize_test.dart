import 'package:crane/system_dashboard_page.dart';
import 'package:crane/dashboard_canvas.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> mount(WidgetTester tester, {double width = 1500}) async {
    tester.view.physicalSize = Size(width, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MaterialApp(home: _Harness()));
  }

  testWidgets(
    'full dashboard edits preserve live totals and fit narrow screens',
    (tester) async {
      tester.view.physicalSize = const Size(1500, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      List<String>? layout;
      var companies = 5;
      late StateSetter refresh;
      final boundaryKey = GlobalKey();
      await tester.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (context, setState) {
              refresh = setState;
              return Scaffold(
                body: RepaintBoundary(
                  key: boundaryKey,
                  child: SystemDashboardPage(
                    incidents: const [],
                    tasks: const [],
                    cargos: const [],
                    movements: const [],
                    vessels: const [],
                    companyCount: companies,
                    userCount: 7,
                    infrastructureCount: 12,
                    onRefreshResources: () {},
                    onOpenIncidents: () {},
                    onOpenTasks: () {},
                    onOpenVessels: () {},
                    onOpenCargo: () {},
                    onOpenNotifications: () {},
                    onOpenReports: () {},
                    layout: layout,
                    onSaveLayout: (value) => setState(() => layout = value),
                  ),
                ),
              );
            },
          ),
        ),
      );
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('remove-tasks')));
      await tester.pumpAndSettle();
      refresh(() => companies = 9);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('target-tasks')), findsNothing);
      expect(find.text('9'), findsOneWidget);
      tester.view.physicalSize = const Size(430, 1200);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Save layout'));
      await tester.pumpAndSettle();
      expect(layout, isNot(contains('tasks')));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'editing is opt-in; cancel restores; hide and add do not duplicate',
    (tester) async {
      await mount(tester);
      expect(find.byType(Draggable<String>), findsNothing);
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      expect(find.byType(Draggable<String>), findsNWidgets(3));
      await tester.tap(find.byKey(const ValueKey('remove-a')));
      await tester.pumpAndSettle();
      expect(find.text('Alpha'), findsNothing);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Alpha'), findsOneWidget);
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('remove-a')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add block'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Alpha'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('target-a')), findsOneWidget);
      await tester.tap(find.text('Save layout'));
      await tester.pumpAndSettle();
      expect(find.text('saved:b,c,a'), findsOneWidget);
      expect(find.byType(Draggable<String>), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('drag changes order and saved layout survives leaving the page', (
    tester,
  ) async {
    await mount(tester);
    await tester.tap(find.text('Customize'));
    await tester.pumpAndSettle();
    final start = tester.getCenter(find.byKey(const ValueKey('drag-a')));
    final end = tester.getCenter(find.byKey(const ValueKey('target-b')));
    await tester.dragFrom(start, end - start);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save layout'));
    await tester.pumpAndSettle();
    expect(find.text('saved:b,a,c'), findsOneWidget);
    await tester.tap(find.text('Switch page'));
    await tester.pumpAndSettle();
    expect(find.text('Customize'), findsNothing);
    await tester.tap(find.text('Switch page'));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('block-b'))).dx,
      lessThan(tester.getTopLeft(find.byKey(const ValueKey('block-a'))).dx),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'empty layout, reset cancellation and narrow layout remain usable',
    (tester) async {
      await mount(tester, width: 430);
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      for (final id in ['a', 'b', 'c']) {
        await tester.ensureVisible(find.byKey(ValueKey('remove-$id')));
        await tester.tap(find.byKey(ValueKey('remove-$id')));
        await tester.pumpAndSettle();
      }
      await tester.ensureVisible(find.text('Save layout'));
      await tester.tap(find.text('Save layout'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('No dashboard blocks selected'),
        findsOneWidget,
      );
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset layout'));
      await tester.pumpAndSettle();
      expect(find.text('Alpha'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Alpha'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}

class _Harness extends StatefulWidget {
  const _Harness();
  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  List<String>? layout;
  bool showDashboard = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        TextButton(
          onPressed: () => setState(() => showDashboard = !showDashboard),
          child: const Text('Switch page'),
        ),
        Text('saved:${layout?.join(',')}'),
        Expanded(
          child: showDashboard
              ? DashboardCanvas(
                  layout: layout,
                  onSave: (value) => setState(() => layout = value),
                  status: const SizedBox.shrink(),
                  headerBuilder: (controls) => controls,
                  tiles: [
                    for (final entry in {
                      'a': 'Alpha',
                      'b': 'Beta',
                      'c': 'Gamma',
                    }.entries)
                      DashboardTile(
                        id: entry.key,
                        title: entry.value,
                        build: (_) => SizedBox(
                          height: 90,
                          child: Center(child: Text(entry.value)),
                        ),
                      ),
                  ],
                )
              : const Text('Another page'),
        ),
      ],
    ),
  );
}
