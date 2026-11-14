import 'package:flutter/material.dart';

import '../models.dart';
import 'mobile_common.dart';

class MobileIncidentsPage extends StatefulWidget {
  const MobileIncidentsPage({
    super.key,
    required this.staffId,
    required this.incidents,
    required this.onCreate,
    required this.onAddLog,
  });

  final int staffId;
  final List<Incident> incidents;
  final ValueChanged<Incident> onCreate;
  final void Function(Incident, IncidentLog) onAddLog;

  @override
  State<MobileIncidentsPage> createState() => _MobileIncidentsPageState();
}

class _MobileIncidentsPageState extends State<MobileIncidentsPage> {
  List<Incident> get _incidents {
    // Visibility is enforced by the backend using the authenticated user.
    final result = [...widget.incidents];
    return result..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> _report() async {
    final maxId = widget.incidents.fold<int>(
      0,
      (max, item) => item.id > max ? item.id : max,
    );
    final incident = await showModalBottomSheet<Incident>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ReportIncidentSheet(nextId: maxId + 1),
    );
    if (incident == null) return;
    widget.onCreate(incident);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Incident submission sent to Harbour.')),
    );
  }

  Future<void> _update(Incident incident) async {
    final maxId = widget.incidents
        .expand((item) => item.logs)
        .fold<int>(0, (max, log) => log.id > max ? log.id : max);
    final log = await showModalBottomSheet<IncidentLog>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) =>
          _IncidentStatusSheet(incident: incident, nextId: maxId + 1),
    );
    if (log != null) widget.onAddLog(incident, log);
  }

  Future<void> _details(Incident incident) async {
    final update = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _IncidentDetailsSheet(incident: incident),
    );
    if (update == true && mounted) _update(incident);
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            key: const ValueKey('mobile-report-incident'),
            onPressed: _report,
            icon: const Icon(Icons.add_alert_outlined),
            label: const Text('Submit incident report'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ),
      ),
      Expanded(
        child: _incidents.isEmpty
            ? const Center(child: Text('You have not submitted any incidents.'))
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 7, 16, 20),
                itemCount: _incidents.length,
                separatorBuilder: (_, _) => const SizedBox(height: 11),
                itemBuilder: (context, index) {
                  final incident = _incidents[index];
                  return Card(
                    child: InkWell(
                      onTap: () => _details(incident),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'INC-${incident.id}',
                                    style: const TextStyle(
                                      color: Color(0xFF0B737A),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                MobileStatusPill(
                                  label: incident.currentStatus.label,
                                  color: incident.currentStatus.color,
                                ),
                              ],
                            ),
                            const SizedBox(height: 7),
                            Text(
                              incident.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 11),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 15,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    incident.location,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                                Text(
                                  formatDateTime(incident.createdAt),
                                  style: const TextStyle(
                                    color: Color(0xFF7D8B96),
                                    fontSize: 9,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Latest: ${incident.currentLog.description}',
                              style: const TextStyle(
                                color: Color(0xFF6A7B87),
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    ],
  );
}

class _ReportIncidentSheet extends StatefulWidget {
  const _ReportIncidentSheet({required this.nextId});
  final int nextId;

  @override
  State<_ReportIncidentSheet> createState() => _ReportIncidentSheetState();
}

class _ReportIncidentSheetState extends State<_ReportIncidentSheet> {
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

  void _submit() {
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
            description: 'Incident submitted by port staff.',
            createdAt: now,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      18,
      0,
      18,
      MediaQuery.viewInsetsOf(context).bottom + 20,
    ),
    child: SingleChildScrollView(
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Submit incident report',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 5),
            const Text(
              'Report an operational issue from the field.',
              style: TextStyle(color: Color(0xFF6F7F8B), fontSize: 11),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _portId,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Port ID'),
              validator: _positiveId,
            ),
            const SizedBox(height: 12),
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
              const SizedBox(height: 12),
              TextFormField(
                controller: _specificLocationId,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: '$_locationType ID'),
                validator: _positiveId,
              ),
            ],
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Incident description',
                alignLabelWithHint: true,
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Incident description is required.'
                  : null,
            ),
            const SizedBox(height: 12),
            const MobileMockNotice(
              message:
                  'A submitted incident starts in Open status. Evidence upload stays disabled until the Files API can provide a real file ID.',
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.send_rounded),
                label: const Text('Submit incident report'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _IncidentDetailsSheet extends StatelessWidget {
  const _IncidentDetailsSheet({required this.incident});
  final Incident incident;

  @override
  Widget build(BuildContext context) {
    final logs = [...incident.logs]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'INC-${incident.id}',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                MobileStatusPill(
                  label: incident.currentStatus.label,
                  color: incident.currentStatus.color,
                ),
              ],
            ),
            const SizedBox(height: 7),
            Text(incident.description),
            const SizedBox(height: 5),
            Text(
              '${incident.location} · ${formatDateTime(incident.createdAt)}',
              style: const TextStyle(color: Color(0xFF74838F), fontSize: 10),
            ),
            const SizedBox(height: 18),
            const Text(
              'Status history',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 9),
            ...logs.map(
              (log) => Container(
                margin: const EdgeInsets.only(bottom: 9),
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F8FA),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: log.status.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            log.status.label,
                            style: TextStyle(
                              color: log.status.color,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            log.description,
                            style: const TextStyle(fontSize: 10),
                          ),
                          Text(
                            formatDateTime(log.createdAt),
                            style: const TextStyle(
                              color: Color(0xFF7E8C97),
                              fontSize: 8,
                            ),
                          ),
                          if (log.images.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            ...log.images.map(
                              (image) => Row(
                                children: [
                                  const Icon(
                                    Icons.image_outlined,
                                    size: 14,
                                    color: Color(0xFF0B737A),
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      image.file.filename,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Color(0xFF0B737A),
                                        fontSize: 8,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 7),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(context, true),
                icon: const Icon(Icons.update_rounded),
                label: const Text('Update incident status'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IncidentStatusSheet extends StatefulWidget {
  const _IncidentStatusSheet({required this.incident, required this.nextId});
  final Incident incident;
  final int nextId;

  @override
  State<_IncidentStatusSheet> createState() => _IncidentStatusSheetState();
}

class _IncidentStatusSheetState extends State<_IncidentStatusSheet> {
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

  void _submit() {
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
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      18,
      0,
      18,
      MediaQuery.viewInsetsOf(context).bottom + 20,
    ),
    child: SingleChildScrollView(
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Update incident status',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 5),
            Text(
              'INC-${widget.incident.id} · Current: ${widget.incident.currentStatus.label}',
              style: const TextStyle(color: Color(0xFF6F7F8B), fontSize: 11),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<IncidentStatus>(
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'New status'),
              items: IncidentStatus.values
                  .map(
                    (status) => DropdownMenuItem(
                      value: status,
                      child: Text(status.label),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _status = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              decoration: const InputDecoration(
                labelText: 'Update description',
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Update description is required.'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _remarks,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Remarks (optional)',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Evidence upload is disabled until the Files API is connected.',
              style: TextStyle(color: Color(0xFF6F7F8B), fontSize: 10),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check_circle_outline_rounded),
                label: const Text('Submit status update'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

String? _positiveId(String? value) {
  final id = int.tryParse(value ?? '');
  return id == null || id <= 0 ? 'Enter a positive numeric ID.' : null;
}
