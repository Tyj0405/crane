import 'package:crane/gen/harbour/incident/v1/get_incident.pb.dart' as incident;
import 'package:crane/gen/harbour/shipping/movement/v1/get_shipping_movement.pb.dart'
    as movement;
import 'package:crane/gen/harbour/types/v1/cargo.pb.dart' as types;
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crane/api/harbour_api.dart';
import 'package:crane/operations/report_pdf.dart';
import 'package:crane/operations/desktop/reports_page.dart';
import 'package:crane/gen/harbour/report/v1/service.pb.dart' as report;
import 'package:crane/gen/harbour/report/v1/operational_report.pb.dart'
    as report;
import 'package:crane/gen/harbour/task/v1/get_task.pb.dart' as task;
import 'package:crane/gen/harbour/types/v1/task.pb.dart' as types;
import 'package:crane/gen/harbour/types/v1/pagination.pb.dart' as types;
import 'package:crane/gen/harbour/types/v1/incident.pb.dart' as types;
import 'package:crane/gen/harbour/types/v1/shipping.pb.dart' as types;
import 'package:fixnum/fixnum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';

final start = DateTime(2026, 11, 1);
final end = DateTime(2026, 11, 21);
report.ListOperationalRecordsRequest filter() =>
    report.ListOperationalRecordsRequest(
      rangeStart: Timestamp.fromDateTime(start.toUtc()),
      rangeEnd: Timestamp.fromDateTime(DateTime(2026, 11, 22).toUtc()),
      recordType: [report.OperationalRecordType.OPERATIONAL_RECORD_TYPE_TASK],
    );

report.OperationalRecord record(int id) => report.OperationalRecord(
  occurredAt: Timestamp.fromDateTime(DateTime(2026, 11, 20, 10, 30)),
  task: task.TaskSummary(
    info: types.Task(
      id: Int64(id),
      name: 'Cargo inspection $id - 貨物檢查',
      description: id == 1
          ? List.filled(
              40,
              '檢查貨櫃及裝卸記錄。Confirm cargo condition before loading.',
            ).join(' ')
          : 'Verify cargo and record the operation.',
      endAt: Timestamp.fromDateTime(DateTime(2026, 11, 22)),
    ),
    latestStatus: types.TaskStatus.TASK_STATUS_COMPLETED,
  ),
);

report.OperationalReport summary() => report.OperationalReport(
  generatedAt: Timestamp.fromDateTime(DateTime(2026, 11, 21, 21, 45)),
  cargoCount: Int64(205),
  taskCount: Int64(205),
  incidentCount: Int64(5),
  movementCount: Int64(28),
  taskStatusCounts: [
    for (final status in types.TaskStatus.values.skip(1))
      report.ReportTaskStatusCount(
        status: status,
        count: Int64(status.value == 3 ? 205 : 0),
      ),
  ],
  incidentStatusCounts: [
    for (final status in types.IncidentStatus.values.skip(1))
      report.ReportIncidentStatusCount(
        status: status,
        count: Int64(status.value == 4 ? 5 : 0),
      ),
  ],
  movementTypeCounts: [
    for (final type in types.ShippingMovementType.values.skip(1))
      report.ReportMovementTypeCount(movementType: type, count: Int64(14)),
  ],
);

class PdfGateway implements ReportGateway {
  final requests = <report.ListOperationalRecordsRequest>[];
  bool failSecond = false, changing = false;
  @override
  Future<report.GenerateOperationalReportResponse> generateOperationalReport(
    report.GenerateOperationalReportRequest request,
  ) async => report.GenerateOperationalReportResponse(report: summary());
  @override
  Future<report.ListOperationalRecordsResponse> listOperationalRecords(
    report.ListOperationalRecordsRequest request,
  ) async {
    requests.add(request);
    final page = request.pagination.page, size = request.pagination.pageSize;
    if (failSecond && page == 2) {
      throw const HarbourApiException('Second page failed');
    }
    final total = changing && page == 2 ? 204 : 205;
    return report.ListOperationalRecordsResponse(
      generatedAt: Timestamp.fromDateTime(DateTime.now()),
      pagination: types.PaginationResponse(
        currentPage: page,
        totalCount: total,
        totalPage: (total / size).ceil(),
      ),
      results: [
        for (
          var id = (page - 1) * size + 1;
          id <= page * size && id <= total;
          id++
        )
          record(id),
      ],
    );
  }
}

