import 'dart:async';
import 'package:crane/api/harbour_api.dart';
import 'package:crane/control/desktop/control_organization_page.dart';
import 'package:crane/control/desktop/company_dialogs.dart';
import 'package:crane/gen/harbour/types/v1/company.pb.dart' as pb;
import 'package:crane/gen/harbour/types/v1/address.pb.dart' as pb;
import 'package:fixnum/fixnum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

pb.Company company() => pb.Company(
  id: Int64(21),
  name: 'Server Company',
  registrationCode: 'MY123',
  email: 'office@example.com',
  phoneNumber: '+60123456789',
);

Future<void> mount(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(1600, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: page)));
  await tester.pumpAndSettle();
}

Future<void> dialog(WidgetTester tester, Widget content) => mount(
  tester,
  Builder(
    builder: (context) => TextButton(
      onPressed: () => showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => content,
      ),
      child: const Text('Open'),
    ),
  ),
);

void main() {
  testWidgets(
    'company edit retains input after failure and prevents duplicate submit',
    (tester) async {
      var attempts = 0;
      final pending = Completer<void>();
      final original = company();
      await dialog(
        tester,
        CompanyEditDialog(
          company: original,
          onSave: (value) async {
            attempts++;
            expect(value.name, 'Edited company');
            expect(value.id.toInt(), 21);
            if (attempts == 1) throw const HarbourApiException('Save failed');
            await pending.future;
          },
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Company name'),
        'Edited company',
      );
      await tester.tap(find.text('Save company'));
      await tester.pumpAndSettle();
      expect(find.text('Save failed'), findsOneWidget);
      expect(find.text('Edited company'), findsOneWidget);
      expect(original.name, 'Server Company');
      await tester.tap(find.text('Save company'));
      await tester.pump();
      await tester.tap(find.text('Saving…'));
      expect(attempts, 2);
      expect(
        tester
            .widget<TextButton>(find.widgetWithText(TextButton, 'Cancel'))
            .onPressed,
        isNull,
      );
      pending.complete();
      await tester.pumpAndSettle();
      expect(find.byType(CompanyEditDialog), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'company list loads server records and delete requires confirmation with retry',
    (tester) async {
      final gateway = FakeCompanies();
      var changes = 0;
      await mount(
        tester,
        ControlOrganizationPage(
          gateway: gateway,
          onChanged: () async {
            changes++;
          },
        ),
      );
      expect(find.text('Server Company'), findsOneWidget);
      expect(find.text('Save mock'), findsNothing);
      await tester.tap(find.byTooltip('Delete company'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(gateway.deletes, 0);
      await tester.tap(find.byTooltip('Delete company'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Delete company'));
      await tester.pumpAndSettle();
      expect(find.text('Delete failed'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Delete company'));
      await tester.pumpAndSettle();
      expect(gateway.deletes, 2);
      expect(changes, 1);
      expect(find.text('No companies found.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('address retry reuses the created ID when linking fails', (
    tester,
  ) async {
    final gateway = FakeCompanies();
    await dialog(
      tester,
      CompanyAddressesDialog(company: company(), gateway: gateway),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add address'));
    await tester.pumpAndSettle();
    for (final entry in {
      'Unit number': '12',
      'Address line 1': 'Port Road',
      'City': 'Klang',
      'State': 'Selangor',
      'Postcode': '41000',
      'Country code': 'MY',
    }.entries) {
      await tester.enterText(
        find.widgetWithText(TextFormField, entry.key),
        entry.value,
      );
    }
    await tester.tap(find.text('Save address'));
    await tester.pumpAndSettle();
    expect(find.text('Link failed'), findsOneWidget);
    expect(gateway.creates, 1);
    await tester.tap(find.text('Save address'));
    await tester.pumpAndSettle();
    expect(gateway.creates, 1);
    expect(gateway.links, 2);
    expect(gateway.record.addresses.single.id.toInt(), 45);
    expect(
      find.text('12, Port Road, Klang, Selangor, 41000, MY'),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('Remove address'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Remove address'));
    await tester.pumpAndSettle();
    expect(gateway.record.addresses, isEmpty);
    expect(find.text('No addresses registered.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class FakeCompanies implements CompanyGateway {
  pb.Company record = company();
  int deletes = 0, creates = 0, links = 0;
  bool deleted = false;
  @override
  Future<List<pb.Company>> listCompanies() async =>
      deleted ? [] : [record.deepCopy()];
  @override
  Future<pb.Company> getCompany(int id) async => record.deepCopy();
  @override
  Future<void> deleteCompany(int id) async {
    expect(id, 21);
    if (++deletes == 1) throw const HarbourApiException('Delete failed');
    deleted = true;
  }

  @override
  Future<int> createAddress(pb.AddressCreate value) async {
    creates++;
    return 45;
  }

  @override
  Future<void> updateAddress(pb.Address value) async {
    expect(value.id.toInt(), 45);
  }

  @override
  Future<void> setCompanyAddresses(pb.Company value) async {
    if (++links == 1) throw const HarbourApiException('Link failed');
    record = value.deepCopy();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
