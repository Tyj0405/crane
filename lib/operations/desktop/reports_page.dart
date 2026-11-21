import '../report_pdf.dart';
import 'package:flutter/material.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as pb;
import '../../api/harbour_api.dart';
import '../../gen/harbour/report/v1/service.pb.dart' as report;
import '../../gen/harbour/report/v1/operational_report.pb.dart' as report;
import '../../gen/harbour/types/v1/pagination.pb.dart' as pb;
import 'common.dart';
import '../models.dart' show formatDateTime;

enum OperationalReportType { dailySummary, activityDetail }

extension OperationalReportTypeUi on OperationalReportType {
  String get label => switch (this) {
    OperationalReportType.dailySummary => 'Daily Operational Summary',
    OperationalReportType.activityDetail => 'Daily Operational Activity Detail',
  };
  String get title => '$label Report';
}

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key, this.gateway, this.savePdf = saveReportPdf});
  final ReportGateway? gateway;
  final ReportPdfSaver savePdf;
  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  OperationalReportType _type = OperationalReportType.dailySummary;
  late DateTime _startDate;
  late DateTime _endDate;
  report.OperationalRecordType? _recordType;
  report.OperationalReport? _summary;
  report.ListOperationalRecordsResponse? _details;
  bool _loading = false;
  bool _downloadingPdf = false;
  String? _pdfError;
  String? _error;
  int _generation = 0;
  int _requestedPage = 1;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = DateTime(now.year, now.month, 1);
    _endDate = DateTime(now.year, now.month, now.day);
  }

  @override
  void didUpdateWidget(covariant ReportsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.gateway != widget.gateway) _invalidate();
  }

  void _invalidate() {
    _generation++;
    _loading = false;
    _summary = null;
    _details = null;
    _error = null;
    _pdfError = null;
    _requestedPage = 1;
  }

  Future<void> _pickDate(bool start) async {
    final value = await showDatePicker(
      context: context,
      initialDate: start ? _startDate : _endDate,
      firstDate: start ? DateTime(2020) : _startDate,
      lastDate: DateTime(DateTime.now().year + 5, 12, 31),
    );
    if (value == null || !mounted) return;
    setState(() {
      _invalidate();
      if (start) {
        _startDate = value;
        if (_endDate.isBefore(value)) _endDate = value;
      } else {
        _endDate = value;
      }
    });
  }

  Future<void> _generate({int page = 1}) async {
    final gateway = widget.gateway;
    if (gateway == null || _loading || _downloadingPdf) return;
    final generation = ++_generation;
    final rangeStart = pb.Timestamp.fromDateTime(_startDate.toUtc());
    // Calendar arithmetic preserves the inclusive end date across DST changes.
    final rangeEnd = pb.Timestamp.fromDateTime(
      DateTime(_endDate.year, _endDate.month, _endDate.day + 1).toUtc(),
    );
    setState(() {
      _loading = true;
      _pdfError = null;
      _error = null;
      _summary = null;
      _details = null;
      _requestedPage = page;
    });
    try {
      if (_type == OperationalReportType.dailySummary) {
        final response = await gateway.generateOperationalReport(
          report.GenerateOperationalReportRequest(
            rangeStart: rangeStart,
            rangeEnd: rangeEnd,
          ),
        );
        if (!mounted || generation != _generation) return;
        if (!response.hasReport()) {
          throw const HarbourApiException(
            'The server returned an incomplete report. Please retry.',
          );
        }
        setState(() => _summary = response.report);
      } else {
        final response = await gateway.listOperationalRecords(
          report.ListOperationalRecordsRequest(
            rangeStart: rangeStart,
            rangeEnd: rangeEnd,
            recordType: _recordType == null ? [] : [_recordType!],
            pagination: pb.PaginationRequest(page: page, pageSize: 20),
          ),
        );
        if (!mounted || generation != _generation) return;
        setState(() => _details = response);
      }
    } catch (error) {
      if (!mounted || generation != _generation) return;
      setState(() => _error = HarbourApiException.from(error).message);
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _downloadPdf() async {
    final gateway = widget.gateway;
    if (gateway == null ||
        _loading ||
        _downloadingPdf ||
        (_summary == null && _details == null)) {
      return;
    }
    final generation = _generation;
    final start = _startDate, end = _endDate;
    final summary = _summary;
    setState(() {
      _downloadingPdf = true;
      _pdfError = null;
    });
    try {
      final records = summary != null
          ? <report.OperationalRecord>[]
          : await loadReportPdfRecords(
              gateway,
              report.ListOperationalRecordsRequest(
                rangeStart: pb.Timestamp.fromDateTime(start.toUtc()),
                rangeEnd: pb.Timestamp.fromDateTime(
                  DateTime(end.year, end.month, end.day + 1).toUtc(),
                ),
                recordType: _recordType == null ? [] : [_recordType!],
              ),
            );
      if (!mounted || generation != _generation) return;
      final bytes = await buildReportPdf(
        start: start,
        end: end,
        generatedAt:
            summary?.generatedAt.toDateTime().toLocal() ?? DateTime.now(),
        summary: summary,
        records: records,
        category: _recordType == null
            ? 'All categories'
            : _statusLabel(_recordType!.name, 'OPERATIONAL_RECORD_TYPE_'),
      );
      if (!mounted || generation != _generation) return;
      final saved = await widget.savePdf(
        bytes,
        reportPdfFilename(detail: summary == null, start: start, end: end),
      );
      if (saved && mounted && generation == _generation) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('PDF saved.')));
      }
    } catch (error) {
      if (mounted && generation == _generation) {
        setState(
          () => _pdfError =
              'Could not download PDF: ${error is HarbourApiException ? error.message : error}',
        );
      }
    } finally {
      if (mounted) setState(() => _downloadingPdf = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final generated = _summary?.generatedAt ?? _details?.generatedAt;
    final pagination = _details?.pagination;
    return AbsorbPointer(
      absorbing: _downloadingPdf,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ReportControls(
              type: _type,
              startDate: _startDate,
              endDate: _endDate,
              loading: _loading || widget.gateway == null,
              onTypeChanged: (value) => setState(() {
                _invalidate();
                _type = value;
              }),
              onPickStart: () => _pickDate(true),
              onPickEnd: () => _pickDate(false),
              onGenerate: () => _generate(),
            ),
            if (_type == OperationalReportType.activityDetail) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: 280,
                child: DropdownButtonFormField<report.OperationalRecordType>(
                  key: ValueKey(_recordType),
                  initialValue:
                      _recordType ??
                      report
                          .OperationalRecordType
                          .OPERATIONAL_RECORD_TYPE_UNSPECIFIED,
                  decoration: const InputDecoration(
                    labelText: 'Record category',
                  ),
                  items: [
                    const DropdownMenuItem(
                      value: report
                          .OperationalRecordType
                          .OPERATIONAL_RECORD_TYPE_UNSPECIFIED,
                      child: Text('All categories'),
                    ),
                    const DropdownMenuItem(
                      value: report
                          .OperationalRecordType
                          .OPERATIONAL_RECORD_TYPE_CARGO_MOVEMENT,
                      child: Text('Cargo movements'),
                    ),
                    const DropdownMenuItem(
                      value: report
                          .OperationalRecordType
                          .OPERATIONAL_RECORD_TYPE_TASK,
                      child: Text('Tasks'),
                    ),
                    const DropdownMenuItem(
                      value: report
                          .OperationalRecordType
                          .OPERATIONAL_RECORD_TYPE_INCIDENT,
                      child: Text('Incidents'),
                    ),
                  ],
                  onChanged: (value) => setState(() {
                    _invalidate();
                    _recordType =
                        value ==
                            report
                                .OperationalRecordType
                                .OPERATIONAL_RECORD_TYPE_UNSPECIFIED
                        ? null
                        : value;
                  }),
                ),
              ),
            ],
            const SizedBox(height: 18),
            if (widget.gateway == null)
              const Text('Sign in to load operational reports.')
            else if (_loading)
              const Center(child: CircularProgressIndicator())
            else if (_error != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _generate(page: _requestedPage),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              )
            else if (generated == null)
              const Text('Choose a period and select Generate report.')
            else ...[
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  key: const ValueKey('download-report-pdf'),
                  onPressed: _downloadingPdf ? null : _downloadPdf,
                  icon: const Icon(Icons.picture_as_pdf_outlined),
                  label: Text(
                    _downloadingPdf ? 'Preparing PDF…' : 'Download PDF',
                  ),
                ),
              ),
              if (_pdfError != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    _pdfError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              _ReportHeader(
                title: _type.title,
                startDate: _startDate,
                endDate: _endDate,
                generatedAt: generated.toDateTime().toLocal(),
              ),
              const SizedBox(height: 12),
              const Text(
                'All ports in your organization. Records are selected by creation date; task and incident statuses reflect their latest updates.',
                style: TextStyle(color: Color(0xFF758391), fontSize: 12),
              ),
              const SizedBox(height: 14),
              if (_summary != null) _SummaryReport(data: _summary!),
              if (_details != null) ...[
                _DetailReport(records: _details!.results),
                const SizedBox(height: 12),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  children: [
                    Text(
                      '${pagination!.totalCount} records · Page ${pagination.currentPage} of ${pagination.totalPage}',
                    ),
                    IconButton(
                      tooltip: 'Previous page',
                      onPressed: pagination.currentPage > 1
                          ? () => _generate(page: pagination.currentPage - 1)
                          : null,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    IconButton(
                      tooltip: 'Next page',
                      onPressed: pagination.currentPage < pagination.totalPage
                          ? () => _generate(page: pagination.currentPage + 1)
                          : null,
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryReport extends StatelessWidget {
  const _SummaryReport({required this.data});
  final report.OperationalReport data;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 980
              ? 4
              : constraints.maxWidth >= 480
              ? 2
              : 1;
          final width = (constraints.maxWidth - (columns - 1) * 12) / columns;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _ReportMetric(
                width: width,
                label: 'Cargo involved',
                value: '${data.cargoCount}',
                icon: Icons.inventory_2_outlined,
                color: const Color(0xFF397BC5),
              ),
              _ReportMetric(
                width: width,
                label: 'Total tasks',
                value: '${data.taskCount}',
                icon: Icons.task_alt_outlined,
                color: const Color(0xFF0B8D83),
              ),
              _ReportMetric(
                width: width,
                label: 'Total incidents',
                value: '${data.incidentCount}',
                icon: Icons.warning_amber_rounded,
                color: const Color(0xFFF09A36),
              ),
              _ReportMetric(
                width: width,
                label: 'Cargo movements',
                value: '${data.movementCount}',
                icon: Icons.directions_boat_outlined,
                color: const Color(0xFFAA5B8D),
              ),
            ],
          );
        },
      ),
      const SizedBox(height: 14),
      _StatusSummary(
        title: 'Cargo movement summary',
        values: {
          for (final item in data.movementTypeCounts)
            _statusLabel(item.movementType.name, 'SHIPPING_MOVEMENT_TYPE_'):
                item.count.toInt(),
        },
        colors: const [Color(0xFF397BC5), Color(0xFF0B8D83)],
      ),
      const SizedBox(height: 12),
      _StatusSummary(
        title: 'Task status summary',
        values: {
          for (final item in data.taskStatusCounts)
            _statusLabel(item.status.name, 'TASK_STATUS_'): item.count.toInt(),
        },
        colors: const [
          Color(0xFFF09A36),
          Color(0xFF397BC5),
          Color(0xFF0B8D83),
          Color(0xFFAA5B8D),
        ],
      ),
      const SizedBox(height: 12),
      _StatusSummary(
        title: 'Incident status summary',
        values: {
          for (final item in data.incidentStatusCounts)
            _statusLabel(item.status.name, 'INCIDENT_STATUS_'): item.count
                .toInt(),
        },
        colors: const [
          Color(0xFFF09A36),
          Color(0xFF397BC5),
          Color(0xFF0B8D83),
          Color(0xFFAA5B8D),
          Color(0xFF758391),
        ],
      ),
    ],
  );
}

