import 'package:crane/system_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget dashboard({
  int? companies,
  int? users,
  int? infrastructure,
  bool loading = false,
  String? error,
  VoidCallback? refresh,
}) => MaterialApp(
  home: Scaffold(
    body: SystemDashboardPage(
      incidents: const [],
      tasks: const [],
      cargos: const [],
      movements: const [],
      vessels: const [],
      companyCount: companies,
      userCount: users,
      infrastructureCount: infrastructure,
      resourceLoading: loading,
      resourceError: error,
      onRefreshResources: refresh ?? () {},
      onOpenIncidents: () {},
      onOpenTasks: () {},
      onOpenVessels: () {},
      onOpenCargo: () {},
      onOpenNotifications: () {},
      onOpenReports: () {},
      onCustomizeDashboard: () {},
    ),
  ),
);

Finder metricValue(String label, String value) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(Card)),
  matching: find.text(value),
);

void main() {
  Future<void> size(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1500, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('server totals replace placeholders, including a genuine zero', (
    tester,
  ) async {
    await size(tester);
    await tester.pumpWidget(dashboard(loading: true));
    expect(metricValue('Companies', '—'), findsOneWidget);
    expect(metricValue('System users', '—'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsWidgets);
    await tester.pumpWidget(
      dashboard(companies: 42, users: 17, infrastructure: 0),
    );
    await tester.pumpAndSettle();
    expect(metricValue('Companies', '42'), findsOneWidget);
    expect(metricValue('System users', '17'), findsOneWidget);
    expect(metricValue('Registered infrastructure', '0'), findsOneWidget);
    expect(metricValue('Pending entries', '—'), findsOneWidget);
    expect(find.text('Not available yet'), findsOneWidget);
    expect(find.text('View requests'), findsNothing);
    expect(find.textContaining('mock data'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'failure does not become a zero count and retry remains available',
    (tester) async {
      await size(tester);
      var retries = 0;
      await tester.pumpWidget(
        dashboard(
          error: 'Server unavailable',
          refresh: () {
            retries++;
          },
        ),
      );
      expect(find.textContaining('Server unavailable'), findsOneWidget);
      expect(metricValue('Companies', '—'), findsOneWidget);
      expect(metricValue('System users', '—'), findsOneWidget);
      expect(metricValue('Registered infrastructure', '—'), findsOneWidget);
      await tester.tap(find.text('Retry totals'));
      expect(retries, 1);
      await tester.pumpWidget(
        dashboard(
          loading: true,
          refresh: () {
            retries++;
          },
        ),
      );
      await tester.tap(find.text('Refresh totals'));
      expect(retries, 1);
      expect(tester.takeException(), isNull);
    },
  );
}
