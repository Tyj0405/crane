import 'package:flutter/material.dart';

import '../control_common.dart';
import '../control_models.dart';

class ControlShipperPage extends StatelessWidget {
  const ControlShipperPage({
    super.key,
    required this.vessels,
    required this.entryRequests,
    required this.onCreateRequest,
  });

  final List<VesselRecord> vessels;
  final List<PortEntryRequestRecord> entryRequests;
  final ValueChanged<PortEntryRequestRecord> onCreateRequest;

  @override
  Widget build(BuildContext context) {
    const company = 'Straits Blue Logistics';
    final companyVessels = vessels
        .where((item) => item.ownerCompany == company)
        .toList();
    final requests = entryRequests
        .where((item) => item.companyName == company)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF163A58),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2B7180),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.business_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 13),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        company,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'External company portal preview',
                        style: TextStyle(
                          color: Color(0xFFC8DAE5),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF55C1BC),
                    foregroundColor: const Color(0xFF102D40),
                  ),
                  onPressed: () => _requestDialog(context),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('New entry request'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SchemaGapNotice(
            message:
                'This page represents the shared-link company portal in Project I. The supplied SQL has no access-link or port-entry-request entity, so authentication and persistence are not connected.',
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final vesselsCard = ControlSectionCard(
                title: 'Company vessels',
                subtitle:
                    'Registered vessel information visible to this company',
                child: companyVessels.isEmpty
                    ? const Text('No vessels are registered to this company.')
                    : Column(
                        children: companyVessels
                            .map(
                              (vessel) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: CircleAvatar(
                                  backgroundColor: vessel.status.color
                                      .withValues(alpha: 0.12),
                                  child: Icon(
                                    Icons.directions_boat_rounded,
                                    color: vessel.status.color,
                                  ),
                                ),
                                title: Text(vessel.name),
                                subtitle: Text(
                                  '${vessel.imo} · ${vessel.locationLabel}',
                                ),
                                trailing: ControlStatusChip(
                                  label: vessel.status.label,
                                  color: vessel.status.color,
                                ),
                              ),
                            )
                            .toList(),
                      ),
              );
              final requestsCard = ControlSectionCard(
                title: 'Entry request status',
                subtitle: 'Company can only view its own requests',
                child: Column(
                  children: requests
                      .map(
                        (request) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.description_outlined),
                          title: Text(
                            'ENT-${request.id} · ${request.vesselName}',
                          ),
                          subtitle: Text(
                            'ETA ${formatControlDateTime(request.estimatedArrival)}',
                          ),
                          trailing: ControlStatusChip(
                            label: request.status.label,
                            color: request.status.color,
                          ),
                        ),
                      )
                      .toList(),
                ),
              );
              if (constraints.maxWidth < 900) {
                return Column(
                  children: [
                    vesselsCard,
                    const SizedBox(height: 14),
                    requestsCard,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: vesselsCard),
                  const SizedBox(width: 14),
                  Expanded(child: requestsCard),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _requestDialog(BuildContext context) async {
    var vesselName = 'MV Straits Pioneer';
    final result = await showDialog<PortEntryRequestRecord>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Create port entry request'),
          content: SizedBox(
            width: 480,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: vesselName,
                  decoration: const InputDecoration(labelText: 'Vessel'),
                  items: const [
                    DropdownMenuItem(
                      value: 'MV Straits Pioneer',
                      child: Text('MV Straits Pioneer'),
                    ),
                    DropdownMenuItem(
                      value: 'New vessel registration',
                      child: Text('Register a new vessel'),
                    ),
                  ],
                  onChanged: (value) => setState(() => vesselName = value!),
                ),
                const SizedBox(height: 12),
                const TextField(
                  decoration: InputDecoration(labelText: 'Requested port'),
                  controller: null,
                ),
                const SizedBox(height: 12),
                const TextField(
                  maxLines: 3,
                  decoration: InputDecoration(labelText: 'Remarks'),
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
                PortEntryRequestRecord(
                  id: 900 + entryRequests.length,
                  companyName: 'Straits Blue Logistics',
                  vesselName: vesselName,
                  requestedPort: 'Port Klang',
                  estimatedArrival: DateTime.now().add(const Duration(days: 2)),
                  status: EntryRequestStatus.pending,
                  createdAt: DateTime.now(),
                  remarks: 'Created from local shipper portal UI.',
                ),
              ),
              child: const Text('Submit mock request'),
            ),
          ],
        ),
      ),
    );
    if (result != null) onCreateRequest(result);
  }
}
