import 'package:crane/operations/cargo_movement_details_dialog.dart';
import 'package:crane/operations/desktop/cargo_request_history_page.dart';
import 'package:crane/operations/desktop/shipping_label_details_dialog.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

ShippingLabel label(int id) => ShippingLabel(
  id: id,
  companyId: id,
  companyName: 'Owner $id',
  shippingCompanyId: 50,
  shippingCompanyName: 'Ocean Freight',
  createdAt: DateTime(2026, 11, id, 23, 59),
  routes: const [],
  items: [ShippingListItem(id: id, cargoId: id, cargoName: 'Cargo $id')],
);

final movement = CargoMovement(
  id: 21,
  type: CargoMovementType.unloading,
  shippingLabelId: 2,
  vesselId: 7,
  vesselName: 'Eastern Crest',
  createdAt: DateTime(2026, 11, 3),
  items: label(2).items,
);

Future<void> mount(WidgetTester tester, CargoRequestHistoryPage page) async {
  tester.view.physicalSize = const Size(1200, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: page)));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'search finds linked vessel and cargo, with newest requests first',
    (tester) async {
      await mount(
        tester,
        CargoRequestHistoryPage(
          labels: [label(1), label(2)],
          movements: [movement],
        ),
      );
      expect(
        tester.getTopLeft(find.text('SHP-2 · Owner 2')).dy,
        lessThan(tester.getTopLeft(find.text('SHP-1 · Owner 1')).dy),
      );
      await tester.enterText(find.byType(TextField), 'eastern crest');
      await tester.pumpAndSettle();
      expect(find.text('SHP-2 · Owner 2'), findsOneWidget);
      expect(find.text('SHP-1 · Owner 1'), findsNothing);
      await tester.enterText(find.byType(TextField), 'CGO-1');
      await tester.pumpAndSettle();
      expect(find.text('SHP-1 · Owner 1'), findsOneWidget);
      expect(find.text('SHP-2 · Owner 2'), findsNothing);
      await tester.enterText(find.byType(TextField), 'missing');
      await tester.pumpAndSettle();
      expect(
        find.text('No shipping requests match your search.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('pagination and search reset the current page', (tester) async {
    await mount(
      tester,
      CargoRequestHistoryPage(
        labels: List.generate(11, (i) => label(i + 1)),
        movements: const [],
      ),
    );
    await tester.scrollUntilVisible(
      find.byTooltip('Next page'),
      600,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byTooltip('Next page'));
    await tester.pumpAndSettle();
    expect(find.text('Page 2 of 2'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byType(TextField),
      -600,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(find.byType(TextField), 'SHP-11');
    await tester.pumpAndSettle();
    expect(find.text('Page 1 of 1'), findsOneWidget);
    expect(find.text('SHP-11 · Owner 11'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('date filter includes the entire final day and can be cleared', (
    tester,
  ) async {
    await mount(
      tester,
      CargoRequestHistoryPage(
        labels: [label(1), label(2), label(3)],
        movements: const [],
      ),
    );
    await tester.tap(find.text('Registration dates'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Switch to input'));
    await tester.pumpAndSettle();
    final inputs = find.descendant(
      of: find.byType(DateRangePickerDialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(inputs.at(0), '11/02/2026');
    await tester.enterText(inputs.at(1), '11/02/2026');
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('SHP-2 · Owner 2'), findsOneWidget);
    expect(find.text('SHP-1 · Owner 1'), findsNothing);
    expect(find.text('SHP-3 · Owner 3'), findsNothing);
    await tester.tap(find.text('Clear dates'));
    await tester.pumpAndSettle();
    expect(find.text('3 request(s)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'request and movement details load through callbacks in read-only mode',
    (tester) async {
      int? loadedLabel;
      CargoMovement? loadedMovement;
      await mount(
        tester,
        CargoRequestHistoryPage(
          labels: [label(2)],
          movements: [movement],
          loadLabel: (id) async {
            loadedLabel = id;
            return label(id);
          },
          loadMovement: (value) async {
            loadedMovement = value;
            return value;
          },
        ),
      );
      await tester.tap(find.text('View request'));
      await tester.pumpAndSettle();
      expect(loadedLabel, 2);
      expect(find.byType(ShippingLabelDetailsDialog), findsOneWidget);
      expect(find.text('Remove item'), findsNothing);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unloading · Eastern Crest'));
      await tester.pumpAndSettle();
      expect(loadedMovement, same(movement));
      expect(find.byType(CargoMovementDetailsDialog), findsOneWidget);
      expect(find.text('Edit movement'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('failed load offers retry instead of an empty-history claim', (
    tester,
  ) async {
    var retries = 0;
    await mount(
      tester,
      CargoRequestHistoryPage(
        labels: const [],
        movements: const [],
        errorMessage: 'Could not load requests',
        onRefresh: () async {
          retries++;
        },
      ),
    );
    expect(find.text('Could not load requests'), findsOneWidget);
    expect(find.text('No shipping requests match your search.'), findsNothing);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(retries, 1);
  });
}
