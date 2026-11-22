import 'dart:async';
import 'package:connectrpc/connect.dart' as connect;
import 'package:crane/api/harbour_api.dart';
import 'package:crane/gen/harbour/report/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/report/v1/service.pb.dart' as report;
import 'package:crane/gen/harbour/report/v1/operational_report.pb.dart'
    as report;
import 'package:crane/gen/harbour/task/v1/get_task.pb.dart' as task;
import 'package:crane/gen/harbour/types/v1/task.pb.dart' as types;
import 'package:crane/gen/harbour/types/v1/pagination.pb.dart' as types;
import 'package:crane/operations/desktop/reports_page.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';

report.GenerateOperationalReportResponse summary() =>
    report.GenerateOperationalReportResponse(
      report: report.OperationalReport(
        generatedAt: Timestamp.fromDateTime(DateTime.utc(2026, 11, 21)),
        cargoCount: Int64(321),
        taskCount: Int64(456),
        incidentCount: Int64(12),
        movementCount: Int64(89),
        taskStatusCounts: [
          report.ReportTaskStatusCount(
            status: types.TaskStatus.TASK_STATUS_COMPLETED,
            count: Int64(456),
          ),
        ],
      ),
    );

class FakeReports implements ReportGateway {
  final summaries = <report.GenerateOperationalReportRequest>[];
  final lists = <report.ListOperationalRecordsRequest>[];
  bool fail = false;
  bool empty = false;
  Completer<report.GenerateOperationalReportResponse>? pending;
  @override
  Future<report.GenerateOperationalReportResponse> generateOperationalReport(
    report.GenerateOperationalReportRequest request,
  ) async {
    summaries.add(request);
    if (fail) throw const HarbourApiException('Report unavailable');
    return pending == null ? summary() : pending!.future;
  }

  @override
  Future<report.ListOperationalRecordsResponse> listOperationalRecords(
    report.ListOperationalRecordsRequest request,
  ) async {
    lists.add(request);
    if (fail) throw const HarbourApiException('Report unavailable');
    return report.ListOperationalRecordsResponse(
      generatedAt: Timestamp.fromDateTime(DateTime.utc(2026, 11, 21)),
      pagination: types.PaginationResponse(
        currentPage: request.pagination.page,
        totalPage: empty ? 1 : 2,
        totalCount: empty ? 0 : 21,
      ),
      results: empty
          ? []
          : [
              report.OperationalRecord(
                occurredAt: Timestamp.fromDateTime(DateTime.utc(2026, 11, 21)),
                task: task.TaskSummary(
                  info: types.Task(
                    id: Int64(request.pagination.page),
                    name: 'Server task ${request.pagination.page}',
                    description: 'From database',
                    endAt: Timestamp.fromDateTime(DateTime.utc(2026, 11, 22)),
                  ),
                  latestStatus: types.TaskStatus.TASK_STATUS_COMPLETED,
                ),
              ),
            ],
    );
  }
}

Future<void> mount(WidgetTester tester, FakeReports gateway) async {
  tester.view.physicalSize = const Size(1600, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: ReportsPage(gateway: gateway)),
    ),
  );
}

