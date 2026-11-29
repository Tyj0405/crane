import 'dart:async';
import 'package:crane/dashboard_layout_store.dart';
import 'package:crane/dashboard_canvas.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    final previous = SharedPreferencesAsyncPlatform.instance;
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    addTearDown(() => SharedPreferencesAsyncPlatform.instance = previous);
  });

  test(
    'fresh store restores order and empty layout; accounts remain separate',
    () async {
      final key = DashboardLayoutStore.accountKey(
        'http://server:8080/',
        't1',
        42,
      );
      expect(
        key,
        DashboardLayoutStore.accountKey('http://server:8080', 't1', 42),
      );
      final store = DashboardLayoutStore();
      expect(await store.load(key), isNull);
      await store.save(key, ['cargo', 'tasks']);
      expect(await DashboardLayoutStore().load(key), ['cargo', 'tasks']);
      for (final other in [
        DashboardLayoutStore.accountKey('http://server:8080', 't1', 43),
        DashboardLayoutStore.accountKey('http://server:8080', 't2', 42),
        DashboardLayoutStore.accountKey('http://other:8080', 't1', 42),
      ]) {
        expect(await store.load(other), isNull);
      }
      await store.save(key, []);
      expect(await DashboardLayoutStore().load(key), isEmpty);
    },
  );

  testWidgets(
    'saved hide/order survives destroying and reopening the dashboard',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final key = DashboardLayoutStore.accountKey('http://server', 't1', 1);
      final store = DashboardLayoutStore();
      Future<void> open() async {
        final loaded = await store.load(key);
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: DashboardCanvas(
                tiles: tiles,
                layout: loaded,
                onSave: (layout) => store.save(key, layout),
                status: const SizedBox.shrink(),
                headerBuilder: (controls) => controls,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      await open();
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('remove-c')));
      await tester.pumpAndSettle();
      final start = tester.getCenter(find.byKey(const ValueKey('drag-a')));
      final end = tester.getCenter(find.byKey(const ValueKey('target-b')));
      await tester.dragFrom(start, end - start);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save layout'));
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox.shrink());
      await open();
      expect(find.byKey(const ValueKey('block-c')), findsNothing);
      expect(
        tester.getTopLeft(find.byKey(const ValueKey('block-b'))).dx,
        lessThan(tester.getTopLeft(find.byKey(const ValueKey('block-a'))).dx),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'failed save keeps edits, retry waits for storage, cancel does not save',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var calls = 0;
      final pending = Completer<void>();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DashboardCanvas(
              tiles: tiles,
              layout: null,
              onSave: (layout) async {
                calls++;
                expect(layout, ['b', 'c']);
                if (calls == 1) throw StateError('disk unavailable');
                await pending.future;
              },
              status: const SizedBox.shrink(),
              headerBuilder: (controls) => controls,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('remove-a')));
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(calls, 0);
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('remove-a')));
      await tester.tap(find.text('Save layout'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Could not save the layout'), findsOneWidget);
      expect(find.byKey(const ValueKey('target-a')), findsNothing);
      await tester.tap(find.text('Save layout'));
      await tester.pump();
      await tester.tap(find.text('Saving…'));
      await tester.pump();
      expect(calls, 2);
      expect(find.text('Customize'), findsNothing);
      pending.complete();
      await tester.pumpAndSettle();
      expect(find.text('Customize'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

final tiles = [
  for (final id in ['a', 'b', 'c'])
    DashboardTile(
      id: id,
      title: id,
      build: (_) => SizedBox(height: 90, child: Text(id)),
    ),
];
