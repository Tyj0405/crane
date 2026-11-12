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
            message: 'The report requires port entry requests, but the supplied SQL has no port_entry_requests table. Entry requests below are mock workflow records and must not be treated as backend-backed data.',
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
  });

  final List<VesselRecord> vessels;
  final ValueChanged<VesselRecord> onVesselChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Center(
      child: SizedBox(
        width: 1280,
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: _RegisteredVessels(
            vessels: vessels,
            onChanged: onVesselChanged,
          ),
        ),
      ),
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
          message: 'Port entry requests are required by Project I, but the supplied SQL has no port_entry_requests table. These are mock workflow records until that entity is added.',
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
  const ControlShipLogPage({super.key, required this.vessels});

  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Card(child: _TrafficBoard(vessels: vessels)),
  );
}

class _RegisteredVessels extends StatelessWidget {
  const _RegisteredVessels({required this.vessels, required this.onChanged});

  final List<VesselRecord> vessels;
  final ValueChanged<VesselRecord> onChanged;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            onPressed: () => showMockAction(
              context,
              'Create vessel form opened for administrator.',
            ),
            icon: const Icon(Icons.add_rounded, size: 17),
            label: const Text('Register vessel'),
          ),
        ),
        const SizedBox(height: 12),
        const Divider(height: 1),
        const SizedBox(height: 12),
        ControlTableWrapper(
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
            rows: vessels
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
                        ControlStatusChip(
                          label: vessel.status.label,
                          color: vessel.status.color,
                        ),
                      ),
                      DataCell(Text(vessel.locationLabel)),
                      DataCell(Text(formatControlDateTime(vessel.updatedAt))),
                      DataCell(
                        IconButton(
                          tooltip: 'Update status and location',
                          onPressed: () =>
                              _vesselDialog(context, vessel, onChanged),
                          icon: const Icon(Icons.edit_location_alt_outlined),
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
  );
}

class _EntryRequests extends StatelessWidget {
  const _EntryRequests({required this.requests, required this.onStatusChanged});

  final List<PortEntryRequestRecord> requests;
  final void Function(int, EntryRequestStatus) onStatusChanged;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(18),
    child: ControlTableWrapper(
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
                    ControlStatusChip(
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

class _TrafficBoard extends StatelessWidget {
  const _TrafficBoard({required this.vessels});

  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Shipping vessel docking state',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 5),
        const Text(
          'Underway → Docking ↔ Anchored · Docking → Moored → Underway',
          style: TextStyle(color: Color(0xFF75838F), fontSize: 10),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth < 900
                ? 260.0
                : (constraints.maxWidth - 42) / 4;
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: VesselNavigationStatus.values
                    .map(
                      (status) => Container(
                        width: width,
                        margin: const EdgeInsets.only(right: 14),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: status.color.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(
                            color: status.color.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 9,
                                  height: 9,
                                  decoration: BoxDecoration(
                                    color: status.color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 7),
                                Expanded(
                                  child: Text(
                                    status.label,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${vessels.where((v) => v.status == status).length}',
                                ),
                              ],
                            ),
                            const SizedBox(height: 11),
                            ...vessels
                                .where((vessel) => vessel.status == status)
                                .map(
                                  (vessel) => Card(
                                    child: Padding(
                                      padding: const EdgeInsets.all(11),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            vessel.name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Text(
                                            vessel.locationLabel,
                                            style: const TextStyle(
                                              color: Color(0xFF75838F),
                                              fontSize: 9,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            );
          },
        ),
      ],
    ),
  );
}

Future<void> _vesselDialog(
  BuildContext context,
  VesselRecord vessel,
  ValueChanged<VesselRecord> onChanged,
) async {
  var status = vessel.status;
  var location = vessel.locationLabel;
  final result = await showDialog<VesselRecord>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text('Update ${vessel.name}'),
        content: SizedBox(
          width: 480,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<VesselNavigationStatus>(
                initialValue: status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: VesselNavigationStatus.values
                    .map(
                      (item) => DropdownMenuItem(
                        value: item,
                        child: Text(item.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => status = value!),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: location,
                decoration: const InputDecoration(labelText: 'Allocation'),
                items: const [
                  DropdownMenuItem(
                    value: 'En route to Port Klang',
                    child: Text('En route to Port Klang'),
                  ),
                  DropdownMenuItem(
                    value: 'Anchorage A',
                    child: Text('Anchorage A'),
                  ),
                  DropdownMenuItem(
                    value: 'North Approach Channel',
                    child: Text('North Approach Channel'),
                  ),
                  DropdownMenuItem(value: 'Berth A1', child: Text('Berth A1')),
                ],
                onChanged: (value) => setState(() => location = value!),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
              context,
              vessel.copyWith(
                status: status,
                locationLabel: location,
                updatedAt: DateTime.now(),
              ),
            ),
            child: const Text('Update locally'),
          ),
        ],
      ),
    ),
  );
  if (result != null) onChanged(result);
}