class _DetailReport extends StatelessWidget {
  const _DetailReport({required this.records});
  final List<report.OperationalRecord> records;

  @override
  Widget build(BuildContext context) => SectionCard(
    title: 'Operational activity records',
    subtitle: 'Cargo movements, tasks and incidents in the selected period',
    child: records.isEmpty
        ? const Padding(
            padding: EdgeInsets.all(24),
            child: Text('No records in this period.'),
          )
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('CREATED AT')),
                DataColumn(label: Text('REFERENCE')),
                DataColumn(label: Text('DETAILS')),
                DataColumn(label: Text('STATUS / OPERATION')),
                DataColumn(label: Text('LOCATION / VESSEL')),
                DataColumn(label: Text('PEOPLE')),
                DataColumn(label: Text('PHOTOS')),
              ],
              rows: records.map((record) {
                var reference = '',
                    details = '',
                    status = '',
                    location = '',
                    people = '—',
                    evidence = '—';
                if (record.hasCargoMovement()) {
                  final summary = record.cargoMovement,
                      movement = summary.shippingMovement;
                  final loading = movement.movementType.value == 1;
                  reference =
                      '${loading ? 'ONL' : 'UNL'}-${movement.id}\nSHP-${movement.shippingLabelId}';
                  details =
                      '${summary.items.map((item) => 'CGO-${item.id} · ${item.name}').join('\n')}\n${movement.remarks}'
                          .trim();
                  status = _statusLabel(
                    movement.movementType.name,
                    'SHIPPING_MOVEMENT_TYPE_',
                  );
                  location = movement.vessel.name;
                  evidence = '${summary.evidenceCount}';
                } else if (record.hasTask()) {
                  final summary = record.task, task = summary.info;
                  reference = 'TSK-${task.id}';
                  details =
                      '${task.name}\n${task.description}\nDue: ${formatDateTime(task.endAt.toDateTime().toLocal())}';
                  status = _statusLabel(
                    summary.latestStatus.name,
                    'TASK_STATUS_',
                  );
                  location = task.port.name;
                  people =
                      'Assigned: ${task.assignedUser.username}\nCreated: ${task.createdBy.username}';
                } else if (record.hasIncident()) {
                  final summary = record.incident, incident = summary.info;
                  reference = 'INC-${incident.id}';
                  details = incident.description;
                  status = _statusLabel(
                    summary.latestStatus.name,
                    'INCIDENT_STATUS_',
                  );
                  location = [
                    incident.port.name,
                    if (incident.hasBerth()) incident.berth.name,
                    if (incident.hasWharf()) incident.wharf.name,
                    if (incident.hasTerminal()) incident.terminal.name,
                  ].join(' · ');
                  people = incident.createdBy.username;
                  evidence = '${summary.evidenceCount}';
                }
                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        formatDateTime(
                          record.occurredAt.toDateTime().toLocal(),
                        ),
                      ),
                    ),
                    DataCell(Text(reference)),
                    DataCell(SizedBox(width: 300, child: Text(details))),
                    DataCell(Text(status)),
                    DataCell(Text(location)),
                    DataCell(Text(people)),
                    DataCell(Text(evidence)),
                  ],
                );
              }).toList(),
              dataRowMinHeight: 60,
              dataRowMaxHeight: double.infinity,
            ),
          ),
  );
}

