import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../models.dart';
import '../../api/harbour_api.dart';
import '../incident_details_dialog.dart';
import 'common.dart';

class IncidentPage extends StatefulWidget {
  const IncidentPage({
    super.key,
    required this.incidents,
    required this.onCreate,
    required this.onEdit,
    required this.onAddLog,
    required this.onViewFile,
    this.gateway,
    this.loading = false,
    this.errorMessage,
    this.onRefresh,
  });

  final IncidentGateway? gateway;
  final List<Incident> incidents;
  final Future<void> Function(Incident) onCreate;
  final Future<void> Function(IncidentEdit) onEdit;
  final Future<void> Function(Incident, IncidentLog) onAddLog;
  final Future<Uint8List> Function(int fileId) onViewFile;
  final bool loading;
  final String? errorMessage;
  final Future<void> Function()? onRefresh;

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
    await showDialog<Incident>(
      context: context,
      barrierDismissible: false,
      builder: (_) =>
          _IncidentForm(nextId: maxId + 1, onSubmit: widget.onCreate),
    );
  }

  Future<void> _appendLog(Incident incident) async {
    final maxId = widget.incidents
        .expand((item) => item.logs)
        .fold<int>(0, (max, log) => log.id > max ? log.id : max);
    await showDialog<IncidentLog>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _IncidentLogForm(
        incident: incident,
        nextId: maxId + 1,
        onSubmit: (log) => widget.onAddLog(incident, log),
      ),
    );
  }

  Future<void> _edit(Incident incident) async {
    await showDialog<IncidentEdit>(
      context: context,
      barrierDismissible: false,
      builder: (_) =>
          _IncidentEditForm(incident: incident, onSubmit: widget.onEdit),
    );
  }

  void _details(Incident incident) => showDialog<void>(
    context: context,
    builder: (_) => IncidentDetailsDialog(
      gateway: widget.gateway,
      onChanged: widget.onRefresh,
      incident: incident,
      onEdit: (current) => _edit(current),
      onAppendLog: (current) => _appendLog(current),
      onViewFile: widget.onViewFile,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        if (widget.loading) const LinearProgressIndicator(minHeight: 3),
        if (widget.errorMessage case final String message) ...[
          MaterialBanner(
            content: Text(message),
            leading: const Icon(Icons.cloud_off_outlined),
            actions: [
              TextButton(
                onPressed: widget.loading ? null : widget.onRefresh,
                child: const Text('Retry'),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        SectionCard(
          title: 'Incident records',
          subtitle:
              '${items.length} incidents · Review reports, status and evidence',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) => Wrap(
                  alignment: WrapAlignment.start,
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
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Refresh incidents',
                      onPressed: widget.loading ? null : widget.onRefresh,
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Divider(),
              items.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(32),
                      child: EmptyState(
                        icon: Icons.search_off,
                        title: 'No incidents found',
                        message: 'Try another search or status filter.',
                      ),
                    )
                  : HorizontalTable(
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
                                onSelectChanged: (_) => _details(incident),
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
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  DataCell(Text(incident.location)),
                                  DataCell(Text(incident.createdByName)),
                                  DataCell(
                                    Text(formatDateTime(incident.createdAt)),
                                  ),
                                  DataCell(
                                    StatusChip(
                                      label: incident.currentStatus.label,
                                      color: incident.currentStatus.color,
                                    ),
                                  ),
                                  DataCell(
                                    Text('${incident.evidenceCount} image(s)'),
                                  ),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          tooltip: 'Edit incident',
                                          onPressed: () => _edit(incident),
                                          icon: const Icon(Icons.edit_outlined),
                                        ),
                                        IconButton(
                                          tooltip: 'Append status log',
                                          onPressed: () => _appendLog(incident),
                                          icon: const Icon(
                                            Icons.edit_note_rounded,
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
            ],
          ),
        ),
      ],
    );
  }
}

class _IncidentForm extends StatefulWidget {
  const _IncidentForm({required this.onSubmit, required this.nextId});
  final int nextId;

  final Future<void> Function(Incident) onSubmit;

  @override
  State<_IncidentForm> createState() => _IncidentFormState();
}

class _IncidentFormState extends State<_IncidentForm> {
  bool _saving = false;
  String? _submitError;

  final _form = GlobalKey<FormState>();
  final _description = TextEditingController();
  final _portId = TextEditingController(text: '1');
  final _specificLocationId = TextEditingController();
  String _locationType = 'Port only';

  @override
  void dispose() {
    _description.dispose();
    _portId.dispose();
    _specificLocationId.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) return;
    final now = DateTime.now();
    final portId = int.parse(_portId.text);
    final specificId = _locationType == 'Port only'
        ? null
        : int.parse(_specificLocationId.text);
    await _persist(
      Incident(
        id: widget.nextId,
        description: _description.text.trim(),
        berthId: _locationType == 'Berth' ? specificId : null,
        berthName: _locationType == 'Berth' ? 'Berth #$specificId' : null,
        wharfId: _locationType == 'Wharf' ? specificId : null,
        wharfName: _locationType == 'Wharf' ? 'Wharf #$specificId' : null,
        terminalId: _locationType == 'Terminal' ? specificId : null,
        terminalName: _locationType == 'Terminal'
            ? 'Terminal #$specificId'
            : null,
        portId: portId,
        portName: 'Port #$portId',
        createdBy: 0,
        createdByName: 'Current user',
        createdAt: now,
        logs: [
          IncidentLog(
            id: 9000 + widget.nextId,
            status: IncidentStatus.open,
            description: 'Incident reported',
            createdAt: now,
          ),
        ],
      ),
    );
  }

  Future<void> _persist(Incident value) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _submitError = null;
    });
    try {
      await widget.onSubmit(value);
      if (mounted) Navigator.pop(context, value);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _submitError = HarbourApiException.from(error).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AbsorbPointer(
      absorbing: _saving,
      child: AlertDialog(
        title: const Text('Report incident'),
        content: SizedBox(
          width: 480,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_saving) const LinearProgressIndicator(),
                if (_submitError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      _submitError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),

                TextFormField(
                  controller: _description,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Description is required.'
                      : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _portId,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Port ID'),
                  validator: _positiveId,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _locationType,
                  decoration: const InputDecoration(
                    labelText: 'Specific location (optional)',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Port only',
                      child: Text('Port only'),
                    ),
                    DropdownMenuItem(value: 'Berth', child: Text('Berth')),
                    DropdownMenuItem(value: 'Wharf', child: Text('Wharf')),
                    DropdownMenuItem(
                      value: 'Terminal',
                      child: Text('Terminal'),
                    ),
                  ],
                  onChanged: (value) => setState(() => _locationType = value!),
                ),
                if (_locationType != 'Port only') ...[
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _specificLocationId,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: '$_locationType ID'),
                    validator: _positiveId,
                  ),
                ],
                const SizedBox(height: 12),
                const Text(
                  'Photo evidence can be attached after the Files API is connected. No fake file ID will be sent to the server.',
                  style: TextStyle(color: Color(0xFF758391), fontSize: 11),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: const Text('Submit incident'),
          ),
        ],
      ),
    ),
  );
}

