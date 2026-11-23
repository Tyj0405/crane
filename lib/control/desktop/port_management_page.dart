import 'package:flutter/material.dart';
import '../control_models.dart';
import '../control_common.dart';
import '../../administration/action_dialog.dart';

/// Preview-only editor until the infrastructure service is available.
class PortManagementPage extends StatefulWidget {
  const PortManagementPage({
    super.key,
    required this.records,
    required this.onChanged,
    this.storage = false,
  });
  final List<InfrastructureRecord> records;
  final ValueChanged<List<InfrastructureRecord>> onChanged;
  final bool storage;
  @override
  State<PortManagementPage> createState() => _PortManagementPageState();
}

class _PortManagementPageState extends State<PortManagementPage> {
  late List<InfrastructureRecord> _records = widget.records;

  @override
  void didUpdateWidget(covariant PortManagementPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.records, widget.records)) {
      _records = widget.records;
    }
  }

  static const storageTypes = {'Warehouse', 'Container Yard', 'Liquid Tank'};
  Future<void> _edit(InfrastructureRecord record) async {
    final name = TextEditingController(text: record.name),
        identification = TextEditingController(text: record.identification);
    await showDialog<bool>(
      context: context,
      builder: (_) => ActionDialog(
        title: 'Edit ${record.type} · preview',
        controllers: [name, identification],
        submitLabel: 'Apply to preview',
        fields: [
          const Text('Preview only. These changes are not sent to the server.'),
          TextFormField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Name'),
            validator: requiredText,
          ),
          TextFormField(
            controller: identification,
            decoration: const InputDecoration(labelText: 'Identification'),
            validator: requiredText,
          ),
          Text('Parent / location: ${record.locationLabel}'),
        ],
        submit: () async {
          // Keep the preview hierarchy intact when a parent name changes.
          final updated = _records
              .map(
                (r) => InfrastructureRecord(
                  id: r.id,
                  type: r.type,
                  name: (r.type == record.type && r.id == record.id)
                      ? name.text
                      : r.name,
                  identification: (r.type == record.type && r.id == record.id)
                      ? identification.text
                      : r.identification,
                  locationLabel: r.locationLabel == record.name
                      ? name.text
                      : r.locationLabel,
                  currentUsage: r.currentUsage,
                  usageLimit: r.usageLimit,
                ),
              )
              .toList();
          setState(() => _records = updated);
          widget.onChanged(updated);
        },
      ),
    );
  }

  void _openRecord(InfrastructureRecord record) {
    if (widget.storage) {
      _edit(record);
    } else {
      showDialog<void>(
        context: context,
        builder: (_) => _PortDetails(
          portId: record.id,
          getRecords: () => _records,
          onEdit: _edit,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final records = _records
        .where(
          (r) =>
              widget.storage ? storageTypes.contains(r.type) : r.type == 'Port',
        )
        .toList();
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'UI preview · sample infrastructure data. Changes remain in this sign-in only; the server connection will be added later.',
            ),
          ),
        ),
        ControlSectionCard(
          title: widget.storage ? 'Storage facilities' : 'Ports',
          subtitle: '${records.length} record(s)',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (records.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No records.'),
                ),
              ControlTableWrapper(
                table: DataTable(
                  showCheckboxColumn: false,
                  columns: [
                    const DataColumn(label: Text('ID')),
                    if (widget.storage) const DataColumn(label: Text('TYPE')),
                    const DataColumn(label: Text('NAME')),
                    const DataColumn(label: Text('IDENTIFICATION')),
                    const DataColumn(label: Text('PARENT / LOCATION')),
                    if (widget.storage)
                      const DataColumn(label: Text('USAGE / CAPACITY')),
                    const DataColumn(label: Text('ACTION')),
                  ],
                  rows: records
                      .map(
                        (record) => DataRow(
                          onSelectChanged: (_) => _openRecord(record),
                          cells: [
                            DataCell(Text('${record.id}')),
                            if (widget.storage)
                              DataCell(
                                ControlStatusChip(
                                  label: record.type,
                                  color: const Color(0xFF397BC5),
                                ),
                              ),
                            DataCell(
                              Text(
                                record.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            DataCell(Text(record.identification)),
                            DataCell(Text(record.locationLabel)),
                            if (widget.storage)
                              DataCell(
                                Text(
                                  '${record.currentUsage} / ${record.usageLimit}',
                                ),
                              ),
                            DataCell(
                              IconButton(
                                tooltip: widget.storage
                                    ? 'Edit ${record.type}'
                                    : 'View port',
                                icon: Icon(
                                  widget.storage
                                      ? Icons.edit_outlined
                                      : Icons.visibility_outlined,
                                ),
                                onPressed: () => _openRecord(record),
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
      ],
    );
  }
}

class _PortDetails extends StatefulWidget {
  const _PortDetails({
    required this.portId,
    required this.getRecords,
    required this.onEdit,
  });
  final int portId;
  final List<InfrastructureRecord> Function() getRecords;
  final Future<void> Function(InfrastructureRecord) onEdit;
  @override
  State<_PortDetails> createState() => _PortDetailsState();
}

class _PortDetailsState extends State<_PortDetails> {
  @override
  Widget build(BuildContext context) {
    final records = widget.getRecords();
    final port = records.firstWhere(
      (r) => r.type == 'Port' && r.id == widget.portId,
    );
    final associated = <InfrastructureRecord>[];
    final names = {port.name};
    bool found;
    do {
      found = false;
      for (final r in records) {
        if (r.type == 'Port' ||
            _PortManagementPageState.storageTypes.contains(r.type) ||
            associated.contains(r)) {
          continue;
        }
        if (names.contains(r.locationLabel)) {
          associated.add(r);
          names.add(r.name);
          found = true;
        }
      }
    } while (found);
    return AlertDialog(
      title: Text('${port.name} · Port information'),
      content: SizedBox(
        width: 760,
        height: 500,
        child: ListView(
          children: [
            const Text(
              'UI preview — open a facility below to edit it within this port.',
            ),
            ListTile(
              title: Text(port.identification),
              subtitle: Text(port.locationLabel),
              trailing: TextButton(
                onPressed: () async {
                  await widget.onEdit(port);
                  if (mounted) setState(() {});
                },
                child: const Text('Edit port'),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Associated facilities',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            if (associated.isEmpty) const Text('No records.'),
            ControlTableWrapper(
              table: DataTable(
                showCheckboxColumn: false,
                columns: const [
                  DataColumn(label: Text('TYPE')),
                  DataColumn(label: Text('NAME')),
                  DataColumn(label: Text('IDENTIFICATION')),
                  DataColumn(label: Text('PARENT / LOCATION')),
                  DataColumn(label: Text('ACTION')),
                ],
                rows: associated
                    .map(
                      (r) => DataRow(
                        cells: [
                          DataCell(Text(r.type)),
                          DataCell(
                            Text(
                              r.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DataCell(Text(r.identification)),
                          DataCell(Text(r.locationLabel)),
                          DataCell(
                            IconButton(
                              tooltip: 'Edit ${r.type}',
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () async {
                                await widget.onEdit(r);
                                if (mounted) setState(() {});
                              },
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
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
