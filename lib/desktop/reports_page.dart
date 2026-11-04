import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

enum OperationalReportType { dailySummary, activityDetail }

extension OperationalReportTypeUi on OperationalReportType {
  String get label => switch (this) {
    OperationalReportType.dailySummary => 'Daily Operational Summary',
    OperationalReportType.activityDetail => 'Daily Operational Activity Detail',
  };

  String get title => '$label Report';
}

class ReportsPage extends StatefulWidget {
  const ReportsPage({
    super.key,
    required this.incidents,
    required this.tasks,
    required this.cargos,
    required this.movements,
  });

  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<Cargo> cargos;
  final List<CargoMovement> movements;

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  OperationalReportType _type = OperationalReportType.dailySummary;
  DateTime _startDate = DateTime(2026, 11, 1);
  DateTime _endDate = DateTime(2026, 11, 3);
  DateTime _generatedAt = DateTime.now();

  DateTime get _inclusiveEnd =>
      DateTime(_endDate.year, _endDate.month, _endDate.day, 23, 59, 59);

  bool _inPeriod(DateTime value) =>
      !value.isBefore(_startDate) && !value.isAfter(_inclusiveEnd);

  List<Incident> get _incidents =>
      widget.incidents.where((item) => _inPeriod(item.createdAt)).toList();

  List<PortTask> get _tasks =>
      widget.tasks.where((item) => _inPeriod(item.createdAt)).toList();

  List<CargoMovement> get _movements =>
      widget.movements.where((item) => _inPeriod(item.createdAt)).toList();

  Set<int> get _cargoIds => _movements
      .expand((movement) => movement.items)
      .map((item) => item.cargoId)
      .toSet();

  Future<void> _pickStartDate() async {
    final value = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (value == null) return;
    setState(() {
      _startDate = value;
      if (_endDate.isBefore(value)) _endDate = value;
    });
  }

  Future<void> _pickEndDate() async {
    final value = await showDatePicker(
      context: context,
      initialDate: _endDate,
      firstDate: _startDate,
      lastDate: DateTime(2035),
    );
    if (value != null) setState(() => _endDate = value);
  }

  void _generate() {
    setState(() => _generatedAt = DateTime.now());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_type.label} report generated from local mock data.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ReportControls(
          type: _type,
          startDate: _startDate,
          endDate: _endDate,
          onTypeChanged: (value) => setState(() => _type = value),
          onPickStart: _pickStartDate,
          onPickEnd: _pickEndDate,
          onGenerate: _generate,
        ),
        const SizedBox(height: 18),
        _ReportHeader(
          title: _type.title,
          startDate: _startDate,
          endDate: _endDate,
          generatedAt: _generatedAt,
        ),
        const SizedBox(height: 14),
        if (_type == OperationalReportType.dailySummary)
          _SummaryReport(
            incidents: _incidents,
            tasks: _tasks,
            movements: _movements,
            cargoCount: _cargoIds.length,
          )
        else
          _DetailReport(
            incidents: _incidents,
            tasks: _tasks,
            movements: _movements,
          ),
        const SizedBox(height: 12),
        const _SchemaNotice(),
      ],
    ),
  );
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
  });

  final OperationalReportType type;
  final DateTime startDate;
  final DateTime endDate;
  final ValueChanged<OperationalReportType> onTypeChanged;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;
  final VoidCallback onGenerate;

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
            'Choose a preliminary report design and reporting period.',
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
                onPressed: onGenerate,
                icon: const Icon(Icons.auto_graph_rounded),
                label: const Text('Generate report'),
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

class _SummaryReport extends StatelessWidget {
  const _SummaryReport({
    required this.incidents,
    required this.tasks,
    required this.movements,
    required this.cargoCount,
  });

  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<CargoMovement> movements;
  final int cargoCount;

