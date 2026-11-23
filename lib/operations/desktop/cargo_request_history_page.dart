import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../cargo_movement_details_dialog.dart';
import '../models.dart';
import 'shipping_label_details_dialog.dart';
import 'common.dart';

class CargoRequestHistoryPage extends StatefulWidget {
  const CargoRequestHistoryPage({
    super.key,
    required this.labels,
    required this.movements,
    this.loading = false,
    this.errorMessage,
    this.onRefresh,
    this.loadLabel,
    this.loadMovement,
    this.viewFile,
  });
  final List<ShippingLabel> labels;
  final List<CargoMovement> movements;
  final bool loading;
  final String? errorMessage;
  final Future<void> Function()? onRefresh;
  final Future<ShippingLabel> Function(int)? loadLabel;
  final Future<CargoMovement> Function(CargoMovement)? loadMovement;
  final Future<Uint8List> Function(int)? viewFile;

  @override
  State<CargoRequestHistoryPage> createState() =>
      _CargoRequestHistoryPageState();
}

class _CargoRequestHistoryPageState extends State<CargoRequestHistoryPage> {
  String _query = '';
  DateTimeRange? _dates;

  Future<void> _selectDates() async {
    final dates = await showDateRangePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      initialDateRange: _dates,
    );
    if (!mounted || dates == null) return;
    setState(() {
      _dates = dates;
    });
  }

  List<CargoMovement> _movements(int labelId) =>
      widget.movements
          .where((movement) => movement.shippingLabelId == labelId)
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  @override
  Widget build(BuildContext context) {
    final rows =
        widget.labels.where((label) {
          final date = label.createdAt.toLocal();
          if (_dates != null &&
              (date.isBefore(_dates!.start) ||
                  !date.isBefore(
                    DateTime(
                      _dates!.end.year,
                      _dates!.end.month,
                      _dates!.end.day + 1,
                    ),
                  ))) {
            return false;
          }
          final search = [
            'SHP-${label.id}',
            label.companyName,
            label.shippingCompanyName,
            ...label.items.map(
              (item) => 'CGO-${item.cargoId} ${item.cargoName}',
            ),
            ..._movements(label.id).map((movement) => movement.vesselName),
          ].join(' ').toLowerCase();
          return search.contains(_query.trim().toLowerCase());
        }).toList()..sort((a, b) {
          final byDate = b.createdAt.compareTo(a.createdAt);
          return byDate != 0 ? byDate : b.id.compareTo(a.id);
        });
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Cargo request history',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        const Text(
          'Review registered shipping requests, their cargo and recorded loading or unloading activities.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 360,
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'Search request, cargo, company or vessel',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) => setState(() {
                  _query = value;
                }),
              ),
            ),
            OutlinedButton.icon(
              onPressed: _selectDates,
              icon: const Icon(Icons.date_range),
              label: Text(
                _dates == null
                    ? 'Registration dates'
                    : '${_date(_dates!.start)} – ${_date(_dates!.end)}',
              ),
            ),
            if (_dates != null)
              TextButton(
                onPressed: () => setState(() {
                  _dates = null;
                }),
                child: const Text('Clear dates'),
              ),
            IconButton(
              tooltip: 'Refresh',
              onPressed: widget.loading ? null : widget.onRefresh,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        if (widget.loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: LinearProgressIndicator(),
          ),
        if (widget.errorMessage != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.errorMessage!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: widget.loading ? null : widget.onRefresh,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Text('${rows.length} request(s)'),
        if (rows.isEmpty && !widget.loading && widget.errorMessage == null)
          const Padding(
            padding: EdgeInsets.all(32),
            child: Text('No shipping requests match your search.'),
          ),
        SectionCard(
          title: 'Shipping request records',
          subtitle: 'Shipping labels and their recorded cargo operations',
          child: HorizontalTable(
            key: ValueKey('$_query-${_dates?.start}-${_dates?.end}'),
            table: DataTable(
              columns: const [
                DataColumn(label: Text('REQUEST ID')),
                DataColumn(label: Text('COMPANY')),
                DataColumn(label: Text('SHIPPING COMPANY')),
                DataColumn(label: Text('CARGO')),
                DataColumn(label: Text('REGISTERED AT')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: rows
                  .map(
                    (label) => DataRow(
                      cells: [
                        DataCell(
                          Text(
                            'SHP-${label.id}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        DataCell(Text(label.companyName)),
                        DataCell(Text(label.shippingCompanyName)),
                        DataCell(
                          Tooltip(
                            message: label.items
                                .map((i) => 'CGO-${i.cargoId} · ${i.cargoName}')
                                .join('\n'),
                            child: Text('${label.items.length} item(s)'),
                          ),
                        ),
                        DataCell(Text(formatDateTime(label.createdAt))),
                        DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextButton(
                                onPressed: () => showDialog<void>(
                                  context: context,
                                  builder: (_) => ShippingLabelDetailsDialog(
                                    label: label,
                                    loadDetails: widget.loadLabel,
                                    viewFile: widget.viewFile,
                                  ),
                                ),
                                child: const Text('View request'),
                              ),
                              TextButton(
                                onPressed: () => _showOperations(label),
                                child: Text(
                                  'Operations (${_movements(label.id).length})',
                                ),
                              ),
                            ],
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

  void _showOperations(ShippingLabel label) {
    final movements = _movements(label.id);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Recorded cargo operations · SHP-${label.id}'),
        content: SizedBox(
          width: 900,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (movements.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No loading or unloading recorded.'),
                  ),
                HorizontalTable(
                  table: DataTable(
                    showCheckboxColumn: false,
                    columns: const [
                      DataColumn(label: Text('TYPE')),
                      DataColumn(label: Text('VESSEL')),
                      DataColumn(label: Text('RECORDED AT')),
                      DataColumn(label: Text('ACTION')),
                    ],
                    rows: movements
                        .map(
                          (movement) => DataRow(
                            onSelectChanged: (_) => _showMovement(movement),
                            cells: [
                              DataCell(
                                StatusChip(
                                  label: movement.type.label,
                                  color: movement.type.color,
                                ),
                              ),
                              DataCell(Text(movement.vesselName)),
                              DataCell(
                                Text(formatDateTime(movement.createdAt)),
                              ),
                              DataCell(
                                IconButton(
                                  tooltip: 'View operation',
                                  icon: const Icon(Icons.visibility_outlined),
                                  onPressed: () => _showMovement(movement),
                                ),
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showMovement(CargoMovement movement) => showDialog<void>(
    context: context,
    builder: (_) => CargoMovementDetailsDialog(
      movement: movement,
      loadDetails: widget.loadMovement,
      viewFile: widget.viewFile,
    ),
  );

  String _date(DateTime value) => '${value.day}/${value.month}/${value.year}';
}
