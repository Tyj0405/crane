import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../cargo_movement_details_dialog.dart';
import '../models.dart';
import 'shipping_label_details_dialog.dart';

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
  int _page = 0;
  static const _pageSize = 10;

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
      _page = 0;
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
    final pages = (rows.length / _pageSize).ceil().clamp(1, 1000000);
    final page = _page.clamp(0, pages - 1);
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
                  _page = 0;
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
                  _page = 0;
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
        for (final label in rows.skip(page * _pageSize).take(_pageSize))
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SHP-${label.id} · ${label.companyName}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text('Registered: ${formatDateTime(label.createdAt)}'),
                  Text('Shipping company: ${label.shippingCompanyName}'),
                  Text(
                    'Cargo: ${label.items.map((item) => 'CGO-${item.cargoId} · ${item.cargoName}').join(', ')}',
                  ),
                  TextButton.icon(
                    icon: const Icon(Icons.description_outlined),
                    label: const Text('View request'),
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => ShippingLabelDetailsDialog(
                        label: label,
                        loadDetails: widget.loadLabel,
                        viewFile: widget.viewFile,
                      ),
                    ),
                  ),
                  const Divider(),
                  const Text(
                    'Recorded cargo operations',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (_movements(label.id).isEmpty)
                    const Text('No loading or unloading recorded.'),
                  for (final movement in _movements(label.id))
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${movement.type.label} · ${movement.vesselName}',
                      ),
                      subtitle: Text(formatDateTime(movement.createdAt)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => showDialog<void>(
                        context: context,
                        builder: (_) => CargoMovementDetailsDialog(
                          movement: movement,
                          loadDetails: widget.loadMovement,
                          viewFile: widget.viewFile,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              tooltip: 'Previous page',
              onPressed: page == 0
                  ? null
                  : () => setState(() => _page = page - 1),
              icon: const Icon(Icons.chevron_left),
            ),
            Text('Page ${page + 1} of $pages'),
            IconButton(
              tooltip: 'Next page',
              onPressed: page + 1 >= pages
                  ? null
                  : () => setState(() => _page = page + 1),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }

  String _date(DateTime value) => '${value.day}/${value.month}/${value.year}';
}