  @override
  Widget build(BuildContext context) {
    final activities = buildActivities(incidents, tasks, movements);
    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 980 ? 4 : 2;
            final width =
                (constraints.maxWidth - ((columns - 1) * 12)) / columns;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ReportMetric(
                  width: width,
                  label: 'Cargo involved',
                  value: '$cargoCount',
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFF397BC5),
                ),
                _ReportMetric(
                  width: width,
                  label: 'Total tasks',
                  value: '${tasks.length}',
                  icon: Icons.task_alt_outlined,
                  color: const Color(0xFF0B8D83),
                ),
                _ReportMetric(
                  width: width,
                  label: 'Total incidents',
                  value: '${incidents.length}',
                  icon: Icons.warning_amber_rounded,
                  color: const Color(0xFFF09A36),
                ),
                _ReportMetric(
                  width: width,
                  label: 'Cargo movements',
                  value: '${movements.length}',
                  icon: Icons.directions_boat_outlined,
                  color: const Color(0xFFAA5B8D),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final cards = [
              _StatusSummary(
                title: 'Cargo movement summary',
                values: {
                  for (final type in CargoMovementType.values)
                    type.label: movements
                        .where((item) => item.type == type)
                        .length,
                },
                colors: CargoMovementType.values
                    .map((item) => item.color)
                    .toList(),
              ),
              _StatusSummary(
                title: 'Task status summary',
                values: {
                  for (final status in TaskStatus.values)
                    status.label: tasks
                        .where((item) => item.currentStatus == status)
                        .length,
                },
                colors: TaskStatus.values.map((item) => item.color).toList(),
              ),
              _StatusSummary(
                title: 'Incident status summary',
                values: {
                  for (final status in IncidentStatus.values)
                    status.label: incidents
                        .where((item) => item.currentStatus == status)
                        .length,
                },
                colors: IncidentStatus.values
                    .map((item) => item.color)
                    .toList(),
              ),
            ];
            if (constraints.maxWidth < 900) {
              return Column(
                children: cards
                    .map(
                      (card) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: card,
                      ),
                    )
                    .toList(),
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:
                  cards
                      .expand(
                        (card) => [
                          Expanded(child: card),
                          const SizedBox(width: 12),
                        ],
                      )
                      .toList()
                    ..removeLast(),
            );
          },
        ),
        const SizedBox(height: 14),
        SectionCard(
          title: 'Recent operational activities',
          subtitle: 'Cargo movement, task and incident records in the period',
          child: activities.isEmpty
              ? const SizedBox(
                  height: 130,
                  child: EmptyState(
                    icon: Icons.event_busy_outlined,
                    title: 'No activity in this period',
                    message: 'Choose another date range and generate again.',
                  ),
                )
              : HorizontalTable(
                  table: activityTable(activities.take(10).toList()),
                ),
        ),
      ],
    );
  }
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
                  width: 18,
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

