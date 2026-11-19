import 'dart:async';

import 'package:crane/api/harbour_api.dart';
import 'package:crane/operations/desktop/cargo_page.dart';
import 'package:crane/operations/mock_data.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const size = ContainerStandardizedSize(
  id: 1,
  widthFt: 8,
  lengthFt: 20,
  heightFt: 8,
);

void main() {
  for (final editing in [false, true]) {
    testWidgets(
      'cargo ${editing ? "edit" : "create"} waits and retains values for retry',
      (tester) async {
        final pending = Completer<void>();
        final submitted = <Cargo>[];
        Future<void> save(Cargo cargo) {
          submitted.add(cargo);
          return submitted.length == 1 ? pending.future : Future.value();
        }

        await showPage(
          tester,
          CargoPage(
            cargos: [MockData.cargos.first],
            containers: const [],
            labels: const [],
            movements: const [],
            onCreateCargo: save,
            onUpdateCargo: save,
            availableViews: const [CargoView.catalogue],
            initialView: CargoView.catalogue,
          ),
        );
        final opener = editing
            ? find.byTooltip('Edit cargo record')
            : find.text('Register cargo');
        await tester.ensureVisible(opener);
        await tester.tap(opener);
        await tester.pumpAndSettle();
        for (final entry in {
          'Cargo name': 'Retry cargo',
          'Description': 'Keep my description',
          'Quantity': '12',
          'Height (m)': '2',
          'Width (m)': '3',
          'Length (m)': '4',
        }.entries) {
          await tester.enterText(field(entry.key), entry.value);
        }
        final saveLabel = editing ? 'Save changes' : 'Register cargo';
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(FilledButton, saveLabel),
          ),
        );
        await tester.pumpAndSettle();
        expect(submitted, hasLength(1));
        expect(find.byType(AlertDialog), findsOneWidget);
        expect(
          tester
              .widget<FilledButton>(
                find.widgetWithText(FilledButton, 'Saving…'),
              )
              .onPressed,
          isNull,
        );
        expect(
          tester
              .widget<TextButton>(find.widgetWithText(TextButton, 'Cancel'))
              .onPressed,
          isNull,
        );
        await tester.tap(find.widgetWithText(FilledButton, 'Saving…'));
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(submitted, hasLength(1));
        expect(find.byType(AlertDialog), findsOneWidget);
        pending.completeError(const HarbourApiException('Save unavailable'));
        await tester.pumpAndSettle();
        expect(find.text('Save unavailable'), findsOneWidget);
        expect(
          tester.widget<TextField>(field('Cargo name')).controller!.text,
          'Retry cargo',
        );
        expect(
          tester.widget<TextField>(field('Quantity')).controller!.text,
          '12',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(FilledButton, saveLabel),
          ),
        );
        await tester.pumpAndSettle();
        expect(submitted, hasLength(2));
        expect(submitted.last.name, submitted.first.name);
        expect(submitted.last.description, 'Keep my description');
        expect(submitted.last.quantity, 12);
        expect(submitted.last.unitLengthM, 4);
        expect(submitted.last.id, submitted.first.id);
        expect(find.byType(AlertDialog), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'container ${editing ? "edit" : "create"} retains CIN, size and cargo links on failure',
      (tester) async {
        final pending = Completer<void>();
        final submitted = <CargoContainer>[];
        await showPage(
          tester,
          CargoPage(
            cargos: [MockData.cargos.first],
            containers: editing
                ? [
                    const CargoContainer(
                      id: 5,
                      cin: 'ABCU1234567',
                      size: size,
                      cargoIds: [],
                    ),
                  ]
                : [],
            labels: const [],
            movements: const [],
            containerSizes: const [size],
            onSaveContainer: (container) {
              submitted.add(container);
              return submitted.length == 1 ? pending.future : Future.value();
            },
            availableViews: const [CargoView.containers],
            initialView: CargoView.containers,
          ),
        );
        final opener = editing
            ? find.widgetWithText(TextButton, 'Manage links')
            : find.text('Register container');
        await tester.ensureVisible(opener);
        await tester.tap(opener);
        await tester.pumpAndSettle();
        await tester.enterText(
          field('Container identification number (CIN)'),
          'ABCU7654321',
        );
        await tester.tap(find.byType(FilterChip).first);
        final saveLabel = editing ? 'Save links' : 'Register container';
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(FilledButton, saveLabel),
          ),
        );
        await tester.pumpAndSettle();
        expect(submitted, hasLength(1));
        expect(
          tester
              .widget<FilledButton>(
                find.widgetWithText(FilledButton, 'Saving…'),
              )
              .onPressed,
          isNull,
        );
        expect(
          tester.widget<FilterChip>(find.byType(FilterChip).first).onSelected,
          isNull,
        );
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsOneWidget);
        pending.completeError(const HarbourApiException('Save unavailable'));
        await tester.pumpAndSettle();
        expect(find.text('Save unavailable'), findsOneWidget);
        expect(
          tester
              .widget<TextField>(field('Container identification number (CIN)'))
              .controller!
              .text,
          'ABCU7654321',
        );
        expect(
          tester.widget<FilterChip>(find.byType(FilterChip).first).selected,
          true,
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(FilledButton, saveLabel),
          ),
        );
        await tester.pumpAndSettle();
        expect(submitted, hasLength(2));
        expect(submitted.last.cin, 'ABCU7654321');
        expect(submitted.last.cargoIds, [MockData.cargos.first.id]);
        expect(submitted.last.size.id, 1);
        expect(submitted.last.id, submitted.first.id);
        expect(find.byType(AlertDialog), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  }
}

Finder field(String label) => find.byWidgetPredicate(
  (widget) => widget is TextField && widget.decoration?.labelText == label,
);

Future<void> showPage(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(1600, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: page)));
  await tester.pumpAndSettle();
}
