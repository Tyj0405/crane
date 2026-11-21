import 'package:crane/operations/desktop/edit_shipping_item_dialog.dart';
import 'dart:async';
import 'dart:convert';

import 'package:crane/operations/desktop/cargo_page.dart';
import 'package:crane/operations/desktop/shipping_label_details_dialog.dart';
import 'package:crane/operations/mobile/mobile_cargo_page.dart';
import 'package:crane/operations/mock_data.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _options = ShippingFormOptions(
  companies: {101: 'Database Cargo Company', 102: 'Database Shipping Company'},
  addresses: {
    201: 'Database Origin Address',
    202: 'Database Destination Address',
  },
);

void main() {
  testWidgets('shipping item keeps photos after failed save and allows retry', (
    tester,
  ) async {
    var attempts = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => EditShippingItemDialog(
                  item: const ShippingListItem(
                    id: 91,
                    cargoId: 5,
                    cargoName: 'Cargo',
                  ),
                  cargoOptions: const {5: 'Cargo'},
                  pickPhotos: () async => [_photo('new.png')],
                  onSave: (id, remarks, photos) async {
                    expect(id, 5);
                    expect(remarks, 'New remarks');
                    expect(photos.single.filename, 'new.png');
                    if (++attempts == 1) throw Exception('Save failed');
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
    await tester.enterText(find.byType(TextFormField), 'New remarks');
    await tester.tap(find.text('Add photos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save item'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Save failed'), findsOneWidget);
    expect(find.text('new.png'), findsOneWidget);
    await tester.tap(find.text('Save item'));
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(find.byType(EditShippingItemDialog), findsNothing);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
    'shipping item removal requires confirmation and reloads details',
    (tester) async {
      var removed = false;
      var loads = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShippingLabelDetailsDialog(
              label: _label(),
              loadDetails: (_) async {
                loads++;
                final original = _label();
                return ShippingLabel(
                  id: original.id,
                  companyId: original.companyId,
                  companyName: original.companyName,
                  shippingCompanyId: original.shippingCompanyId,
                  shippingCompanyName: original.shippingCompanyName,
                  createdAt: original.createdAt,
                  routes: original.routes,
                  items: removed ? [] : original.items,
                );
              },
              onRemoveItem: (id) async {
                expect(id, 91);
                removed = true;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove item'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(removed, false);
      await tester.tap(find.text('Remove item'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Remove item'));
      await tester.pumpAndSettle();
      expect(removed, true);
      expect(loads, 2);
      expect(find.text('Remove item'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('shipping photos can be selected and removed before submitting', (
    tester,
  ) async {
    ShippingLabel? created;
    await _showShippingPage(
      tester,
      loadOptions: () async => _options,
      pickPhotos: () async => [_photo('keep.png'), _photo('remove.png')],
      onCreate: (label) async => created = label,
    );
    await tester.tap(find.text('Create shipping label'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilterChip).first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Add photos'));
    await tester.tap(find.text('Add photos'));
    await tester.pumpAndSettle();
    expect(find.text('keep.png'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove remove.png'));
    await tester.pumpAndSettle();
    expect(find.text('remove.png'), findsNothing);
    await tester.tap(find.widgetWithText(FilledButton, 'Create label'));
    await tester.pumpAndSettle();
    expect(created!.items.single.pendingImages.single.filename, 'keep.png');
    expect(tester.takeException(), isNull);
  });

  testWidgets('failed shipping submission keeps the form and photos', (
    tester,
  ) async {
    await _showShippingPage(
      tester,
      loadOptions: () async => _options,
      pickPhotos: () async => [_photo('keep.png')],
      onCreate: (_) async => throw Exception('Shipping create failed'),
    );
    await tester.tap(find.text('Create shipping label'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilterChip).first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Add photos'));
    await tester.tap(find.text('Add photos'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Create label'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Shipping create failed'), findsOneWidget);
    expect(find.text('keep.png'), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'shipping details load real attachments and view files only on click',
    (tester) async {
      var detailRequests = 0;
      final viewedFiles = <int>[];
      final summary = _label();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShippingLabelDetailsDialog(
              label: summary,
              loadDetails: (id) async {
                detailRequests++;
                expect(id, 20);
                return _label(
                  images: [
                    const RecordImage(
                      file: SchemaFile(
                        id: 77,
                        filename: 'saved.png',
                        url: 'server-file',
                        sizeKb: 1,
                        mimetype: 'image/png',
                        uploaderId: 1,
                      ),
                    ),
                  ],
                );
              },
              viewFile: (id) async {
                viewedFiles.add(id);
                return _photo('saved.png').bytes;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(detailRequests, 1);
      expect(viewedFiles, isEmpty);
      final attachment = find.byKey(const ValueKey('shipping-photo-91-77'));
      await tester.tap(attachment);
      await tester.pumpAndSettle();
      expect(viewedFiles, [77]);
      expect(find.text('File reference #77'), findsOneWidget);
      await tester.tap(attachment);
      await tester.pumpAndSettle();
      expect(find.text('File reference #77'), findsNothing);
      await tester.tap(attachment);
      await tester.pumpAndSettle();
      expect(viewedFiles, [77]);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'shipping management saves edits and confirms removal and deletion',
    (tester) async {
      final removed = <(int, int)>[];
      final deleted = <int>[];
      ShippingLabelEdit? edit;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => ShippingLabelDetailsDialog(
                    label: _label(),
                    loadDetails: (_) async => _label(
                      images: [
                        if (removed.isEmpty)
                          const RecordImage(
                            file: SchemaFile(
                              id: 77,
                              filename: 'saved.png',
                              url: 'server-file',
                              sizeKb: 1,
                              mimetype: 'image/png',
                              uploaderId: 1,
                            ),
                          ),
                      ],
                    ),
                    loadOptions: () async => _options,
                    onEdit: (id, value) async {
                      expect(id, 20);
                      edit = value;
                    },
                    onRemovePhoto: (item, file) async =>
                        removed.add((item, file)),
                    onDelete: (id) async => deleted.add(id),
                  ),
                ),
                child: const Text('View label'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('View label'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Edit label'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'Updated remarks');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(edit, (
        companyId: 101,
        shippingCompanyId: 102,
        remarks: 'Updated remarks',
      ));

      await tester.tap(find.byTooltip('Remove saved.png'));
      await tester.pumpAndSettle();
      expect(removed, isEmpty);
      await tester.tap(find.widgetWithText(FilledButton, 'Remove'));
      await tester.pumpAndSettle();
      expect(removed, [(91, 77)]);
      expect(find.byTooltip('Remove saved.png'), findsNothing);

      await tester.tap(find.widgetWithText(TextButton, 'Archive label'));
      await tester.pumpAndSettle();
      expect(deleted, isEmpty);
      expect(
        find.textContaining('movement history remain stored'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Archive label'));
      await tester.pumpAndSettle();
      expect(deleted, [20]);
      expect(find.byType(AlertDialog), findsNothing);
    },
  );

  testWidgets(
    'mobile movement uses database vessels and keeps an unsuccessful form',
    (tester) async {
      final saved = <CargoMovement>[];
      const cargo = Cargo(
        id: 5,
        name: 'Computers',
        description: '',
        quantity: 1,
        unitOfMeasureId: 1,
        unitAbbreviation: 'unit',
        unitHeightM: 1,
        unitWidthM: 1,
        unitLengthM: 1,
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MobileCargoPage(
              cargos: const [cargo],
              labels: [_label()],
              movements: const [],
              onListMovementVessels: () async => {209: 'Database vessel'},
              onCreateMovement: (movement) async {
                saved.add(movement);
                if (saved.length == 1) throw Exception('Try again');
              },
            ),
          ),
        ),
      );
      await tester.tap(find.text('Record cargo operation'));
      await tester.pumpAndSettle();
      final confirm = find.widgetWithText(
        FilledButton,
        'Confirm cargo operation',
      );
      expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
      await tester.tap(find.text('Associated vessel'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Database vessel (VES-209)').last);
      await tester.pumpAndSettle();
      await tester.ensureVisible(confirm);
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(find.textContaining('Try again'), findsOneWidget);
      expect(saved.single.vesselId, 209);
      expect(saved.single.items.single.pendingImages, isEmpty);
      await tester.ensureVisible(confirm);
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(saved.last.vesselId, 209);
      expect(find.byType(BottomSheet), findsNothing);
    },
  );

  testWidgets('first shipping label loads options and submits database IDs', (
    tester,
  ) async {
    final options = Completer<ShippingFormOptions>();
    ShippingLabel? created;
    await _showShippingPage(
      tester,
      loadOptions: () => options.future,
      onCreate: (label) async => created = label,
    );

    await tester.tap(find.text('Create shipping label'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Create label'),
          )
          .onPressed,
      isNull,
    );

    options.complete(_options);
    await tester.pumpAndSettle();
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Database Origin Address'), findsOneWidget);
    expect(find.text('Database Destination Address'), findsOneWidget);

    final cargo = find.byType(FilterChip).first;
    await tester.ensureVisible(cargo);
    await tester.tap(cargo);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Create label'));
    await tester.pumpAndSettle();

    expect(created, isNotNull);
    expect(created!.companyId, 101);
    expect(created!.shippingCompanyId, 102);
    expect(created!.routes.map((route) => route.addressId), [201, 202]);
    expect(created!.items.single.cargoId, MockData.cargos.first.id);
    expect(created!.items.single.id, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shipping lookup errors can be retried', (tester) async {
    var attempts = 0;
    await _showShippingPage(
      tester,
      loadOptions: () async {
        attempts++;
        if (attempts == 1) throw Exception('Lookup unavailable');
        return _options;
      },
      onCreate: (_) async {},
    );

    await tester.tap(find.text('Create shipping label'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Lookup unavailable'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Create label'),
          )
          .onPressed,
      isNull,
    );

    await tester.tap(find.widgetWithText(TextButton, 'Retry'));
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(find.textContaining('Lookup unavailable'), findsNothing);
    expect(find.text('Database Origin Address'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<void> _showShippingPage(
  WidgetTester tester, {
  required Future<ShippingFormOptions> Function() loadOptions,
  required Future<void> Function(ShippingLabel) onCreate,
  Future<List<ShippingImageUpload>> Function()? pickPhotos,
}) async {
  tester.view.physicalSize = const Size(1440, 1100);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: CargoPage(
          cargos: [MockData.cargos.first],
          containers: const [],
          labels: const [],
          movements: const [],
          onCreateShippingLabel: onCreate,
          onGetShippingFormOptions: loadOptions,
          onPickShippingPhotos: pickPhotos,
          availableViews: const [CargoView.shippingLabels],
          initialView: CargoView.shippingLabels,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

ShippingImageUpload _photo(String name) => ShippingImageUpload(
  filename: name,
  mimetype: 'image/png',
  bytes: base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
  ),
);

ShippingLabel _label({List<RecordImage> images = const []}) => ShippingLabel(
  id: 20,
  companyId: 101,
  companyName: 'Cargo Company',
  shippingCompanyId: 102,
  shippingCompanyName: 'Shipping Company',
  createdAt: DateTime(2026, 11, 17),
  routes: const [],
  items: [
    ShippingListItem(
      id: 91,
      cargoId: 5,
      cargoName: 'Computers',
      images: images,
    ),
  ],
);
