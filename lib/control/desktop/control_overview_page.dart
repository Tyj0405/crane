import 'package:flutter/material.dart';

import '../control_common.dart';
import '../control_models.dart';

class ControlOverviewPage extends StatelessWidget {
  const ControlOverviewPage({
    super.key,
    required this.tenants,
    required this.companies,
    required this.users,
    required this.infrastructures,
    required this.vessels,
    required this.entryRequests,
  });

  final List<TenantRecord> tenants;
  final List<CompanyRecord> companies;
  final List<UserAccountRecord> users;
  final List<InfrastructureRecord> infrastructures;
  final List<VesselRecord> vessels;
  final List<PortEntryRequestRecord> entryRequests;

  @override
  Widget build(BuildContext context) {
    final pendingEntries = entryRequests
        .where((item) => item.status == EntryRequestStatus.pending)
        .length;
    final occupied = infrastructures
        .where((item) => item.currentUsage > 0)
        .length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF173B5C), Color(0xFF276B78)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Port Control & Safety Overview',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Tenant access, infrastructure capacity, vessel traffic and port entry review in one workspace.',
                        style: TextStyle(
                          color: Color(0xFFDCEAF0),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.radar_rounded, color: Color(0xFF8CD2D0), size: 52),
              ],
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 1080
                  ? 4
                  : constraints.maxWidth >= 620
                  ? 2
                  : 1;
              final width =
                  (constraints.maxWidth - ((columns - 1) * 14)) / columns;
              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  ControlMetricCard(
                    width: width,
                    label: 'Registered companies',
                    value: '${companies.length}',
                    helper: '${tenants.length} active tenant',
                    icon: Icons.apartment_rounded,
                    color: const Color(0xFF397BC5),
                  ),
                  ControlMetricCard(
                    width: width,
                    label: 'Tenant users',
                    value: '${users.length}',
                    helper: 'Authentication and role access',
                    icon: Icons.manage_accounts_outlined,
                    color: const Color(0xFF7B6A9D),
                  ),
                  ControlMetricCard(
                    width: width,
                    label: 'Vessels in view',
                    value: '${vessels.length}',
                    helper: 'Manual navigation status records',
                    icon: Icons.directions_boat_outlined,
                    color: const Color(0xFF0B8D83),
                  ),
                  ControlMetricCard(
                    width: width,
                    label: 'Pending entries',
                    value: '$pendingEntries',
                    helper: 'Awaiting administrator review',
                    icon: Icons.fact_check_outlined,
                    color: const Color(0xFFDD8A23),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final vesselCard = ControlSectionCard(
                title: 'Live vessel control board',
                subtitle:
                    'Status values follow vessel_navigation_status; location updates are manual, not GPS.',
                child: Column(
                  children: vessels
                      .map(
                        (vessel) => Padding(
                          padding: const EdgeInsets.only(bottom: 11),
                          child: Row(
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: vessel.status.color.withValues(
                                    alpha: 0.12,
                                  ),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Icon(
                                  Icons.directions_boat_rounded,
                                  color: vessel.status.color,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      vessel.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '${vessel.locationLabel} · ${vessel.callsign}',
                                      style: const TextStyle(
                                        color: Color(0xFF788691),
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ControlStatusChip(
                                label: vessel.status.label,
                                color: vessel.status.color,
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              );
              final capacityCard = ControlSectionCard(
                title: 'Infrastructure capacity',
                subtitle:
                    '$occupied of ${infrastructures.length} records currently in use',
                child: Column(
                  children: infrastructures
                      .take(5)
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 13),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.type} · ${item.name}',
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                  ),
                                  Text(
                                    '${item.currentUsage}/${item.usageLimit}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: item.usageRatio,
                                  minHeight: 7,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              );
              if (constraints.maxWidth < 900) {
                return Column(
                  children: [
                    vesselCard,
                    const SizedBox(height: 14),
                    capacityCard,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: vesselCard),
                  const SizedBox(width: 14),
                  Expanded(flex: 2, child: capacityCard),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
