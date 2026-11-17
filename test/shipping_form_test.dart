import 'dart:async';
import 'dart:convert';

import 'package:crane/operations/desktop/cargo_page.dart';
import 'package:crane/operations/desktop/shipping_label_details_dialog.dart';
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
    final itemId = find.widgetWithText(
      TextFormField,
      'Shipping item ID (optional)',
    );
    await tester.ensureVisible(itemId);
    await tester.enterText(itemId, '9100');
    await tester.tap(find.widgetWithText(FilledButton, 'Create label'));
    await tester.pumpAndSettle();

    expect(created, isNotNull);
    expect(created!.companyId, 101);
    expect(created!.shippingCompanyId, 102);
    expect(created!.routes.map((route) => route.addressId), [201, 202]);
    expect(created!.items.single.cargoId, MockData.cargos.first.id);
    expect(created!.items.single.id, 9100);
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