String _statusLabel(String name, String prefix) {
  final label = name
      .replaceFirst(prefix, '')
      .toLowerCase()
      .replaceAll('_', ' ');
  return label.isEmpty ? '—' : '${label[0].toUpperCase()}${label.substring(1)}';
}

class _ReportControls extends StatelessWidget {
  const _ReportControls({
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.onTypeChanged,
    required this.onPickStart,
    required this.onPickEnd,
    required this.onGenerate,
    required this.loading,
  });

  final OperationalReportType type;
  final DateTime startDate;
  final DateTime endDate;
  final ValueChanged<OperationalReportType> onTypeChanged;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;
  final VoidCallback onGenerate;
  final bool loading;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Generate operational report',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          const Text(
            'Choose a report type and reporting period.',
            style: TextStyle(color: Color(0xFF758391), fontSize: 11),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 300,
                child: DropdownButtonFormField<OperationalReportType>(
                  initialValue: type,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Report type',
                    prefixIcon: Icon(Icons.description_outlined),
                  ),
                  items: OperationalReportType.values
                      .map(
                        (item) => DropdownMenuItem(
                          value: item,
                          child: Text(item.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) onTypeChanged(value);
                  },
                ),
              ),
              _DateButton(
                label: 'Start date',
                value: startDate,
                onPressed: onPickStart,
              ),
              _DateButton(
                label: 'End date',
                value: endDate,
                onPressed: onPickEnd,
              ),
              FilledButton.icon(
                onPressed: loading ? null : onGenerate,
                icon: const Icon(Icons.auto_graph_rounded),
                label: Text(loading ? 'Generating…' : 'Generate report'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 17,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class _DateButton extends StatelessWidget {
  const _DateButton({
    required this.label,
    required this.value,
    required this.onPressed,
  });

  final String label;
  final DateTime value;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: const Icon(Icons.calendar_month_outlined),
    label: Text('$label · ${formatDate(value)}'),
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
      foregroundColor: const Color(0xFF385363),
    ),
  );
}

