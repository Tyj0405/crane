import 'package:flutter/material.dart';
import '../control_models.dart';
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
        Text(
          widget.storage ? 'Storage facilities' : 'Ports',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        for (final record in records)
          Card(
            child: ListTile(
              title: Text(record.name),
              subtitle: Text(
                '${record.type} · ${record.identification}\n${record.locationLabel}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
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
              },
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
            for (final type in [
              'Terminal',
              'Wharf',
              'Berth',
              'Anchorage',
              'Channel',
            ]) ...[
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(
                  type,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              if (!associated.any((r) => r.type == type))
                const Text('No records.'),
              for (final r in associated.where((r) => r.type == type))
                ListTile(
                  title: Text(r.name),
                  subtitle: Text('${r.identification} · ${r.locationLabel}'),
                  trailing: IconButton(
                    tooltip: 'Edit ${r.type}',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () async {
                      await widget.onEdit(r);
                      if (mounted) setState(() {});
                    },
                  ),
                ),
            ],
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
