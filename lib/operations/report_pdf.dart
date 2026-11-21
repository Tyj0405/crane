import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../api/harbour_api.dart';
import '../gen/harbour/report/v1/operational_report.pb.dart' as report;
import '../gen/harbour/report/v1/service.pb.dart' as report;
import '../gen/harbour/types/v1/pagination.pb.dart' as types;

typedef ReportPdfSaver =
    Future<bool> Function(Uint8List bytes, String filename);

Future<bool> saveReportPdf(Uint8List bytes, String filename) async {
  final location = await getSaveLocation(
    suggestedName: filename,
    acceptedTypeGroups: const [
      XTypeGroup(
        label: 'PDF document',
        extensions: ['pdf'],
        uniformTypeIdentifiers: ['com.adobe.pdf'],
      ),
    ],
  );
  if (location == null) return false;
  await XFile.fromData(
    bytes,
    mimeType: 'application/pdf',
    name: filename,
  ).saveTo(location.path);
  return true;
}

// Export all matching server pages, never just the current UI page. Fail rather
// than silently saving a partial report when a request or pagination fails.
Future<List<report.OperationalRecord>> loadReportPdfRecords(
  ReportGateway gateway,
  report.ListOperationalRecordsRequest filter,
) async {
  final records = <report.OperationalRecord>[];
  final seen = <String>{};
  int? total;
  int? totalPages;
  for (var page = 1; ; page++) {
    final response = await gateway.listOperationalRecords(
      report.ListOperationalRecordsRequest(
        rangeStart: filter.rangeStart,
        rangeEnd: filter.rangeEnd,
        recordType: filter.recordType,
        pagination: types.PaginationRequest(page: page, pageSize: 200),
      ),
    );
    final pagination = response.pagination;
    total ??= pagination.totalCount;
    totalPages ??= pagination.totalPage;
    if (!response.hasPagination() ||
        pagination.currentPage != page ||
        total != pagination.totalCount ||
        totalPages != pagination.totalPage ||
        totalPages < 1) {
      throw const HarbourApiException(
        'The report records changed during download. Please generate the report again.',
      );
    }
    for (final record in response.results) {
      final key = record.hasCargoMovement()
          ? 'movement:${record.cargoMovement.shippingMovement.movementType.value}:${record.cargoMovement.shippingMovement.id}'
          : record.hasTask()
          ? 'task:${record.task.info.id}'
          : record.hasIncident()
          ? 'incident:${record.incident.info.id}'
          : null;
      if (key == null || !seen.add(key)) {
        throw const HarbourApiException(
          'The report contains duplicate or invalid records. Please generate it again.',
        );
      }
      records.add(record);
    }
    if (page >= totalPages) {
      if (records.length != total) {
        throw const HarbourApiException(
          'The complete report could not be loaded. Please retry the download.',
        );
      }
      return records;
    }
    if (response.results.isEmpty) {
      throw const HarbourApiException(
        'A report page is missing. Please retry the download.',
      );
    }
  }
}

String reportPdfFilename({
  required bool detail,
  required DateTime start,
  required DateTime end,
}) =>
    'harbour_${detail ? 'activity_detail' : 'operational_summary'}_${_date(start)}_${_date(end)}.pdf';