class _ReportHeader extends StatelessWidget {
  const _ReportHeader({
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.generatedAt,
  });

  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime generatedAt;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      color: const Color(0xFF0B6170),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Wrap(
      alignment: WrapAlignment.spaceBetween,
      runSpacing: 16,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(Icons.anchor_rounded, color: Colors.white),
            ),
            const SizedBox(width: 13),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PORT OPERATIONS',
                  style: TextStyle(
                    color: Color(0xFF9ED9DD),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Report period: ${formatDate(startDate)} - ${formatDate(endDate)}',
                  style: const TextStyle(
                    color: Color(0xFFD4ECEE),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Generated: ${formatDateTime(generatedAt)}',
              style: const TextStyle(color: Color(0xFFD4ECEE), fontSize: 10),
            ),
            const SizedBox(height: 4),
            const Text(
              'Generated by: Port Administrator',
              style: TextStyle(color: Colors.white, fontSize: 11),
            ),
          ],
        ),
      ],
    ),
  );
}

class _ReportMetric extends StatelessWidget {
  const _ReportMetric({
    required this.width,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final double width;
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.11),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF758391),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _StatusSummary extends StatelessWidget {
  const _StatusSummary({
    required this.title,
    required this.values,
    required this.colors,
  });

  final String title;
  final Map<String, int> values;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    final maximum = values.values.fold<int>(
      1,
      (max, item) => item > max ? item : max,
    );
    return SectionCard(
      title: title,
      subtitle:
          '${values.values.fold<int>(0, (sum, value) => sum + value)} records',
      child: Column(
        children: values.entries.toList().asMap().entries.map((indexed) {
          final item = indexed.value;
          final color = colors[indexed.key % colors.length];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                SizedBox(
                  width: 92,
                  child: Text(item.key, style: const TextStyle(fontSize: 10)),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: item.value / maximum,
                      minHeight: 7,
                      color: color,
                      backgroundColor: const Color(0xFFE9EEF2),
                    ),
                  ),
                ),
                const SizedBox(width: 9),
                SizedBox(
                  width: 60,
                  child: Text(
                    '${item.value}',
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

String formatDate(DateTime value) {
  final day = value.day.toString().padLeft(2, '0');
  final month = value.month.toString().padLeft(2, '0');
  return '$day/$month/${value.year}';
}