class _IncidentEditForm extends StatefulWidget {
  const _IncidentEditForm({required this.onSubmit, required this.incident});

  final Incident incident;

  final Future<void> Function(IncidentEdit) onSubmit;

  @override
  State<_IncidentEditForm> createState() => _IncidentEditFormState();
}

class _IncidentEditFormState extends State<_IncidentEditForm> {
  bool _saving = false;
  String? _submitError;

  final _form = GlobalKey<FormState>();
  late final TextEditingController _description;
  late final TextEditingController _portId;
  late final TextEditingController _specificLocationId;
  late IncidentLocationType _locationType;

  @override
  void initState() {
    super.initState();
    final incident = widget.incident;
    _description = TextEditingController(text: incident.description);
    _portId = TextEditingController(text: incident.portId.toString());
    if (incident.berthId case final int id) {
      _locationType = IncidentLocationType.berth;
      _specificLocationId = TextEditingController(text: id.toString());
    } else if (incident.wharfId case final int id) {
      _locationType = IncidentLocationType.wharf;
      _specificLocationId = TextEditingController(text: id.toString());
    } else if (incident.terminalId case final int id) {
      _locationType = IncidentLocationType.terminal;
      _specificLocationId = TextEditingController(text: id.toString());
    } else {
      _locationType = IncidentLocationType.portOnly;
      _specificLocationId = TextEditingController();
    }
  }

