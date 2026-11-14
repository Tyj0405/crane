import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

class IncidentPage extends StatefulWidget {
  const IncidentPage({
    super.key,
    required this.incidents,
    required this.onCreate,
    required this.onEdit,
    required this.onAddLog,
    required this.onViewFile,
    this.loading = false,
    this.errorMessage,
    this.onRefresh,
  });

  final List<Incident> incidents;
  final ValueChanged<Incident> onCreate;
  final ValueChanged<IncidentEdit> onEdit;
  final void Function(Incident, IncidentLog) onAddLog;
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

  Future<void> _edit(Incident incident) async {
    final value = await showDialog<IncidentEdit>(
      context: context,
      builder: (_) => _IncidentEditForm(incident: incident),
    );
    if (value != null) widget.onEdit(value);
  }

  void _details(Incident incident) => showDialog<void>(
    context: context,
    builder: (_) => _IncidentDetails(
      incident: incident,
      onEdit: () {
        Navigator.pop(context);
        _edit(incident);
      },
      onAppendLog: () {
        Navigator.pop(context);
        _appendLog(incident);
      },
      onViewFile: widget.onViewFile,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Column(
      children: [
        if (widget.loading) const LinearProgressIndicator(minHeight: 3),
        if (widget.errorMessage case final String message)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            child: Center(
              child: SizedBox(
                width: 1280,
                child: MaterialBanner(
                  content: Text(message),
                  leading: const Icon(Icons.cloud_off_outlined),
                  actions: [
                    TextButton(
                      onPressed: widget.loading ? null : widget.onRefresh,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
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
                                                  '${incident.evidenceCount} image(s)',
                                                ),
                                              ),
                                              DataCell(
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    IconButton(
                                                      tooltip: 'Edit incident',
                                                      onPressed: () =>
                                                          _edit(incident),
                                                      icon: const Icon(
                                                        Icons.edit_outlined,
                                                      ),
                                                    ),
                                                    IconButton(
                                                      tooltip:
                                                          'Append status log',
                                                      onPressed: () =>
                                                          _appendLog(incident),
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

  void _save() {
    if (!_form.currentState!.validate()) return;
    final now = DateTime.now();
    final portId = int.parse(_portId.text);
    final specificId = _locationType == 'Port only'
        ? null
        : int.parse(_specificLocationId.text);
    Navigator.pop(
      context,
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
                DropdownMenuItem(value: 'Port only', child: Text('Port only')),
                DropdownMenuItem(value: 'Berth', child: Text('Berth')),
                DropdownMenuItem(value: 'Wharf', child: Text('Wharf')),
                DropdownMenuItem(value: 'Terminal', child: Text('Terminal')),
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
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Submit incident')),
    ],
  );
}

class _IncidentEditForm extends StatefulWidget {
  const _IncidentEditForm({required this.incident});

  final Incident incident;

  @override
  State<_IncidentEditForm> createState() => _IncidentEditFormState();
}

class _IncidentEditFormState extends State<_IncidentEditForm> {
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

  void _save() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(
      context,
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

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text('Edit incident · INC-${widget.incident.id}'),
    content: SizedBox(
      width: 480,
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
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
                    (type) =>
                        DropdownMenuItem(value: type, child: Text(type.label)),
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
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Save changes')),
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
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Append log')),
    ],
  );
}

class _IncidentDetails extends StatefulWidget {
  const _IncidentDetails({
    required this.incident,
    required this.onEdit,
    required this.onAppendLog,
    required this.onViewFile,
  });
  final Incident incident;
  final VoidCallback onEdit;
  final VoidCallback onAppendLog;
  final Future<Uint8List> Function(int fileId) onViewFile;

  @override
  State<_IncidentDetails> createState() => _IncidentDetailsState();
}

class _IncidentDetailsState extends State<_IncidentDetails> {
  final Map<int, Uint8List> _fileContent = {};
  int? _expandedFileId;
  int? _loadingFileId;
  int? _errorFileId;
  String? _fileError;

  Future<void> _toggleImage(RecordImage image) async {
    final fileId = image.file.id;
    if (_expandedFileId == fileId) {
      setState(() => _expandedFileId = null);
      return;
    }

    setState(() {
      _expandedFileId = fileId;
      _errorFileId = null;
      _fileError = null;
    });
    if (_fileContent.containsKey(fileId)) return;

    setState(() => _loadingFileId = fileId);
    try {
      final bytes = await widget.onViewFile(fileId);
      if (!mounted) return;
      _fileContent[fileId] = bytes;
      if (_expandedFileId == fileId) {
        setState(() => _loadingFileId = null);
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loadingFileId = null;
        _errorFileId = fileId;
        _fileError = error.toString();
      });
    }
  }

  Widget _attachments(IncidentLog log) {
    RecordImage? expandedImage;
    for (final image in log.images) {
      if (image.file.id == _expandedFileId) {
        expandedImage = image;
        break;
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 0, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: log.images.map((image) {
              final selected = image.file.id == _expandedFileId;
              return Tooltip(
                message: selected
                    ? 'Hide attached image'
                    : 'View attached image',
                child: ActionChip(
                  avatar: Icon(
                    selected ? Icons.expand_less_rounded : Icons.image_outlined,
                    size: 17,
                  ),
                  label: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Text(
                      'File #${image.file.id} · ${image.file.filename} · ${image.file.sizeKb} KB',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  onPressed: () => _toggleImage(image),
                ),
              );
            }).toList(),
          ),
          if (expandedImage != null) ...[
            const SizedBox(height: 10),
            _imagePreview(expandedImage),
          ],
        ],
      ),
    );
  }

  Widget _imagePreview(RecordImage image) {
    final fileId = image.file.id;
    if (_loadingFileId == fileId && !_fileContent.containsKey(fileId)) {
      return const SizedBox(
        height: 110,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_errorFileId == fileId) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1F0),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          _fileError ?? 'Unable to load File #$fileId.',
          style: const TextStyle(color: Color(0xFFB42318)),
        ),
      );
    }

    final bytes = _fileContent[fileId];
    if (bytes == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8FA),
        border: Border.all(color: const Color(0xFFD7E0E5)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'File reference #$fileId',
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 380),
              child: Image.memory(
                bytes,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const SizedBox(
                  height: 100,
                  child: Center(child: Text('Unable to decode this image.')),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final incident = widget.incident;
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
                    if (log.images.isNotEmpty) _attachments(log),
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
        OutlinedButton.icon(
          onPressed: widget.onEdit,
          icon: const Icon(Icons.edit_outlined),
          label: const Text('Edit incident'),
        ),
        FilledButton.icon(
          onPressed: widget.onAppendLog,
          icon: const Icon(Icons.add_comment_outlined),
          label: const Text('Append log'),
        ),
      ],
    );
  }
}

String? _positiveId(String? value) {
  final id = int.tryParse(value ?? '');
  return id == null || id <= 0 ? 'Enter a positive numeric ID.' : null;
}
