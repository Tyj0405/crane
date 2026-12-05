import '../../widgets/area_picker.dart';
import '../../api/harbour_api.dart' show HarbourApiException;
import '../../auth/auth_flow.dart';
import '../../api/port_api.dart';
import 'package:flutter/material.dart';

import '../control_common.dart';
import '../control_models.dart';

class ControlVesselsPage extends StatelessWidget {
  const ControlVesselsPage({
    super.key,
    required this.vessels,
    required this.entryRequests,
    required this.onVesselChanged,
    required this.onRequestStatusChanged,
  });

  final List<VesselRecord> vessels;
  final List<PortEntryRequestRecord> entryRequests;
  final ValueChanged<VesselRecord> onVesselChanged;
  final void Function(int, EntryRequestStatus) onRequestStatusChanged;

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 3,
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SchemaGapNotice(
            message:
                'The report requires port entry requests, but the supplied SQL has no port_entry_requests table. Entry requests below are mock workflow records and must not be treated as backend-backed data.',
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Card(
              child: Column(
                children: [
                  const TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    tabs: [
                      Tab(text: 'Registered vessels'),
                      Tab(text: 'Port entry requests'),
                      Tab(text: 'Traffic control board'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _RegisteredVessels(
                          vessels: vessels,
                          onChanged: onVesselChanged,
                        ),
                        _EntryRequests(
                          requests: entryRequests,
                          onStatusChanged: onRequestStatusChanged,
                        ),
                        _TrafficBoard(vessels: vessels),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class ControlRegisteredVesselsPage extends StatelessWidget {
  const ControlRegisteredVesselsPage({
    super.key,
    required this.vessels,
    required this.onVesselChanged,
    this.onCreate,
    this.onUpdate,
    this.onDelete,
    this.onRefresh,
    this.loading = false,
    this.errorMessage,
  });

  final List<VesselRecord> vessels;
  final ValueChanged<VesselRecord> onVesselChanged;
  final Future<void> Function(VesselRecord vessel)? onCreate;
  final Future<void> Function(VesselRecord vessel)? onUpdate;
  final Future<void> Function(int vesselId)? onDelete;
  final Future<void> Function()? onRefresh;
  final bool loading;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: _RegisteredVessels(
      vessels: vessels,
      onChanged: onVesselChanged,
      onCreate: onCreate,
      onUpdate: onUpdate,
      onDelete: onDelete,
      onRefresh: onRefresh,
      loading: loading,
      errorMessage: errorMessage,
    ),
  );
}

class ControlEntryRequestsPage extends StatelessWidget {
  const ControlEntryRequestsPage({
    super.key,
    required this.entryRequests,
    required this.onRequestStatusChanged,
  });

  final List<PortEntryRequestRecord> entryRequests;
  final void Function(int, EntryRequestStatus) onRequestStatusChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Column(
      children: [
        const SchemaGapNotice(
          message:
              'Port entry requests are required by Project I, but the supplied SQL has no port_entry_requests table. These are mock workflow records until that entity is added.',
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Card(
            child: _EntryRequests(
              requests: entryRequests,
              onStatusChanged: onRequestStatusChanged,
            ),
          ),
        ),
      ],
    ),
  );
}

class ControlShipLogPage extends StatelessWidget {
  const ControlShipLogPage({super.key, required this.vessels, this.onUpdate});
  final Future<void> Function(VesselRecord)? onUpdate;

  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Card(
      child: _TrafficBoard(vessels: vessels, onUpdate: onUpdate),
    ),
  );
}

class _RegisteredVessels extends StatefulWidget {
  const _RegisteredVessels({
    required this.vessels,
    required this.onChanged,
    this.onCreate,
    this.onUpdate,
    this.onDelete,
    this.onRefresh,
    this.loading = false,
    this.errorMessage,
  });

  final List<VesselRecord> vessels;
  final ValueChanged<VesselRecord> onChanged;
  final Future<void> Function(VesselRecord vessel)? onCreate;
  final Future<void> Function(VesselRecord vessel)? onUpdate;
  final Future<void> Function(int vesselId)? onDelete;
  final Future<void> Function()? onRefresh;
  final bool loading;
  final String? errorMessage;

  @override
  State<_RegisteredVessels> createState() => _RegisteredVesselsState();
}

class _RegisteredVesselsState extends State<_RegisteredVessels> {
  String _query = '';
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: SectionCard(
      title: 'Vessel records',
      subtitle: 'Manage vessel details and navigation status',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.loading) const LinearProgressIndicator(),
          if (widget.errorMessage != null)
            MaterialBanner(
              content: Text(widget.errorMessage!),
              actions: [
                TextButton(
                  onPressed: widget.onRefresh,
                  child: const Text('Retry'),
                ),
              ],
            ),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 360,
                child: TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: const InputDecoration(
                    hintText: 'Search vessel, IMO, MMSI or owner',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: widget.loading
                    ? null
                    : () async {
                        if (widget.onCreate == null) {
                          showMockAction(
                            context,
                            'Create vessel form opened for administrator.',
                          );
                          return;
                        }
                        final vessel = await _vesselEditorDialog(context);
                        if (vessel == null || !context.mounted) return;
                        await _runVesselAction(
                          context,
                          () => widget.onCreate!(vessel),
                          'Vessel registered.',
                        );
                      },
                icon: const Icon(Icons.add_rounded, size: 17),
                label: const Text('Register vessel'),
              ),
              IconButton.filledTonal(
                tooltip: 'Refresh vessels',
                onPressed: widget.loading ? null : widget.onRefresh,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          HorizontalTable(
            table: DataTable(
              columns: const [
                DataColumn(label: Text('VESSEL')),
                DataColumn(label: Text('TYPE')),
                DataColumn(label: Text('IMO / MMSI')),
                DataColumn(label: Text('OWNER')),
                DataColumn(label: Text('STATUS')),
                DataColumn(label: Text('LOCATION')),
                DataColumn(label: Text('UPDATED')),
                DataColumn(label: Text('ACTION')),
              ],
              rows: widget.vessels
                  .where(
                    (vessel) =>
                        '${vessel.name} ${vessel.callsign} ${vessel.imo} ${vessel.mmsi} ${vessel.ownerCompany}'
                            .toLowerCase()
                            .contains(_query.trim().toLowerCase()),
                  )
                  .map(
                    (vessel) => DataRow(
                      cells: [
                        DataCell(
                          Text(
                            '${vessel.name}\n${vessel.callsign}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        DataCell(Text(vessel.type)),
                        DataCell(Text('${vessel.imo}\n${vessel.mmsi}')),
                        DataCell(Text(vessel.ownerCompany)),
                        DataCell(
                          StatusChip(
                            label: vessel.status.label,
                            color: vessel.status.color,
                          ),
                        ),
                        DataCell(Text(vessel.locationLabel)),
                        DataCell(Text(formatControlDateTime(vessel.updatedAt))),
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                tooltip: 'Edit vessel',
                                onPressed: () async {
                                  final updated = await _vesselEditorDialog(
                                    context,
                                    vessel: vessel,
                                  );
                                  if (updated == null || !context.mounted) {
                                    return;
                                  }
                                  if (widget.onUpdate == null) {
                                    widget.onChanged(updated);
                                    return;
                                  }
                                  await _runVesselAction(
                                    context,
                                    () => widget.onUpdate!(updated),
                                    'Vessel updated.',
                                  );
                                },
                                icon: const Icon(Icons.edit_outlined),
                              ),
                              if (widget.onDelete != null)
                                IconButton(
                                  tooltip: 'Delete vessel',
                                  onPressed: () async {
                                    final confirmed = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Delete vessel?'),
                                        content: Text(
                                          '${vessel.name} will be removed from the active vessel list.',
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, false),
                                            child: const Text('Cancel'),
                                          ),
                                          FilledButton(
                                            onPressed: () =>
                                                Navigator.pop(context, true),
                                            child: const Text('Delete'),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (confirmed != true || !context.mounted) {
                                      return;
                                    }
                                    await _runVesselAction(
                                      context,
                                      () => widget.onDelete!(vessel.id),
                                      'Vessel deleted.',
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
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
  );
}

class _EntryRequests extends StatelessWidget {
  const _EntryRequests({required this.requests, required this.onStatusChanged});

  final List<PortEntryRequestRecord> requests;
  final void Function(int, EntryRequestStatus) onStatusChanged;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(18),
    child: HorizontalTable(
      table: DataTable(
        columns: const [
          DataColumn(label: Text('REQUEST')),
          DataColumn(label: Text('COMPANY')),
          DataColumn(label: Text('VESSEL')),
          DataColumn(label: Text('ETA')),
          DataColumn(label: Text('STATUS')),
          DataColumn(label: Text('REMARKS')),
          DataColumn(label: Text('REVIEW')),
        ],
        rows: requests
            .map(
              (request) => DataRow(
                cells: [
                  DataCell(Text('ENT-${request.id}')),
                  DataCell(Text(request.companyName)),
                  DataCell(Text(request.vesselName)),
                  DataCell(
                    Text(formatControlDateTime(request.estimatedArrival)),
                  ),
                  DataCell(
                    StatusChip(
                      label: request.status.label,
                      color: request.status.color,
                    ),
                  ),
                  DataCell(
                    SizedBox(width: 210, child: Text(request.remarks ?? '—')),
                  ),
                  DataCell(
                    request.status == EntryRequestStatus.pending
                        ? Row(
                            children: [
                              IconButton.filledTonal(
                                tooltip: 'Approve request',
                                onPressed: () => onStatusChanged(
                                  request.id,
                                  EntryRequestStatus.approved,
                                ),
                                icon: const Icon(Icons.check_rounded, size: 18),
                              ),
                              const SizedBox(width: 6),
                              IconButton.filledTonal(
                                tooltip: 'Reject request',
                                onPressed: () => onStatusChanged(
                                  request.id,
                                  EntryRequestStatus.rejected,
                                ),
                                icon: const Icon(Icons.close_rounded, size: 18),
                              ),
                            ],
                          )
                        : const Text('Reviewed'),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    ),
  );
}

class _TrafficBoard extends StatefulWidget {
  const _TrafficBoard({required this.vessels, this.onUpdate});
  final List<VesselRecord> vessels;
  final Future<void> Function(VesselRecord)? onUpdate;
  @override
  State<_TrafficBoard> createState() => _TrafficBoardState();
}

class _TrafficBoardState extends State<_TrafficBoard> {
  final Set<int> _busy = {};
  Future<void> _change(
    VesselRecord vessel,
    VesselNavigationStatus status,
  ) async {
    if (_busy.contains(vessel.id) ||
        vessel.status == status ||
        widget.onUpdate == null) {
      return;
    }
    setState(() => _busy.add(vessel.id));
    try {
      await widget.onUpdate!(vessel.copyWith(status: status));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(HarbourApiException.from(error).message),
            action: SnackBarAction(
              label: 'Retry',
              onPressed: () => _change(vessel, status),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy.remove(vessel.id));
    }
  }

  Future<void> _details(VesselRecord vessel) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(vessel.name),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('VES-${vessel.id} · ${vessel.type}'),
              const SizedBox(height: 12),
              StatusChip(
                label: vessel.status.label,
                color: vessel.status.color,
              ),
              const SizedBox(height: 12),
              Text('Owner: ${vessel.ownerCompany}'),
              Text('Location: ${vessel.locationLabel}'),
              Text('IMO: ${vessel.imo.isEmpty ? '—' : vessel.imo}'),
              Text('MMSI: ${vessel.mmsi.isEmpty ? '—' : vessel.mmsi}'),
              Text('Deadweight: ${vessel.dwt}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Vessel status board',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Text(
          widget.onUpdate == null
              ? 'Double-click a vessel to view details.'
              : 'Double-click for details. Drag a vessel to another column to update its status.',
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Docking is a preview-only value; the server supports these three states.
                for (final status in [
                  VesselNavigationStatus.underway,
                  VesselNavigationStatus.anchored,
                  VesselNavigationStatus.moored,
                ])
                  DragTarget<VesselRecord>(
                    key: ValueKey('vessel-status-${status.name}'),
                    onWillAcceptWithDetails: (d) =>
                        widget.onUpdate != null &&
                        d.data.status != status &&
                        !_busy.contains(d.data.id),
                    onAcceptWithDetails: (d) => _change(d.data, status),
                    builder: (context, candidates, rejected) => Container(
                      width: constraints.maxWidth < 800
                          ? 260
                          : (constraints.maxWidth - 28) / 3,
                      constraints: const BoxConstraints(minHeight: 220),
                      margin: const EdgeInsets.only(right: 14),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: status.color.withValues(
                          alpha: candidates.isEmpty ? .06 : .2,
                        ),
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(
                          color: status.color.withValues(alpha: .35),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            status.label,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 12),
                          for (final vessel in widget.vessels.where(
                            (v) =>
                                v.status == status ||
                                (status == VesselNavigationStatus.underway &&
                                    v.status == VesselNavigationStatus.docking),
                          ))
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Draggable<VesselRecord>(
                                data: vessel,
                                maxSimultaneousDrags:
                                    widget.onUpdate == null ||
                                        _busy.contains(vessel.id)
                                    ? 0
                                    : 1,
                                feedback: Material(
                                  elevation: 6,
                                  borderRadius: BorderRadius.circular(12),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Text(vessel.name),
                                  ),
                                ),
                                childWhenDragging: Opacity(
                                  opacity: .3,
                                  child: _card(vessel),
                                ),
                                child: _card(vessel),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
  Widget _card(VesselRecord vessel) => Card(
    child: InkWell(
      key: ValueKey('ship-log-vessel-${vessel.id}'),
      onDoubleTap: () => _details(vessel),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vessel.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(vessel.locationLabel),
                ],
              ),
            ),
            IconButton(
              tooltip: 'View vessel details',
              onPressed: () => _details(vessel),
              icon: const Icon(Icons.info_outline),
            ),
            if (widget.onUpdate != null) const Icon(Icons.drag_indicator),
          ],
        ),
      ),
    ),
  );
}

Future<VesselRecord?> _vesselEditorDialog(
  BuildContext context, {
  VesselRecord? vessel,
}) async {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController(text: vessel?.name);
  final imo = TextEditingController(text: vessel?.imo);
  final mmsi = TextEditingController(text: vessel?.mmsi);
  final callsign = TextEditingController(text: vessel?.callsign);
  final dwt = TextEditingController(text: vessel?.dwt.toString());
  final ownerId = TextEditingController(
    text: vessel == null || vessel.ownerCompanyId <= 0
        ? ''
        : vessel.ownerCompanyId.toString(),
  );
  final ownerName = TextEditingController(text: vessel?.ownerCompany);
  var type = vessel?.type ?? 'Container';
  var status = vessel?.status == VesselNavigationStatus.docking
      ? VesselNavigationStatus.underway
      : vessel?.status ?? VesselNavigationStatus.underway;
  Map<String, Object?>? coordinate = vessel?.coordinate;
  final api = HarbourAuthScope.maybeOf(context)?.api;
  final ports = api is PortSource ? (api as PortSource).ports : null;
  var locationKind = vessel?.locationKind ?? VesselLocationKind.berth;
  InfrastructureRecord? selectedLocation =
      vessel != null && vessel.locationId > 0
      ? InfrastructureRecord(
          id: vessel.locationId,
          type: locationKind.label,
          name: vessel.locationLabel,
          identification: '',
          locationLabel: '',
          currentUsage: 0,
          usageLimit: 0,
        )
      : null;
  final route = DialogRoute<VesselRecord>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(vessel == null ? 'Register vessel' : 'Edit ${vessel.name}'),
        content: SizedBox(
          width: 620,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: name,
                    decoration: const InputDecoration(labelText: 'Vessel name'),
                    validator: _requiredVesselField,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: type,
                    decoration: const InputDecoration(labelText: 'Vessel type'),
                    items:
                        const [
                              'Container',
                              'Breakbulk',
                              'Bulk',
                              'Reefer',
                              'RoRo',
                              'Cruise',
                            ]
                            .map(
                              (value) => DropdownMenuItem(
                                value: value,
                                child: Text(value),
                              ),
                            )
                            .toList(),
                    onChanged: (value) => setState(() => type = value!),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: imo,
                          decoration: const InputDecoration(
                            labelText: 'IMO (optional)',
                          ),
                          validator: (value) {
                            final text = value?.trim() ?? '';
                            if (text.isEmpty) return null;
                            return text.startsWith('IMO ') && text.length <= 11
                                ? null
                                : 'Use format IMO 1234567.';
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: mmsi,
                          decoration: const InputDecoration(
                            labelText: 'MMSI (optional)',
                          ),
                          validator: (value) {
                            final text = value?.trim() ?? '';
                            return text.isEmpty ||
                                    RegExp(r'^\d{9}$').hasMatch(text)
                                ? null
                                : 'MMSI must contain 9 digits.';
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: callsign,
                          decoration: const InputDecoration(
                            labelText: 'Callsign (optional)',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: dwt,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Deadweight tonnage',
                          ),
                          validator: _positiveId,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: ownerId,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Owner company ID',
                          ),
                          validator: _positiveId,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: ownerName,
                          decoration: const InputDecoration(
                            labelText: 'Owner company name',
                          ),
                          validator: _requiredVesselField,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  TextButton(
                    onPressed: () async {
                      final selected = await pickArea(
                        context,
                        points: coordinate == null
                            ? []
                            : convertFromGeoJsonMultiPolygon(coordinate!) ?? [],
                        source: ports is PortBoundsSource
                            ? ports as PortBoundsSource
                            : null,
                      );
                      if (selected != null && context.mounted) {
                        setState(
                          () =>
                              coordinate = convertGeoJsonMultiPolygon(selected),
                        );
                      }
                    },
                    child: const Text('Choose area'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<VesselNavigationStatus>(
                    initialValue: status,
                    decoration: const InputDecoration(
                      labelText: 'Navigation status',
                    ),
                    items:
                        const [
                              VesselNavigationStatus.underway,
                              VesselNavigationStatus.anchored,
                              VesselNavigationStatus.moored,
                            ]
                            .map(
                              (value) => DropdownMenuItem(
                                value: value,
                                child: Text(value.label),
                              ),
                            )
                            .toList(),
                    onChanged: (value) => setState(() => status = value!),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<VesselLocationKind>(
                          initialValue: locationKind,
                          decoration: const InputDecoration(
                            labelText: 'Location type',
                          ),
                          items: VesselLocationKind.values
                              .map(
                                (value) => DropdownMenuItem(
                                  value: value,
                                  child: Text(value.label),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value == null || value == locationKind) return;
                            setState(() {
                              locationKind = value;
                              selectedLocation = null;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InfrastructureSelectionField(
                          key: ValueKey(locationKind),
                          gateway: ports,
                          type: locationKind.label,
                          label: 'Location',
                          initialValue: selectedLocation,
                          onChanged: (value) => selectedLocation = value,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              Navigator.pop(
                context,
                VesselRecord(
                  id: vessel?.id ?? 0,
                  name: name.text.trim(),
                  type: type,
                  imo: imo.text.trim(),
                  mmsi: mmsi.text.trim(),
                  callsign: callsign.text.trim(),
                  dwt: int.parse(dwt.text.trim()),
                  ownerCompanyId: int.parse(ownerId.text.trim()),
                  ownerCompany: ownerName.text.trim(),
                  status: status,
                  coordinate: coordinate,
                  locationId: selectedLocation!.id,
                  locationKind: locationKind,
                  locationLabel: selectedLocation!.name,
                  updatedAt: vessel?.updatedAt ?? DateTime.now(),
                ),
              );
            },
            child: Text(vessel == null ? 'Register vessel' : 'Save changes'),
          ),
        ],
      ),
    ),
  );
  final result = await Navigator.of(
    context,
    rootNavigator: true,
  ).push<VesselRecord>(route);
  await route.completed;
  name.dispose();
  imo.dispose();
  mmsi.dispose();
  callsign.dispose();
  dwt.dispose();
  ownerId.dispose();
  ownerName.dispose();
  return result;
}

String? _requiredVesselField(String? value) =>
    value == null || value.trim().isEmpty ? 'This field is required.' : null;

String? _positiveId(String? value) {
  final number = int.tryParse(value?.trim() ?? '');
  return number == null || number <= 0
      ? 'Enter a number greater than zero.'
      : null;
}

Future<void> _runVesselAction(
  BuildContext context,
  Future<void> Function() action,
  String successMessage,
) async {
  try {
    await action();
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(successMessage)));
    }
  } catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }
}
