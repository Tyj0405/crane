import 'dart:async';
import 'package:crane/administration/users_page.dart';
import 'package:crane/api/administration_api.dart';
import 'package:crane/api/account_security_api.dart';
import 'package:crane/api/harbour_api.dart';
import 'package:crane/account/security_methods_dialog.dart';
import 'package:crane/auth/tenant_registration_dialog.dart';
import 'package:crane/control/desktop/port_management_page.dart';
import 'package:crane/control/control_models.dart';
import 'package:crane/gen/harbour/user/v1/service.pb.dart' as u;
import 'package:crane/gen/harbour/user/v1/get_user.pb.dart' as u;
import 'package:crane/gen/harbour/types/v1/user.pb.dart' as t;
import 'package:crane/gen/harbour/types/v1/roles.pb.dart' as t;
import 'package:crane/gen/harbour/types/v1/pagination.pb.dart' as t;
import 'package:crane/gen/harbour/types/v1/policy.pbenum.dart';
import 'package:crane/gen/harbour/account/v1/service.pb.dart' as a;
import 'package:crane/gen/harbour/tenant/v1/service.pb.dart' as tenant;
import 'package:fixnum/fixnum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> mount(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1100, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

Finder field(String label) => find.byWidgetPredicate(
  (widget) => widget is TextField && widget.decoration?.labelText == label,
);