Future<Uint8List> buildReportPdf({
  required DateTime start,
  required DateTime end,
  required DateTime generatedAt,
  report.OperationalReport? summary,
  List<report.OperationalRecord> records = const [],
  String category = 'All categories',
}) async {
  final font = pw.Font.ttf(
    await rootBundle.load('assets/fonts/NotoSansSC-Regular.ttf'),
  );
  final title = summary != null
      ? 'Daily Operational Summary'
      : 'Daily Operational Activity Detail';
  final pdf = pw.Document(
    title: title,
    author: 'Harbour Management System',
    creator: 'Harbour',
  );
  const teal = PdfColor.fromInt(0xff006d77);
  const navy = PdfColor.fromInt(0xff102d3d);
  final widgets = <pw.Widget>[
    pw.Text(title, style: pw.TextStyle(fontSize: 23, color: navy)),
    pw.SizedBox(height: 8),
    pw.Text('Period: ${_date(start)} to ${_date(end)} (inclusive)'),
    pw.Text('Generated: ${_dateTime(generatedAt)}'),
    pw.Text('Scope: All ports in your organization'),
    if (summary == null)
      pw.Text('Category: $category | Records: ${records.length}'),
    pw.SizedBox(height: 10),
    pw.Text(
      'Selected by creation date. Task and incident statuses reflect the latest updates. Times use the exporting device\'s local time zone.',
      style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
    ),
    pw.SizedBox(height: 18),
  ];

  void table(String heading, List<List<String>> rows) {
    widgets.addAll([
      pw.Text(heading, style: pw.TextStyle(fontSize: 14, color: teal)),
      pw.SizedBox(height: 6),
      pw.TableHelper.fromTextArray(
        headers: ['Metric', 'Count'],
        data: rows,
        headerStyle: pw.TextStyle(
          color: PdfColors.white,
          font: font,
          fontSize: 10,
        ),
        headerDecoration: const pw.BoxDecoration(color: navy),
        cellStyle: pw.TextStyle(font: font, fontSize: 10),
        cellPadding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        cellAlignments: {
          0: pw.Alignment.centerLeft,
          1: pw.Alignment.centerRight,
        },
        columnWidths: {
          0: const pw.FlexColumnWidth(4),
          1: const pw.FlexColumnWidth(),
        },
        border: null,
        oddRowDecoration: const pw.BoxDecoration(
          color: PdfColor.fromInt(0xfff0f5f6),
        ),
      ),
      pw.SizedBox(height: 12),
    ]);
  }

  if (summary != null) {
    table('Operational totals', [
      ['Distinct cargos involved', '${summary.cargoCount}'],
      ['Tasks', '${summary.taskCount}'],
      ['Incidents', '${summary.incidentCount}'],
      ['Cargo movements', '${summary.movementCount}'],
    ]);
    table('Cargo movement summary', [
      for (final value in summary.movementTypeCounts)
        [
          _label(value.movementType.name, 'SHIPPING_MOVEMENT_TYPE_'),
          '${value.count}',
        ],
    ]);
    table('Task status summary', [
      for (final value in summary.taskStatusCounts)
        [_label(value.status.name, 'TASK_STATUS_'), '${value.count}'],
    ]);
    table('Incident status summary', [
      for (final value in summary.incidentStatusCounts)
        [_label(value.status.name, 'INCIDENT_STATUS_'), '${value.count}'],
    ]);
  } else if (records.isEmpty) {
    widgets.add(pw.Text('No records in this period.'));
  } else {
    // Small independently flowing paragraphs allow long descriptions and large
    // cargo lists to continue across pages without clipping a fixed table row.
    void field(String label, String value) {
      final text = '$label: ${value.isEmpty ? '-' : value}';
      final runes = text.runes.toList();
      for (var offset = 0; offset < runes.length;) {
        var limit = (offset + 240).clamp(0, runes.length);
        // Preserve word boundaries while keeping each flowing block bounded.
        if (limit < runes.length) {
          for (var split = limit; split > offset + 120; split--) {
            if (runes[split - 1] == 32 || runes[split - 1] == 10) {
              limit = split;
              break;
            }
          }
        }
        widgets.add(
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 4),
            child: pw.Text(
              String.fromCharCodes(runes.sublist(offset, limit)),
              style: const pw.TextStyle(fontSize: 10),
            ),
          ),
        );
        offset = limit;
      }
    }

    for (final record in records) {
      widgets.add(pw.NewPage(freeSpace: 85));
      if (record.hasCargoMovement()) {
        final value = record.cargoMovement;
        final movement = value.shippingMovement;
        final type = _label(
          movement.movementType.name,
          'SHIPPING_MOVEMENT_TYPE_',
        );
        widgets.add(
          pw.Text(
            '$type - ${movement.movementType.value == 1 ? 'ONL' : 'UNL'}-${movement.id}',
            style: pw.TextStyle(fontSize: 14, color: teal),
          ),
        );
        field('Created', _dateTime(record.occurredAt.toDateTime().toLocal()));
        field('Shipping label', 'SHP-${movement.shippingLabelId}');
        field('Vessel', movement.vessel.name);
        for (final cargo in value.items) {
          field('Cargo', 'CGO-${cargo.id} - ${cargo.name}');
        }
        field('Remarks', movement.remarks);
        field('Attached photos', '${value.evidenceCount}');
      } else if (record.hasTask()) {
        final value = record.task;
        final task = value.info;
        widgets.add(
          pw.Text(
            'Task - TSK-${task.id}',
            style: pw.TextStyle(fontSize: 14, color: teal),
          ),
        );
        field('Created', _dateTime(record.occurredAt.toDateTime().toLocal()));
        field('Name', task.name);
        field('Description', task.description);
        field('Status', _label(value.latestStatus.name, 'TASK_STATUS_'));
        field('Port', task.port.name);
        field('Assigned to', task.assignedUser.username);
        field('Created by', task.createdBy.username);
        if (task.hasStartAt()) {
          field('Start', _dateTime(task.startAt.toDateTime().toLocal()));
        }
        if (task.hasEndAt()) {
          field('Due', _dateTime(task.endAt.toDateTime().toLocal()));
        }
      } else if (record.hasIncident()) {
        final value = record.incident;
        final incident = value.info;
        widgets.add(
          pw.Text(
            'Incident - INC-${incident.id}',
            style: pw.TextStyle(fontSize: 14, color: teal),
          ),
        );
        field('Created', _dateTime(record.occurredAt.toDateTime().toLocal()));
        field('Description', incident.description);
        field('Status', _label(value.latestStatus.name, 'INCIDENT_STATUS_'));
        field(
          'Location',
          [
            incident.port.name,
            if (incident.hasBerth()) incident.berth.name,
            if (incident.hasWharf()) incident.wharf.name,
            if (incident.hasTerminal()) incident.terminal.name,
          ].join(' / '),
        );
        field('Reported by', incident.createdBy.username);
        field('Attached photos', '${value.evidenceCount}');
      }
      widgets.addAll([
        pw.Divider(color: PdfColors.grey300),
        pw.SizedBox(height: 8),
      ]);
    }
  }

  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      theme: pw.ThemeData.withFont(
        base: font,
        bold: font,
        italic: font,
        boldItalic: font,
      ),
      header: (_) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 14),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text('HARBOUR', style: pw.TextStyle(fontSize: 16, color: teal)),
            pw.Text(
              'Operational reports',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
            ),
          ],
        ),
      ),
      footer: (context) => pw.Container(
        margin: const pw.EdgeInsets.only(top: 12),
        alignment: pw.Alignment.centerRight,
        child: pw.Text(
          'Page ${context.pageNumber} of ${context.pagesCount}',
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
        ),
      ),
      build: (_) => widgets,
    ),
  );
  return pdf.save();
}

String _date(DateTime value) =>
    '${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
String _dateTime(DateTime value) =>
    '${_date(value)} ${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';
String _label(String name, String prefix) {
  final text = name.replaceFirst(prefix, '').toLowerCase().replaceAll('_', ' ');
  return text.isEmpty ? '-' : '${text[0].toUpperCase()}${text.substring(1)}';
}