  @override
  void dispose() {
    _description.dispose();
    _portId.dispose();
    _specificLocationId.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) return;
    await _persist(
      IncidentEdit(
        incidentId: widget.incident.id,
        description: _description.text.trim(),
        portId: int.parse(_portId.text),
        locationType: _locationType,
        specificLocationId: _locationType == IncidentLocationType.portOnly
            ? null
            : int.parse(_specificLocationId.text),
      ),
    );
  }

  Future<void> _persist(IncidentEdit value) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _submitError = null;
    });
    try {
      await widget.onSubmit(value);
      if (mounted) Navigator.pop(context, value);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _submitError = HarbourApiException.from(error).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AbsorbPointer(
      absorbing: _saving,
      child: AlertDialog(
        title: Text('Edit incident · INC-${widget.incident.id}'),
        content: SizedBox(
          width: 480,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_saving) const LinearProgressIndicator(),
                if (_submitError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      _submitError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),

                TextFormField(
                  controller: _description,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Description is required.'
                      : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _portId,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Port ID'),
                  validator: _positiveId,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<IncidentLocationType>(
                  initialValue: _locationType,
                  decoration: const InputDecoration(labelText: 'Location type'),
                  items: IncidentLocationType.values
                      .map(
                        (type) => DropdownMenuItem(
                          value: type,
                          child: Text(type.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => _locationType = value!),
                ),
                if (_locationType != IncidentLocationType.portOnly) ...[
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _specificLocationId,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: '${_locationType.label} ID',
                    ),
                    validator: _positiveId,
                  ),
                ],
                const SizedBox(height: 12),
                const Text(
                  'Choose Port only to clear the current berth, wharf or terminal. The server will verify that the selected location belongs to the Port.',
                  style: TextStyle(color: Color(0xFF758391), fontSize: 11),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: const Text('Save changes'),
          ),
        ],
      ),
    ),
  );
}

class _IncidentLogForm extends StatefulWidget {
  const _IncidentLogForm({
    required this.onSubmit,
    required this.incident,
    required this.nextId,
  });
  final Incident incident;
  final int nextId;

  final Future<void> Function(IncidentLog) onSubmit;

  @override
  State<_IncidentLogForm> createState() => _IncidentLogFormState();
}

class _IncidentLogFormState extends State<_IncidentLogForm> {
  bool _saving = false;
  String? _submitError;

  final _form = GlobalKey<FormState>();
  final _description = TextEditingController();
  final _remarks = TextEditingController();
  late IncidentStatus _status = widget.incident.currentStatus;

  @override
  void dispose() {
    _description.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) return;
    await _persist(
      IncidentLog(
        id: widget.nextId,
        status: _status,
        description: _description.text.trim(),
        remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> _persist(IncidentLog value) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _submitError = null;
    });
    try {
      await widget.onSubmit(value);
      if (mounted) Navigator.pop(context, value);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _submitError = HarbourApiException.from(error).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AbsorbPointer(
      absorbing: _saving,
      child: AlertDialog(
        title: Text('Append log · INC-${widget.incident.id}'),
        content: SizedBox(
          width: 480,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_saving) const LinearProgressIndicator(),
                if (_submitError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      _submitError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),

                DropdownButtonFormField<IncidentStatus>(
                  initialValue: _status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: IncidentStatus.values
                      .map(
                        (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => _status = value!),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _description,
                  decoration: const InputDecoration(
                    labelText: 'Log description',
                  ),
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
                const SizedBox(height: 12),
                const Text(
                  'Evidence is not included until the Files API can supply a real file ID.',
                  style: TextStyle(color: Color(0xFF758391), fontSize: 11),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: const Text('Append log'),
          ),
        ],
      ),
    ),
  );
}

String? _positiveId(String? value) {
  final id = int.tryParse(value ?? '');
  return id == null || id <= 0 ? 'Enter a positive numeric ID.' : null;
}