Future<void> mount(
  WidgetTester tester,
  PdfGateway gateway,
  ReportPdfSaver save,
) async {
  tester.view.physicalSize = const Size(1600, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ReportsPage(gateway: gateway, savePdf: save),
      ),
    ),
  );
  await tester.tap(find.text('Generate report'));
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('PDF fetches every page and preserves filters', () async {
    final gateway = PdfGateway();
    final records = await loadReportPdfRecords(gateway, filter());
    expect(records.length, 205);
    expect(records.last.task.info.id, Int64(205));
    expect(gateway.requests.map((r) => r.pagination.page), [1, 2]);
    for (final request in gateway.requests) {
      expect(request.pagination.pageSize, 200);
      expect(request.rangeStart, filter().rangeStart);
      expect(request.rangeEnd, filter().rangeEnd);
      expect(request.recordType, filter().recordType);
    }
  });
  test('PDF fails instead of saving partial or shifting data', () async {
    await expectLater(
      loadReportPdfRecords(PdfGateway()..failSecond = true, filter()),
      throwsA(isA<HarbourApiException>()),
    );
    await expectLater(
      loadReportPdfRecords(PdfGateway()..changing = true, filter()),
      throwsA(isA<HarbourApiException>()),
    );
  });
  test(
    'both PDFs render with long Chinese text, multiple pages and empty results',
    () async {
      final outputs = <String, Uint8List>{
        'summary': await buildReportPdf(
          start: start,
          end: end,
          generatedAt: DateTime(2026, 11, 21, 21, 45),
          summary: summary(),
        ),
        'detail': await buildReportPdf(
          start: start,
          end: end,
          generatedAt: DateTime(2026, 11, 21, 21, 45),
          records: [for (var i = 1; i <= 25; i++) record(i)],
          category: 'Tasks',
        ),
        'mixed': await buildReportPdf(
          start: start,
          end: end,
          generatedAt: DateTime(2026, 11, 21, 21, 45),
          records: [
            report.OperationalRecord(
              occurredAt: Timestamp.fromDateTime(start),
              cargoMovement: movement.ShippingMovementSummary(
                shippingMovement: types.ShippingMovement(
                  id: Int64(3),
                  shippingLabelId: Int64(3),
                  movementType: types
                      .ShippingMovementType
                      .SHIPPING_MOVEMENT_TYPE_ONLOADING,
                  remarks: '裝貨完成',
                ),
                items: [types.CargoReference(id: Int64(2), name: '鋼材 / Steel')],
                evidenceCount: 2,
              ),
            ),
            report.OperationalRecord(
              occurredAt: Timestamp.fromDateTime(start),
              incident: incident.IncidentSummary(
                info: types.Incident(id: Int64(7), description: '貨櫃損壞，已通知主管。'),
                latestStatus: types.IncidentStatus.INCIDENT_STATUS_RESOLVED,
                evidenceCount: 1,
              ),
            ),
          ],
        ),
        'empty': await buildReportPdf(
          start: start,
          end: end,
          generatedAt: DateTime(2026, 11, 21, 21, 45),
        ),
      };
      for (final entry in outputs.entries) {
        expect(ascii.decode(entry.value.take(5).toList()), '%PDF-');
        final path = Platform.environment['REPORT_PDF_QA_DIR'];
        if (path != null) {
          await Directory(path).create(recursive: true);
          await File('$path/${entry.key}.pdf').writeAsBytes(entry.value);
        }
      }
      expect(
        reportPdfFilename(detail: true, start: start, end: end),
        'harbour_activity_detail_2026-11-01_2026-11-21.pdf',
      );
    },
  );
  testWidgets('download saves real PDF and cancellation is silent', (
    tester,
  ) async {
    var saves = 0;
    await mount(tester, PdfGateway(), (bytes, name) async {
      expect(ascii.decode(bytes.take(5).toList()), '%PDF-');
      expect(name, endsWith('.pdf'));
      saves++;
      return false;
    });
    await tester.tap(find.byKey(const ValueKey('download-report-pdf')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 2)),
    );
    await tester.pumpAndSettle();
    expect(saves, 1);
    expect(find.text('PDF saved.'), findsNothing);
    expect(find.textContaining('Could not download PDF'), findsNothing);
  });
  testWidgets('save failure keeps report and permits retry', (tester) async {
    var saves = 0;
    await mount(tester, PdfGateway(), (bytes, name) async {
      saves++;
      if (saves == 1) throw Exception('Disk unavailable');
      return true;
    });
    await tester.tap(find.byKey(const ValueKey('download-report-pdf')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 2)),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Disk unavailable'), findsOneWidget);
    expect(find.text('Task status summary'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('download-report-pdf')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 2)),
    );
    await tester.pumpAndSettle();
    expect(saves, 2);
    expect(find.text('PDF saved.'), findsOneWidget);
  });
  testWidgets('detail download loads all server pages beyond displayed page', (
    tester,
  ) async {
    final gateway = PdfGateway();
    var saves = 0;
    await mount(tester, gateway, (bytes, name) async {
      saves++;
      expect(name, contains('activity_detail'));
      return true;
    });
    await tester.tap(
      find.byType(DropdownButtonFormField<OperationalReportType>),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daily Operational Activity Detail').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate report'));
    await tester.pumpAndSettle();
    expect(gateway.requests.single.pagination.pageSize, 20);
    await tester.tap(find.byKey(const ValueKey('download-report-pdf')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 3)),
    );
    await tester.pumpAndSettle();
    expect(saves, 1);
    expect(gateway.requests.skip(1).map((r) => r.pagination.page), [1, 2]);
    expect(
      gateway.requests.skip(1).every((r) => r.pagination.pageSize == 200),
      isTrue,
    );
    expect(find.text('PDF saved.'), findsOneWidget);
  });
}
