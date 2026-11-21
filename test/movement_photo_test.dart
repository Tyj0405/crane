import 'package:crane/api/harbour_api.dart';
import 'dart:convert';
import 'dart:async';
import 'dart:typed_data';
import 'package:crane/operations/cargo_movement_details_dialog.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  refreshTests();
  for (final size in [const Size(1200, 900), const Size(390, 844)]) {
    testWidgets('movement photo expands and closes at $size', (tester) async {
      final semantics = tester.ensureSemantics();
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      var requests = 0;
      final download = Completer<Uint8List>();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => CargoMovementDetailsDialog(
                    movement: CargoMovement(
                      id: 1,
                      type: CargoMovementType.onloading,
                      shippingLabelId: 1,
                      vesselId: 1,
                      vesselName: 'Test vessel',
                      createdAt: DateTime(2026),
                      items: const [
                        ShippingListItem(
                          id: 91,
                          cargoId: 1,
                          cargoName: 'Cargo',
                          images: [
                            RecordImage(
                              file: SchemaFile(
                                id: 77,
                                filename: 'saved.png',
                                url: '',
                                sizeKb: 1,
                                mimetype: 'image/png',
                                uploaderId: 1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    viewFile: (_) {
                      requests++;
                      return download.future;
                    },
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(requests, 0);
      final chip = find.byKey(const ValueKey('shipping-photo-91-77'));
      await tester.tap(chip);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      download.complete(
        base64Decode(
          'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(Image), findsOneWidget);
      expect(requests, 1);
      await tester.tap(chip);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      semantics.dispose();
    });
  }
}

void refreshTests() {
  for (final size in [const Size(1200, 900), const Size(390, 844)]) {
    testWidgets(
      'movement retries a failed load without returning a Future from setState at $size',
      (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));
        var loads = 0;
        final result = Completer<CargoMovement>();
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: CargoMovementDetailsDialog(
                movement: refreshMovement(),
                loadDetails: (_) {
                  if (++loads == 1) {
                    return Future.error('Temporary load failure');
                  }
                  return result.future;
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.textContaining('Temporary load failure'), findsOneWidget);
        await tester.tap(find.text('Retry'));
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(find.byType(LinearProgressIndicator), findsOneWidget);
        result.complete(refreshMovement());
        await tester.pumpAndSettle();
        expect(loads, 2);
        expect(find.text('Vessel: Test vessel'), findsOneWidget);
        expect(find.textContaining('Temporary load failure'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'movement refreshes details and parent after successful mutation at $size',
      (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final gateway = RefreshGateway();
        var loads = 0;
        var changed = 0;
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: CargoMovementDetailsDialog(
                movement: refreshMovement(),
                gateway: gateway,
                loadDetails: (_) async {
                  loads++;
                  return refreshMovement(removed: gateway.removed);
                },
                onChanged: () async {
                  changed++;
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Remove item'));
        await tester.tap(find.text('Remove item'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(FilledButton, 'Remove'));
        await tester.pumpAndSettle();
        expect(gateway.removed, true);
        expect(loads, 2);
        expect(changed, 1);
        expect(find.text('Remove item'), findsNothing);
        expect(find.textContaining('setState()'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  }
}

CargoMovement refreshMovement({bool removed = false}) => CargoMovement(
  id: 1,
  type: CargoMovementType.unloading,
  shippingLabelId: 3,
  vesselId: 23,
  vesselName: 'Test vessel',
  createdAt: DateTime(2026),
  items: removed
      ? []
      : [const ShippingListItem(id: 91, cargoId: 2, cargoName: 'Test cargo')],
);

class RefreshGateway implements ShippingGateway {
  bool removed = false;
  @override
  Future<void> removeMovementItem(CargoMovement movement, int itemId) async {
    expect(movement.shippingLabelId, 3);
    expect(itemId, 91);
    removed = true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