void main() {
  testWidgets('user table includes later server pages and resets on search', (
    tester,
  ) async {
    final api = PagedAdmin();
    await mount(tester, UsersPage(gateway: api));
    expect(api.calls, [('', null, 1), ('', null, 2)]);
    expect(find.text('25 user(s)'), findsOneWidget);
    expect(find.byKey(const ValueKey('user-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('user-21')), findsNothing);
    for (var page = 0; page < 4; page++) {
      await tester.ensureVisible(find.byTooltip('Next page'));
      await tester.tap(find.byTooltip('Next page'));
      await tester.pumpAndSettle();
    }
    expect(find.byKey(const ValueKey('user-21')), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(
            find.byWidgetPredicate(
              (w) => w is IconButton && w.tooltip == 'Next page',
            ),
          )
          .onPressed,
      isNull,
    );
    await tester.enterText(field('Search by name or email'), 'Alice');
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(api.calls.last, ('Alice', null, 1));
    expect(find.byKey(const ValueKey('user-42')), findsOneWidget);
    expect(find.text('of 1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'details and role failures retry without async setState; editing refreshes details',
    (tester) async {
      final api = FakeAdmin()..failDetails = true;
      await mount(tester, UsersPage(gateway: api));
      await tester.tap(find.byKey(const ValueKey('user-42')));
      await tester.pumpAndSettle();
      expect(find.text('Failed to load details.'), findsOneWidget);
      api.failDetails = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Edit user'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Display name (optional)'), 'Alice Updated');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Alice Updated'), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Assign roles'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Port staff'));
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(api.assignedRoles, [7]);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      api.failRoles = true;
      await tester.tap(find.text('Roles'));
      await tester.pumpAndSettle();
      expect(find.text('Failed to load roles.'), findsOneWidget);
      api.failRoles = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Port staff'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'search and role details use server filters; policies use protobuf',
    (tester) async {
      final api = FakeAdmin();
      await mount(tester, UsersPage(gateway: api));
      await tester.enterText(field('Search by name or email'), 'Alice');
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      expect(api.calls.last, ('Alice', null, 1));
      await tester.tap(find.text('Roles'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Port staff'));
      await tester.pumpAndSettle();
      expect(api.calls.last, ('', 7, 1));
      expect(find.text('Related users'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Policies'));
      await tester.pumpAndSettle();
      expect(
        find.text(ResourcePolicy.values.firstWhere((p) => p.value != 0).name),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'password failure keeps inputs and retries; impersonation sends selected user',
    (tester) async {
      final api = FakeAdmin();
      int? acting;
      await mount(
        tester,
        UsersPage(
          gateway: api,
          currentUserId: 1,
          onImpersonate: (id) async => acting = id,
        ),
      );
      await tester.tap(find.byKey(const ValueKey('user-42')));
      await tester.pumpAndSettle();
      expect(find.textContaining('alice@example.test'), findsWidgets);
      await tester.tap(find.text('Change password'));
      await tester.pumpAndSettle();
      await tester.enterText(field('New password'), 'a-long-test-password');
      await tester.enterText(field('Confirm password'), 'a-long-test-password');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Permission denied for this action.'), findsOneWidget);
      expect(
        tester.widget<TextField>(field('New password')).controller!.text,
        'a-long-test-password',
      );
      api.rejectPassword = false;
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(api.passwordUpdates, [
        (42, 'a-long-test-password'),
        (42, 'a-long-test-password'),
      ]);
      expect(find.text('New password'), findsNothing);
      await tester.tap(find.text('Impersonate'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start impersonation'));
      await tester.pumpAndSettle();
      expect(acting, 42);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'tenant registration preserves failed submission and blocks duplicate submit',
    (tester) async {
      final requests = <tenant.RegisterTenantRequest>[];
      final pending = Completer<void>();
      await mount(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<bool>(
              context: context,
              builder: (_) => TenantRegistrationDialog(
                server: 'http://localhost:8080',
                register: (request) async {
                  requests.add(request);
                  if (requests.length == 1) {
                    throw const HarbourApiException(
                      'Identifier already exists.',
                    );
                  }
                  await pending.future;
                },
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      for (final entry in {
        'Tenant identifier': 'demo',
        'Tenant name': 'Demo port',
        'Administrator username': 'admin',
        'Administrator email': 'admin@example.test',
        'Password': 'a-long-test-password',
        'Confirm password': 'a-long-test-password',
      }.entries) {
        await tester.enterText(field(entry.key), entry.value);
      }
      await tester.tap(find.text('Register tenant'));
      await tester.pumpAndSettle();
      expect(find.text('Identifier already exists.'), findsOneWidget);
      expect(
        tester.widget<TextField>(field('Tenant identifier')).controller!.text,
        'demo',
      );
      await tester.tap(find.text('Register tenant'));
      await tester.pump();
      expect(find.text('Please wait…'), findsOneWidget);
      await tester.tap(find.text('Please wait…'));
      expect(requests.length, 2);
      expect(requests.last.tenant.identifier, 'demo');
      expect(requests.last.rootUser.username, 'admin');
      pending.complete();
      await tester.pumpAndSettle();
      expect(find.text('Register a tenant'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'security methods require reauthentication and enable/disable each available method',
    (tester) async {
      final api = FakeSecurity();
      await mount(tester, SecurityMethodsDialog(gateway: api));
      expect(api.events, isEmpty);
      await tester.enterText(field('Current password'), 'password');
      await tester.tap(find.text('Verify identity'));
      await tester.pumpAndSettle();
      expect(api.events.take(2), ['reauthenticate', 'view']);
      Finder method(String name) =>
          find.ancestor(of: find.text(name), matching: find.byType(ListTile));
      await tester.tap(
        find.descendant(of: method('Email'), matching: find.text('Enable')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send code'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Email verification code'), '123456');
      await tester.tap(find.widgetWithText(FilledButton, 'Enable'));
      await tester.pumpAndSettle();
      expect(
        api.events,
        containsAllInOrder(['send email', 'enable email:123456', 'view']),
      );
      await tester.tap(
        find.descendant(of: method('Email'), matching: find.text('Disable')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Disable'));
      await tester.pumpAndSettle();
      expect(api.methods.hasEmail(), false);
      await tester.tap(
        find.descendant(
          of: method('Authenticator app'),
          matching: find.text('Enable'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(field('6-digit verification code'), '654321');
      await tester.tap(find.widgetWithText(FilledButton, 'Enable'));
      await tester.pumpAndSettle();
      expect(api.secret, matches(RegExp(r'^[A-Z2-7]{32}$')));
      expect(api.events, contains('enable totp:654321'));
      await tester.tap(
        find.descendant(
          of: method('Authenticator app'),
          matching: find.text('Disable'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Disable'));
      await tester.pumpAndSettle();
      expect(api.methods.hasTotp(), false);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'port details contain only associated infrastructure; storage stays separate',
    (tester) async {
      InfrastructureRecord record(
        int id,
        String type,
        String name,
        String parent,
      ) => InfrastructureRecord(
        id: id,
        type: type,
        name: name,
        identification: 'ID-$id',
        locationLabel: parent,
        currentUsage: 0,
        usageLimit: 10,
      );
      var records = [
        record(1, 'Port', 'Port one', 'Klang'),
        record(2, 'Terminal', 'Terminal one', 'Port one'),
        record(3, 'Wharf', 'Wharf one', 'Terminal one'),
        record(4, 'Port', 'Other port', 'Penang'),
        record(5, 'Terminal', 'Other terminal', 'Other port'),
        record(6, 'Container Yard', 'Yard one', 'Wharf one'),
      ];
      await mount(
        tester,
        StatefulBuilder(
          builder: (context, update) => PortManagementPage(
            records: records,
            onChanged: (value) => update(() => records = value),
          ),
        ),
      );
      final port = find.byKey(const ValueKey('facility-Port-1'));
      final terminal = find.byKey(const ValueKey('facility-Terminal-2'));
      final wharf = find.byKey(const ValueKey('facility-Wharf-3'));
      expect(find.descendant(of: port, matching: terminal), findsOneWidget);
      expect(find.descendant(of: terminal, matching: wharf), findsOneWidget);
      expect(
        find.descendant(of: port, matching: find.text('Other terminal')),
        findsNothing,
      );
      expect(find.text('Terminal one'), findsWidgets);
      expect(find.text('Yard one'), findsNothing);
      await tester.ensureVisible(
        find.descendant(
          of: terminal,
          matching: find.widgetWithText(OutlinedButton, 'Edit Terminal'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: terminal,
          matching: find.widgetWithText(OutlinedButton, 'Edit Terminal'),
        ),
      );
      await tester.pumpAndSettle();
      final terminalName = find
          .descendant(of: terminal, matching: field('Name'))
          .first;
      await tester.enterText(terminalName, 'Cancelled name');
      await tester.tap(
        find.descendant(
          of: terminal,
          matching: find.widgetWithText(TextButton, 'Cancel'),
        ),
      );
      await tester.pumpAndSettle();
      expect(records[1].name, 'Terminal one');
      expect(
        tester.widget<TextField>(terminalName).controller!.text,
        'Terminal one',
      );
      await tester.tap(
        find.descendant(
          of: terminal,
          matching: find.widgetWithText(OutlinedButton, 'Edit Terminal'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(terminalName, 'Other terminal');
      await tester.tap(
        find.descendant(of: terminal, matching: find.text('Save changes')),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('This name is already used by another facility.'),
        findsOneWidget,
      );
      expect(records[1].name, 'Terminal one');
      await tester.enterText(terminalName, 'Renamed terminal');
      await tester.tap(
        find.descendant(of: terminal, matching: find.text('Save changes')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Renamed terminal'), findsWidgets);
      expect(find.text('Wharf one'), findsWidgets);
      expect(records[2].locationLabel, 'Renamed terminal');
      Future<void> tapVisible(Finder finder) async {
        await tester.ensureVisible(finder);
        await tester.pumpAndSettle();
        await tester.tap(finder);
        await tester.pumpAndSettle();
      }

      await tapVisible(
        find.descendant(of: terminal, matching: find.text('Delete Terminal')),
      );
      expect(find.text('Remove child facilities first'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(records.any((r) => r.id == 2), isTrue);
      await tapVisible(
        find.descendant(of: wharf, matching: find.text('Delete Wharf')),
      );
      expect(find.text('Remove child facilities first'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      await tapVisible(
        find.descendant(of: terminal, matching: find.text('Add Wharf')),
      );
      final dialog = find.byType(AlertDialog);
      await tester.enterText(
        find.descendant(of: dialog, matching: field('Name')),
        'New wharf',
      );
      await tester.enterText(
        find.descendant(of: dialog, matching: field('Identification')),
        'WH-NEW',
      );
      await tester.tap(find.text('Add to preview'));
      await tester.pumpAndSettle();
      final created = records.singleWhere((r) => r.name == 'New wharf');
      expect(created.type, 'Wharf');
      expect(created.locationLabel, 'Renamed terminal');
      final newWharf = find.byKey(ValueKey('facility-Wharf-${created.id}'));
      expect(find.descendant(of: terminal, matching: newWharf), findsOneWidget);
      await tapVisible(
        find.descendant(of: newWharf, matching: find.text('Delete Wharf')),
      );
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(records.any((r) => r.id == created.id), isTrue);
      await tapVisible(
        find.descendant(of: newWharf, matching: find.text('Delete Wharf')),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();
      expect(records.any((r) => r.id == created.id), isFalse);
      expect(records.any((r) => r.name == 'Yard one'), isTrue);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PortManagementPage(
              records: records,
              storage: true,
              onChanged: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Yard one'), findsOneWidget);
      expect(find.text('Port one'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}

class FakeAdmin implements AdministrationGateway {
  final calls = <(String, int?, int)>[];
  final passwordUpdates = <(int, String)>[];
  bool rejectPassword = true, failDetails = false, failRoles = false;
  List<int> assignedRoles = [];
  final alice = t.User(
    id: Int64(42),
    username: 'alice',
    displayName: 'Alice',
    email: 'alice@example.test',
  );
  @override
  Future<u.ListUsersResponse> listUsers({
    String query = '',
    int? roleId,
    int page = 1,
  }) async {
    calls.add((query, roleId, page));
    return u.ListUsersResponse(
      results: [u.UserSummary(user: alice)],
      pagination: t.PaginationResponse(currentPage: page, totalPage: 1),
    );
  }

  @override
  Future<u.UserDetails> getUser(int id) async {
    if (failDetails) throw const HarbourApiException('Failed to load details.');
    return u.UserDetails(user: alice);
  }

  @override
  Future<List<t.Role>> listRoles() async {
    if (failRoles) throw const HarbourApiException('Failed to load roles.');
    return [t.Role(id: Int64(7), name: 'Port staff')];
  }

  @override
  Future<void> updateUser(t.User info) async {
    alice.displayName = info.displayName;
  }

  @override
  Future<void> updateUserRoles(int id, List<int> roleIds) async {
    assignedRoles = roleIds;
  }

  @override
  Future<void> updateUserPassword(int id, String password) async {
    passwordUpdates.add((id, password));
    if (rejectPassword) {
      throw const HarbourApiException('Permission denied for this action.');
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeSecurity implements AccountSecurityGateway {
  final events = <String>[];
  final methods = a.ViewAccountTwoFactorResponse();
  String? secret;
  @override
  Future<void> reauthenticate(String password) async {
    events.add('reauthenticate');
  }

  @override
  Future<a.ViewAccountTwoFactorResponse> viewMethods() async {
    events.add('view');
    return methods;
  }

  @override
  Future<void> sendEmailCode() async {
    events.add('send email');
  }

  @override
  Future<void> enableEmail(String code) async {
    events.add('enable email:$code');
    methods.email = t.UserEmail2FA();
  }

  @override
  Future<void> disableEmail() async {
    events.add('disable email');
    methods.clearEmail();
  }

  @override
  Future<void> enableTotp({
    required String name,
    required String secret,
    required String code,
  }) async {
    events.add('enable totp:$code');
    this.secret = secret;
    methods.totp = t.UserTotp2FA(name: name);
  }

  @override
  Future<void> disableTotp() async {
    events.add('disable totp');
    methods.clearTotp();
  }
}

class PagedAdmin extends FakeAdmin {
  @override
  Future<u.ListUsersResponse> listUsers({
    String query = '',
    int? roleId,
    int page = 1,
  }) async {
    if (query.isNotEmpty) {
      return super.listUsers(query: query, roleId: roleId, page: page);
    }
    calls.add((query, roleId, page));
    return u.ListUsersResponse(
      results: List.generate(page == 1 ? 20 : 5, (index) {
        final id = (page - 1) * 20 + index + 1;
        return u.UserSummary(
          user: t.User(
            id: Int64(id),
            username: 'staff$id',
            email: 'staff$id@example.test',
          ),
        );
      }),
      pagination: t.PaginationResponse(currentPage: page, totalPage: 2),
    );
  }
}