class _DetailReport extends StatelessWidget {
  const _DetailReport({
    required this.incidents,
    required this.tasks,
    required this.movements,
  });

  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<CargoMovement> movements;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SectionCard(
        title: 'Cargo movement activities',
        subtitle: 'Onloading and unloading labels created in the period',
        child: HorizontalTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('DATE / TIME')),
              DataColumn(label: Text('MOVEMENT')),
              DataColumn(label: Text('VESSEL')),
              DataColumn(label: Text('SHIPPING LABEL')),
              DataColumn(label: Text('CARGO ITEMS')),
              DataColumn(label: Text('REMARKS')),
            ],
            rows: movements
                .map(
                  (item) => DataRow(
                    cells: [
                      DataCell(Text(formatDateTime(item.createdAt))),
                      DataCell(
                        StatusChip(
                          label: item.type.label,
                          color: item.type.color,
                        ),
                      ),
                      DataCell(Text(item.vesselName)),
                      DataCell(Text('SHP-${item.shippingLabelId}')),
                      DataCell(
                        Text(
                          item.items.map((cargo) => cargo.cargoName).join(', '),
                        ),
                      ),
                      DataCell(Text(item.remarks ?? '—')),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ),
      const SizedBox(height: 14),
      SectionCard(
        title: 'Task activities',
        subtitle: 'Individual task records and current status',
        child: HorizontalTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('CREATED AT')),
              DataColumn(label: Text('TASK')),
              DataColumn(label: Text('ASSIGNEE')),
              DataColumn(label: Text('DUE')),
              DataColumn(label: Text('CURRENT STATUS')),
            ],
            rows: tasks
                .map(
                  (item) => DataRow(
                    cells: [
                      DataCell(Text(formatDateTime(item.createdAt))),
                      DataCell(Text('TSK-${item.id} · ${item.name}')),
                      DataCell(Text(item.assigneeName)),
                      DataCell(Text(formatDateTime(item.endAt))),
                      DataCell(
                        StatusChip(
                          label: item.currentStatus.label,
                          color: item.currentStatus.color,
                        ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ),
      const SizedBox(height: 14),
      SectionCard(
        title: 'Incident activities',
        subtitle: 'Individual incident records and current status',
        child: HorizontalTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('REPORTED AT')),
              DataColumn(label: Text('INCIDENT')),
              DataColumn(label: Text('LOCATION')),
              DataColumn(label: Text('REPORTED BY')),
              DataColumn(label: Text('CURRENT STATUS')),
            ],
            rows: incidents
                .map(
                  (item) => DataRow(
                    cells: [
                      DataCell(Text(formatDateTime(item.createdAt))),
                      DataCell(
                        SizedBox(
                          width: 260,
                          child: Text('INC-${item.id} · ${item.description}'),
                        ),
                      ),
                      DataCell(Text(item.location)),
                      DataCell(Text(item.createdByName)),
                      DataCell(
                        StatusChip(
                          label: item.currentStatus.label,
                          color: item.currentStatus.color,
                        ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ),
    ],
  );
}

class _SchemaNotice extends StatelessWidget {
  const _SchemaNotice();

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF8E9),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFF0DEB4)),
    ),
    child: const Text(
      'Mock report preview only. Cargo period totals are derived from onloading/unloading records because cargos has no created_at field. PDF/CSV export and backend persistence are not connected.',
      style: TextStyle(color: Color(0xFF735B2C), fontSize: 11),
    ),
  );
}

class OperationalActivity {
  const OperationalActivity({
    required this.time,
    required this.activity,
    required this.reference,
    required this.category,
    required this.performedBy,
  });

  final DateTime time;
  final String activity;
  final String reference;
  final String category;
  final String performedBy;
}

List<OperationalActivity> buildActivities(
  List<Incident> incidents,
  List<PortTask> tasks,
  List<CargoMovement> movements,
) {
  final result = <OperationalActivity>[
    ...incidents.map(
      (item) => OperationalActivity(
        time: item.createdAt,
        activity: 'Incident reported at ${item.location}',
        reference: 'INC-${item.id}',
        category: 'Incident',
        performedBy: item.createdByName,
      ),
    ),
    ...tasks.map(
      (item) => OperationalActivity(
        time: item.createdAt,
        activity: 'Task created: ${item.name}',
        reference: 'TSK-${item.id}',
        category: 'Task',
        performedBy: item.createdByName,
      ),
    ),
    ...movements.map(
      (item) => OperationalActivity(
        time: item.createdAt,
        activity: '${item.type.label} record for ${item.vesselName}',
        reference:
            '${item.type == CargoMovementType.onloading ? 'ONL' : 'UNL'}-${item.id}',
        category: 'Cargo',
        performedBy: 'Not stored',
      ),
    ),
  ];
  result.sort((a, b) => b.time.compareTo(a.time));
  return result;
}

DataTable activityTable(List<OperationalActivity> activities) => DataTable(
  columns: const [
    DataColumn(label: Text('DATE / TIME')),
    DataColumn(label: Text('ACTIVITY')),
    DataColumn(label: Text('REFERENCE')),
    DataColumn(label: Text('CATEGORY')),
    DataColumn(label: Text('PERFORMED BY')),
  ],
  rows: activities
      .map(
        (item) => DataRow(
          cells: [
            DataCell(Text(formatDateTime(item.time))),
            DataCell(SizedBox(width: 260, child: Text(item.activity))),
            DataCell(Text(item.reference)),
            DataCell(Text(item.category)),
            DataCell(Text(item.performedBy)),
          ],
        ),
      )
      .toList(),
);

String formatDate(DateTime value) {
  final day = value.day.toString().padLeft(2, '0');
  final month = value.month.toString().padLeft(2, '0');
  return '$day/$month/${value.year}';
}
