import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

class IncidentPage extends StatefulWidget {
  const IncidentPage({
    super.key,
    required this.incidents,
    required this.onCreate,
    required this.onAddLog,
  });

  final List<Incident> incidents;
  final ValueChanged<Incident> onCreate;
  final void Function(Incident, IncidentLog) onAddLog;

  @override
  State<IncidentPage> createState() => _IncidentPageState();
}

class _IncidentPageState extends State<IncidentPage> {
  String _query = '';
  IncidentStatus? _status;

  List<Incident> get _filtered {
    final query = _query.toLowerCase().trim();
    final items = widget.incidents.where((incident) {
      final statusMatch = _status == null || incident.currentStatus == _status;
      final queryMatch =
          query.isEmpty ||
          incident.description.toLowerCase().contains(query) ||
          incident.location.toLowerCase().contains(query) ||
          incident.createdByName.toLowerCase().contains(query) ||
          incident.id.toString().contains(query);
      return statusMatch && queryMatch;
    }).toList();
    return items..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> _create() async {
    final maxId = widget.incidents.fold<int>(
      0,
      (max, i) => i.id > max ? i.id : max,
    );
    final value = await showDialog<Incident>(
      context: context,
      builder: (_) => _IncidentForm(nextId: maxId + 1),
    );
    if (value != null) widget.onCreate(value);
  }

  Future<void> _appendLog(Incident incident) async {
    final maxId = widget.incidents
        .expand((item) => item.logs)
        .fold<int>(0, (max, log) => log.id > max ? log.id : max);
    final value = await showDialog<IncidentLog>(
      context: context,
      builder: (_) => _IncidentLogForm(incident: incident, nextId: maxId + 1),
    );
    if (value != null) widget.onAddLog(incident, value);
  }

  void _details(Incident incident) => showDialog<void>(
    context: context,
    builder: (_) => _IncidentDetails(
      incident: incident,
      onUpdate: () {
        Navigator.pop(context);
        _appendLog(incident);
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: SizedBox(
              width: 1280,
              child: LayoutBuilder(
                builder: (context, constraints) => Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: constraints.maxWidth < 700
                          ? constraints.maxWidth
                          : 360,
                      child: TextField(
                        onChanged: (value) => setState(() => _query = value),
                        decoration: const InputDecoration(
                          hintText: 'Search incident, location or reporter',
                          prefixIcon: Icon(Icons.search_rounded),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 190,
                      child: DropdownButtonFormField<IncidentStatus?>(
                        initialValue: _status,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.filter_list),
                        ),
                        items: [
                          const DropdownMenuItem<IncidentStatus?>(
                            value: null,
                            child: Text('All statuses'),
                          ),
                          ...IncidentStatus.values.map(
                            (status) => DropdownMenuItem(
                              value: status,
                              child: Text(status.label),
                            ),
                          ),
                        ],
                        onChanged: (value) => setState(() => _status = value),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: _create,
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Report incident'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Center(
              child: SizedBox(
                width: 1280,
                child: Card(
                  child: Column(
                    children: [
                      TableSummary(
                        count: items.length,
                        label: 'incident records',
                        note:
                            'Current status = newest incident_logs.created_at',
                      ),
                      Expanded(
                        child: items.isEmpty
                            ? const EmptyState(
                                icon: Icons.search_off,
                                title: 'No incidents found',
                                message: 'Try another search or status filter.',
                              )
                            : SingleChildScrollView(
                                child: HorizontalTable(
                                  table: DataTable(
                                    showCheckboxColumn: false,
                                    dataRowMinHeight: 58,
                                    dataRowMaxHeight: 68,
                                    columns: const [
                                      DataColumn(label: Text('INCIDENT ID')),
                                      DataColumn(label: Text('DESCRIPTION')),
                                      DataColumn(label: Text('LOCATION')),
                                      DataColumn(label: Text('REPORTED BY')),
                                      DataColumn(label: Text('CREATED AT')),
                                      DataColumn(label: Text('CURRENT STATUS')),
                                      DataColumn(label: Text('EVIDENCE')),
                                      DataColumn(label: Text('ACTION')),
                                    ],
                                    rows: items
                                        .map(
                                          (incident) => DataRow(
                                            onSelectChanged: (_) =>
                                                _details(incident),
                                            cells: [
                                              DataCell(
                                                Text(
                                                  'INC-${incident.id}',
                                                  style: const TextStyle(
                                                    color: Color(0xFF0B6E75),
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                              ),
                                              DataCell(
                                                SizedBox(
                                                  width: 230,
                                                  child: Text(
                                                    incident.description,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                              DataCell(Text(incident.location)),
                                              DataCell(
                                                Text(incident.createdByName),
                                              ),
                                              DataCell(
                                                Text(
                                                  formatDateTime(
                                                    incident.createdAt,
                                                  ),
                                                ),
                                              ),
                                              DataCell(
                                                StatusChip(
                                                  label: incident
                                                      .currentStatus
                                                      .label,
                                                  color: incident
                                                      .currentStatus
                                                      .color,
                                                ),
                                              ),
                                              DataCell(
                                                Text(
                                                  '${incident.logs.expand((log) => log.images).length} image(s)',
                                                ),
                                              ),
                                              DataCell(
                                                IconButton(
                                                  tooltip: 'Append status log',
                                                  onPressed: () =>
                                                      _appendLog(incident),
                                                  icon: const Icon(
                                                    Icons.edit_note_rounded,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _IncidentForm extends StatefulWidget {
  const _IncidentForm({required this.nextId});
  final int nextId;

  @override
  State<_IncidentForm> createState() => _IncidentFormState();
}

class _IncidentFormState extends State<_IncidentForm> {
  final _form = GlobalKey<FormState>();
  final _description = TextEditingController();
  String _location = 'Berth A1';
  bool _includeEvidence = false;

  @override
  void dispose() {
    _description.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    final now = DateTime.now();
    Navigator.pop(
      context,
      Incident(
        id: widget.nextId,
        description: _description.text.trim(),
        berthName: _location.startsWith('Berth') ? _location : null,
        wharfName: _location.startsWith('Wharf') ? _location : null,
        terminalName: _location.startsWith('Terminal') ? _location : null,
        portId: 1,
        portName: 'Port Klang',
        createdBy: 101,
        createdByName: 'Port Administrator',
        createdAt: now,
        logs: [
          IncidentLog(
            id: 9000 + widget.nextId,
            status: IncidentStatus.open,
            description: 'Incident reported',
            remarks: 'Created from local UI prototype.',
            createdAt: now,
            images: _includeEvidence
                ? [
                    RecordImage(
                      file: SchemaFile(
                        id: 20000 + widget.nextId,
                        filename: 'incident_${widget.nextId}_evidence.jpg',
                        url:
                            'mock://files/incident_${widget.nextId}_evidence.jpg',
                        sizeKb: 640,
                        mimetype: 'image/jpeg',
                        uploaderId: 101,
                      ),
                      remarks: 'Mock evidence selected in the UI.',
                    ),
                  ]
                : const [],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Report incident'),
    content: SizedBox(
      width: 480,
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MockOnlyNotice(),
            const SizedBox(height: 16),
            TextFormField(
              controller: _description,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Description'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Description is required.'
                  : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _location,
              decoration: const InputDecoration(labelText: 'Port location'),
              items: const [
                DropdownMenuItem(value: 'Berth A1', child: Text('Berth A1')),
                DropdownMenuItem(value: 'Berth B2', child: Text('Berth B2')),
                DropdownMenuItem(
                  value: 'Wharf North',
                  child: Text('Wharf North'),
                ),
                DropdownMenuItem(
                  value: 'Terminal 1',
                  child: Text('Terminal 1'),
                ),
              ],
              onChanged: (value) => setState(() => _location = value!),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _includeEvidence,
              onChanged: (value) =>
                  setState(() => _includeEvidence = value ?? false),
              title: const Text('Attach mock photo evidence'),
              subtitle: const Text(
                'Represents files + incident_log_images. No real upload is made.',
              ),
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Add locally')),
    ],
  );
}

class _IncidentLogForm extends StatefulWidget {
  const _IncidentLogForm({required this.incident, required this.nextId});
  final Incident incident;
  final int nextId;

  @override
  State<_IncidentLogForm> createState() => _IncidentLogFormState();
}

class _IncidentLogFormState extends State<_IncidentLogForm> {
  final _form = GlobalKey<FormState>();
  final _description = TextEditingController();
  final _remarks = TextEditingController();
  late IncidentStatus _status = widget.incident.currentStatus;
  bool _includeEvidence = false;

  @override
  void dispose() {
    _description.dispose();
    _remarks.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(
      context,
      IncidentLog(
        id: widget.nextId,
        status: _status,
        description: _description.text.trim(),
        remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
        createdAt: DateTime.now(),
        images: _includeEvidence
            ? [
                RecordImage(
                  file: SchemaFile(
                    id: 30000 + widget.nextId,
                    filename: 'incident_log_${widget.nextId}.jpg',
                    url: 'mock://files/incident_log_${widget.nextId}.jpg',
                    sizeKb: 720,
                    mimetype: 'image/jpeg',
                    uploaderId: 101,
                  ),
                  remarks: 'Mock status-update evidence.',
                ),
              ]
            : const [],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text('Append log · INC-${widget.incident.id}'),
    content: SizedBox(
      width: 480,
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MockOnlyNotice(),
            const SizedBox(height: 16),
            DropdownButtonFormField<IncidentStatus>(
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: IncidentStatus.values
                  .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                  .toList(),
              onChanged: (value) => setState(() => _status = value!),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _description,
              decoration: const InputDecoration(labelText: 'Log description'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Description is required.'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _remarks,
              decoration: const InputDecoration(
                labelText: 'Remarks (optional)',
              ),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _includeEvidence,
              onChanged: (value) =>
                  setState(() => _includeEvidence = value ?? false),
              title: const Text('Attach mock photo evidence'),
              subtitle: const Text('Stored through incident_log_images.'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Append log')),
    ],
  );
}

class _IncidentDetails extends StatelessWidget {
  const _IncidentDetails({required this.incident, required this.onUpdate});
  final Incident incident;
  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    final logs = [...incident.logs]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return AlertDialog(
      title: Row(
        children: [
          Expanded(child: Text('INC-${incident.id} · ${incident.location}')),
          StatusChip(
            label: incident.currentStatus.label,
            color: incident.currentStatus.color,
          ),
        ],
      ),
      content: SizedBox(
        width: 620,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(incident.description),
              const SizedBox(height: 8),
              Text(
                'Reported by ${incident.createdByName} · ${formatDateTime(incident.createdAt)}',
                style: const TextStyle(color: Color(0xFF758391), fontSize: 11),
              ),
              const SizedBox(height: 22),
              const Text(
                'Incident log history',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              ...logs.map(
                (log) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TimelineEntry(
                      color: log.status.color,
                      title: log.status.label,
                      description: log.description,
                      remarks: log.remarks,
                      time: formatDateTime(log.createdAt),
                    ),
                    if (log.images.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 0, 12),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: log.images
                              .map(
                                (image) => Chip(
                                  avatar: const Icon(
                                    Icons.image_outlined,
                                    size: 17,
                                  ),
                                  label: Text(
                                    '${image.file.filename} · ${image.file.sizeKb} KB',
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
        FilledButton.icon(
          onPressed: onUpdate,
          icon: const Icon(Icons.add_comment_outlined),
          label: const Text('Append log'),
        ),
      ],
    );
  }
}