Future<void> chooseDetail(WidgetTester tester) async {
  await tester.tap(find.byType(DropdownButtonFormField<OperationalReportType>));
  await tester.pump(const Duration(milliseconds: 350));
  await tester.tap(find.text('Daily Operational Activity Detail').last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('summary uses server totals and inclusive local end date', (
    tester,
  ) async {
    final gateway = FakeReports();
    await mount(tester, gateway);
    final now = DateTime.now();
    await tester.tap(find.text('Generate report'));
    await tester.pumpAndSettle();
    expect(find.text('321'), findsOneWidget);
    expect(find.text('456'), findsWidgets);
    final request = gateway.summaries.single;
    expect(
      request.rangeStart.toDateTime().toUtc(),
      DateTime(now.year, now.month, 1).toUtc(),
    );
    expect(
      request.rangeEnd.toDateTime().toUtc(),
      DateTime(now.year, now.month, now.day + 1).toUtc(),
    );
    expect(gateway.lists, isEmpty);
    expect(find.textContaining('mock'), findsNothing);
  });
  testWidgets(
    'failure retries same request and pending response cannot replace new type',
    (tester) async {
      final gateway = FakeReports()..fail = true;
      await mount(tester, gateway);
      await tester.tap(find.text('Generate report'));
      await tester.pumpAndSettle();
      expect(find.text('Report unavailable'), findsOneWidget);
      gateway.fail = false;
      gateway.pending = Completer();
      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Generating…'),
            )
            .onPressed,
        isNull,
      );
      await chooseDetail(tester);
      gateway.pending!.complete(summary());
      await tester.pumpAndSettle();
      expect(find.text('321'), findsNothing);
      expect(
        find.text('Choose a period and select Generate report.'),
        findsOneWidget,
      );
      expect(gateway.summaries[0].rangeStart, gateway.summaries[1].rangeStart);
    },
  );
  testWidgets(
    'detail paginates on server and category changes reset the page',
    (tester) async {
      final gateway = FakeReports();
      await mount(tester, gateway);
      await chooseDetail(tester);
      await tester.tap(find.text('Generate report'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Server task 1'), findsOneWidget);
      await tester.ensureVisible(
        find.byWidgetPredicate(
          (w) => w is IconButton && w.tooltip == 'Next page',
        ),
      );
      await tester.tap(
        find.byWidgetPredicate(
          (w) => w is IconButton && w.tooltip == 'Next page',
        ),
      );
      await tester.pumpAndSettle();
      expect(gateway.lists.last.pagination.page, 2);
      expect(find.textContaining('Server task 2'), findsOneWidget);
      await tester.ensureVisible(
        find.byType(DropdownButtonFormField<report.OperationalRecordType>),
      );
      await tester.tap(
        find.byType(DropdownButtonFormField<report.OperationalRecordType>),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Tasks').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generate report'));
      await tester.pumpAndSettle();
      expect(gateway.lists.last.pagination.page, 1);
      expect(gateway.lists.last.recordType, [
        report.OperationalRecordType.OPERATIONAL_RECORD_TYPE_TASK,
      ]);
      expect(gateway.summaries, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('empty detail is distinct from failure', (tester) async {
    final gateway = FakeReports()..empty = true;
    await mount(tester, gateway);
    await chooseDetail(tester);
    await tester.tap(find.text('Generate report'));
    await tester.pumpAndSettle();
    expect(find.text('No records in this period.'), findsOneWidget);
    expect(find.text('0 records · Page 1 of 1'), findsOneWidget);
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
  });
  test(
    'Connect report gateway invokes both generated endpoints and maps errors',
    () async {
      final transport = ReportTransport();
      final gateway = ConnectReportGateway(ReportServiceClient(transport));
      final start = Timestamp.fromDateTime(DateTime.utc(2026, 11, 1)),
          end = Timestamp.fromDateTime(DateTime.utc(2026, 11, 2));
      final request = report.GenerateOperationalReportRequest(
        rangeStart: start,
        rangeEnd: end,
      );
      expect(
        (await gateway.generateOperationalReport(request)).report.cargoCount,
        Int64(321),
      );
      final detail = report.ListOperationalRecordsRequest(
        rangeStart: start,
        rangeEnd: end,
        pagination: types.PaginationRequest(page: 3, pageSize: 20),
        recordType: [
          report.OperationalRecordType.OPERATIONAL_RECORD_TYPE_INCIDENT,
        ],
      );
      await gateway.listOperationalRecords(detail);
      expect(transport.requests, [request, detail]);
      transport.fail = true;
      await expectLater(
        gateway.generateOperationalReport(request),
        throwsA(isA<HarbourApiException>()),
      );
      await expectLater(
        gateway.listOperationalRecords(detail),
        throwsA(isA<HarbourApiException>()),
      );
    },
  );
}

class ReportTransport implements connect.Transport {
  final requests = <Object>[];
  bool fail = false;
  @override
  Future<connect.UnaryResponse<I, O>> unary<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    I input, [
    connect.CallOptions? options,
  ]) async {
    requests.add(input);
    if (fail) {
      throw connect.ConnectException(connect.Code.unavailable, 'Offline');
    }
    final Object response = input is report.GenerateOperationalReportRequest
        ? summary()
        : report.ListOperationalRecordsResponse();
    return connect.UnaryResponse(
      spec,
      connect.Headers(),
      response as O,
      connect.Headers(),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
