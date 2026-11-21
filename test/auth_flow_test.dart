import 'dart:typed_data';
import 'package:crane/gen/harbour/dashboard/v1/service.pb.dart' as dashboardv1;

import 'package:crane/api/harbour_api.dart';
import 'package:crane/account/account_models.dart';
import 'package:crane/auth/auth_flow.dart';
import 'package:crane/control/control_models.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('login proceeds to email code and authenticated content', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: HarbourAuthGate(
          gatewayFactory: _FakeHarbourGateway.new,
          child: const _LogoutTestContent(),
        ),
      ),
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Use single sign-on'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('server-selector')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('server-address-field')),
      '192.168.1.20:8080',
    );
    await tester.tap(find.byKey(const ValueKey('save-server-button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('tenant-field')),
      'westport',
    );
    await tester.enterText(
      find.byKey(const ValueKey('email-field')),
      'staff@westport.test',
    );
    await tester.enterText(
      find.byKey(const ValueKey('password-field')),
      'password',
    );
    await tester.tap(find.byKey(const ValueKey('login-button')));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Verify your email'), findsOneWidget);
    expect(find.textContaining('staff@westport.test'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('select-two-factor-method')));
    await tester.pumpAndSettle();
    expect(find.text('Select two-step login method'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Authenticator app'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('method-authenticator')));
    await tester.pumpAndSettle();
    expect(find.text('Authenticator verification'), findsOneWidget);
    expect(find.byKey(const ValueKey('resend-code')), findsNothing);

    await tester.enterText(
      find.byKey(const ValueKey('verification-code-field')),
      '123456',
    );
    await tester.tap(find.byKey(const ValueKey('verify-code-button')));
    await tester.pump(const Duration(milliseconds: 450));

    expect(find.text('Authenticated harbour content'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('test-logout-button')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byKey(const ValueKey('password-field')), findsOneWidget);
    expect(find.text('staff@westport.test'), findsOneWidget);
  });

  testWidgets('username login opens authenticator when it is the only method', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: HarbourAuthGate(
          gatewayFactory: _AuthenticatorOnlyHarbourGateway.new,
          child: const _LogoutTestContent(),
        ),
      ),
    );

    await tester.tap(find.byKey(const ValueKey('server-selector')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('server-address-field')),
      '192.168.1.20:8080',
    );
    await tester.tap(find.byKey(const ValueKey('save-server-button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('tenant-field')),
      'westport',
    );
    await tester.enterText(
      find.byKey(const ValueKey('email-field')),
      'port.staff',
    );
    await tester.enterText(
      find.byKey(const ValueKey('password-field')),
      'password',
    );
    await tester.tap(find.byKey(const ValueKey('login-button')));
    await tester.pumpAndSettle();

    expect(find.text('Authenticator verification'), findsOneWidget);
    expect(find.text('Verify your email'), findsNothing);
    expect(find.byKey(const ValueKey('resend-code')), findsNothing);
    expect(
      find.byKey(const ValueKey('select-two-factor-method')),
      findsNothing,
    );
  });
}

class _FakeHarbourGateway implements HarbourGateway {
  _FakeHarbourGateway(this.baseUrl);

  @override
  final String baseUrl;

  @override
  int? get currentUserId => 201;

  @override
  final AccountGateway account = _FakeAccountGateway();

  @override
  final IncidentGateway incidents = _FakeIncidentGateway();

  @override
  final TaskGateway tasks = _FakeTaskGateway();

  @override
  final CargoGateway cargo = _FakeCargoGateway();

  @override
  final ContainerGateway containers = _FakeContainerGateway();

  @override
  final ShippingGateway shipping = _FakeShippingGateway();

  @override
  final NotificationGateway notifications = _FakeNotificationGateway();

  @override
  final VesselGateway vessels = _FakeVesselGateway();
  @override
  CompanyGateway get companies => throw UnimplementedError();

  @override
  ReportGateway get reports => throw UnimplementedError();

  @override
  Future<dashboardv1.GetOperationalResourceCountsResponse>
  getOperationalResourceCounts() async =>
      dashboardv1.GetOperationalResourceCountsResponse();

  @override
  Future<LoginResult> login({
    required String tenantId,
    required String username,
    required String password,
  }) async => const LoginResult(requiresTwoFactor: true);

  @override
  Future<TwoFactorOptions> getTwoFactorOptions() async =>
      const TwoFactorOptions(
        email: 'staff@westport.test',
        authenticatorApp: true,
      );

  @override
  Future<void> logout() async {}

  @override
  Future<void> sendEmailCode(String email) async {}

  @override
  Future<void> submitAuthenticatorCode(String code) async {}

  @override
  Future<void> submitEmailCode({
    required String email,
    required String code,
  }) async {}
}

class _FakeAccountGateway implements AccountGateway {
  @override
  Future<AccountSnapshot> loadAccount() => throw UnimplementedError();

  @override
  Future<void> updateAccount(AccountProfile profile) async {}

  @override
  Future<void> updatePassword(String password) async {}
}

class _FakeVesselGateway implements VesselGateway {
  @override
  Future<int> createVessel(VesselRecord vessel) async => 1;

  @override
  Future<void> deleteVessel(int vesselId) async {}

  @override
  Future<VesselRecord> getVessel(int vesselId) => throw UnimplementedError();

  @override
  Future<List<VesselRecord>> listVessels() async => [];

  @override
  Future<void> updateVessel(VesselRecord vessel) async {}
}

class _AuthenticatorOnlyHarbourGateway extends _FakeHarbourGateway {
  _AuthenticatorOnlyHarbourGateway(super.baseUrl);

  @override
  Future<TwoFactorOptions> getTwoFactorOptions() async =>
      const TwoFactorOptions(authenticatorApp: true);
}

class _FakeShippingGateway implements ShippingGateway {
  @override
  Future<void> updateShippingItem(
    int itemId, {
    int? cargoId,
    String? remarks,
    List<ShippingImageUpload> photos = const [],
  }) async {}
  @override
  Future<void> removeShippingItem(int itemId) async {}

  @override
  Future<void> updateMovement(
    CargoMovement movement,
    int vesselId,
    String remarks,
  ) async {}
  @override
  Future<void> removeMovement(CargoMovement movement) async {}
  @override
  Future<void> updateMovementItem(
    CargoMovement movement,
    ShippingListItem item,
  ) async {}
  @override
  Future<void> removeMovementItem(CargoMovement movement, int itemId) async {}
  @override
  Future<void> removeMovementPhoto(
    CargoMovement movement,
    int itemId,
    int fileId,
  ) async {}

  @override
  Future<void> updateShippingLabel(int labelId, ShippingLabelEdit edit) async {}

  @override
  Future<void> deleteShippingLabel(int labelId) async {}

  @override
  Future<void> removeShippingLabelPhoto(int itemId, int fileId) async {}

  @override
  Future<Map<int, String>> listMovementVessels() async => {};

  @override
  Future<CargoMovement> getShippingMovement(CargoMovement movement) async =>
      movement;

  @override
  Future<ShippingLabel> getShippingLabel(int labelId) =>
      throw UnimplementedError();

  @override
  Future<Uint8List> viewFile(int fileId) async => Uint8List(0);

  @override
  Future<ShippingFormOptions> getShippingListFormOptions() async =>
      const ShippingFormOptions(companies: {}, addresses: {});

  @override
  Future<int> createShippingLabel(ShippingLabel label) async => 1;

  @override
  Future<List<ShippingLabel>> listShippingLabels() async => [];

  @override
  Future<List<CargoMovement>> listShippingMovements() async => [];

  @override
  Future<void> progressShippingMovement(CargoMovement movement) async {}
}

class _FakeIncidentGateway implements IncidentGateway {
  @override
  Future<int> appendIncidentLog(Incident incident, IncidentLog log) async => 1;

  @override
  Future<int> createIncident(Incident incident) async => 1;

  @override
  Future<Incident> getIncident(int incidentId) => throw UnimplementedError();

  @override
  Future<List<Incident>> listIncidents() async => [];

  @override
  Future<void> updateIncident(IncidentEdit update) async {}

  @override
  Future<Uint8List> viewFile(int fileId) async => Uint8List(0);
}

class _FakeTaskGateway implements TaskGateway {
  @override
  Future<int> appendTaskLog(PortTask task, TaskLog log) async => 1;

  @override
  Future<void> assignTasks(Set<int> taskIds, int assignedUserId) async {}

  @override
  Future<int> createTask(PortTask task) async => 1;

  @override
  Future<PortTask> getTask(int taskId) => throw UnimplementedError();

  @override
  Future<List<PortTask>> listTasks() async => [];
}

class _FakeCargoGateway implements CargoGateway {
  @override
  Future<int> createCargo(Cargo cargo) async => 1;

  @override
  Future<CargoDetailsSnapshot> getCargo(int cargoId) =>
      throw UnimplementedError();

  @override
  Future<CargoCatalogueSnapshot> listCargos({String query = ''}) async =>
      const CargoCatalogueSnapshot(cargos: [], containers: [], movements: []);

  @override
  Future<List<CargoUnitOfMeasure>> listUnitOfMeasures() async => [];

  @override
  Future<void> updateCargo(Cargo cargo) async {}
}

class _FakeContainerGateway implements ContainerGateway {
  @override
  Future<int> createContainer(CargoContainer container) async => 1;

  @override
  Future<CargoContainer> getContainer(int containerId) =>
      throw UnimplementedError();

  @override
  Future<List<ContainerStandardizedSize>> listContainerSizes() async => [];

  @override
  Future<List<CargoContainer>> listContainers({String query = ''}) async => [];

  @override
  Future<void> updateContainer(CargoContainer container) async {}
}

class _FakeNotificationGateway implements NotificationGateway {
  @override
  Future<List<NotificationRecipientRole>>
  listNotificationRecipientRoles() async => [];

  @override
  Future<int> createNotification(NotificationDraft draft) async => 1;

  @override
  Future<void> dispatchNotification(
    int notificationId,
    List<NotificationRecipientInput> recipients,
  ) async {}

  @override
  Future<HarbourNotificationDetails> getNotification(int notificationId) =>
      throw UnimplementedError();

  @override
  Future<List<HarbourUserNotification>> listMyNotifications({
    bool? read,
    bool? isImportant,
  }) async => [];

  @override
  Future<List<HarbourNotificationSummary>> listNotifications({
    String query = '',
  }) async => [];

  @override
  Future<void> markNotificationRead(int notificationId) async {}
}

class _LogoutTestContent extends StatelessWidget {
  const _LogoutTestContent();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        const Text('Authenticated harbour content'),
        FilledButton(
          key: const ValueKey('test-logout-button'),
          onPressed: HarbourAuthScope.maybeOf(context)!.logout,
          child: const Text('Log out'),
        ),
      ],
    ),
  );
}
