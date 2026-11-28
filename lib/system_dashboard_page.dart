import 'operations/desktop/common.dart';
import 'dart:async';
import 'package:flutter/material.dart';

import 'control/control_models.dart';
import 'dashboard_canvas.dart';
import 'operations/models.dart';

class SystemDashboardPage extends StatelessWidget {
  const SystemDashboardPage({
    super.key,
    required this.incidents,
    required this.tasks,
    required this.cargos,
    required this.movements,
    this.companyCount,
    this.userCount,
    this.infrastructureCount,
    this.resourceLoading = false,
    this.resourceError,
    required this.onRefreshResources,
    required this.vessels,
    required this.onOpenIncidents,
    required this.onOpenTasks,
    required this.onOpenVessels,
    required this.onOpenCargo,
    required this.onOpenNotifications,
    required this.onOpenReports,
    this.layout,
    this.onSaveLayout,
    this.unreadNotificationCount,
  });

  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<Cargo> cargos;
  final List<CargoMovement> movements;
  final int? companyCount;
  final int? userCount;
  final int? infrastructureCount;
  final bool resourceLoading;
  final String? resourceError;
  final VoidCallback onRefreshResources;
  final List<VesselRecord> vessels;
  final VoidCallback onOpenIncidents;
  final VoidCallback onOpenTasks;
  final VoidCallback onOpenVessels;
  final VoidCallback onOpenCargo;
  final VoidCallback onOpenNotifications;
  final VoidCallback onOpenReports;
  final List<String>? layout;
  final FutureOr<void> Function(List<String>)? onSaveLayout;
  final int? unreadNotificationCount;

  @override
  Widget build(BuildContext context) {
    final openIncidents = incidents
        .where((item) => item.currentStatus != IncidentStatus.resolved)
        .toList();
    final activeTasks = tasks
        .where(
          (item) =>
              item.currentStatus == TaskStatus.pending ||
              item.currentStatus == TaskStatus.ongoing,
        )
        .toList();
    final resourceStatus = resourceLoading
        ? 'Updating from server'
        : 'Current tenant';

    return DashboardCanvas(
      layout: layout,
      onSave: onSaveLayout ?? (_) {},
      headerBuilder: (controls) => Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF123A52), Color(0xFF147B7E)],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Harbour Management Dashboard',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Current tenant overview of operations, vessels, infrastructure, users and companies.',
                  style: TextStyle(color: Color(0xFFD8ECEE), fontSize: 11),
                ),
                SizedBox(height: 8),
                Text(
                  'Entry requests are not available yet.',
                  style: TextStyle(color: Color(0xFF9ED3D5), fontSize: 9),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButtonTheme(
                data: OutlinedButtonThemeData(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.white38,
                    side: const BorderSide(color: Color(0xFF8EE0DD)),
                  ),
                ),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.end,
                  children: [
                    controls,
                    OutlinedButton.icon(
                      onPressed: onOpenReports,
                      icon: const Icon(Icons.assessment_outlined),
                      label: const Text('Reports'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      status: Column(
        children: [
          if (resourceLoading) const LinearProgressIndicator(),
          Row(
            children: [
              Expanded(
                child: Text(
                  resourceError == null
                      ? 'Company, user and infrastructure totals are for your tenant. Deleted records are excluded.'
                      : 'Could not load company, user and infrastructure totals: $resourceError',
                  style: TextStyle(
                    color: resourceError == null
                        ? null
                        : Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: resourceLoading ? null : onRefreshResources,
                icon: const Icon(Icons.refresh),
                label: Text(
                  resourceError == null ? 'Refresh totals' : 'Retry totals',
                ),
              ),
            ],
          ),
        ],
      ),
      tiles: [
        DashboardTile(
          id: 'incidents',
          title: 'Open incidents',
          build: (width) => MetricCard(
            width: width,
            label: 'Open incidents',
            value: '${openIncidents.length}',
            helper: 'Latest log is not resolved',
            icon: Icons.health_and_safety_outlined,
            color: const Color(0xFFE04E4E),
            onTap: onOpenIncidents,
          ),
        ),
        DashboardTile(
          id: 'tasks',
          title: 'Active tasks',
          build: (width) => MetricCard(
            width: width,
            label: 'Active tasks',
            value: '${activeTasks.length}',
            helper: 'Pending or ongoing work',
            icon: Icons.task_alt_rounded,
            color: const Color(0xFF397BC5),
            onTap: onOpenTasks,
          ),
        ),
        DashboardTile(
          id: 'entries',
          title: 'Pending entries',
          build: (width) => MetricCard(
            width: width,
            label: 'Pending entries',
            value: '—',
            helper: 'Not available yet',
            icon: Icons.login_rounded,
            color: const Color(0xFFDD8A23),
          ),
        ),
        DashboardTile(
          id: 'vessels',
          title: 'Registered vessels',
          build: (width) => MetricCard(
            width: width,
            label: 'Registered vessels',
            value: '${vessels.length}',
            helper: 'Manual navigation status',
            icon: Icons.directions_boat_outlined,
            color: const Color(0xFF0B8D83),
            onTap: onOpenVessels,
          ),
        ),
        DashboardTile(
          id: 'cargo',
          title: 'Cargo records',
          build: (width) => MetricCard(
            width: width,
            label: 'Cargo records',
            value: '${cargos.length}',
            helper: 'Catalogue and shipping data',
            icon: Icons.inventory_2_outlined,
            color: const Color(0xFF7B6A9D),
            onTap: onOpenCargo,
          ),
        ),
        DashboardTile(
          id: 'notifications',
          title: 'Unread notifications',
          build: (width) => MetricCard(
            width: width,
            label: 'Unread notifications',
            value: unreadNotificationCount?.toString() ?? '—',
            helper: unreadNotificationCount == null
                ? 'Backend integration pending'
                : 'Operational notices',
            icon: Icons.notifications_active_outlined,
            color: const Color(0xFF8757A7),
            onTap: onOpenNotifications,
          ),
        ),
        DashboardTile(
          id: 'infrastructure',
          title: 'Registered infrastructure',
          build: (width) => MetricCard(
            width: width,
            label: 'Registered infrastructure',
            value: infrastructureCount?.toString() ?? '—',
            helper: infrastructureCount == null
                ? 'Awaiting server data'
                : 'Ports, locations and facilities',
            icon: Icons.account_tree_outlined,
            color: const Color(0xFF16836E),
          ),
        ),
        DashboardTile(
          id: 'users',
          title: 'System users',
          build: (width) => MetricCard(
            width: width,
            label: 'System users',
            value: userCount?.toString() ?? '—',
            helper: resourceStatus,
            icon: Icons.manage_accounts_outlined,
            color: const Color(0xFF3D6D99),
          ),
        ),
        DashboardTile(
          id: 'companies',
          title: 'Companies',
          build: (width) => MetricCard(
            width: width,
            label: 'Companies',
            value: companyCount?.toString() ?? '—',
            helper: resourceStatus,
            icon: Icons.apartment_rounded,
            color: const Color(0xFF8A6542),
          ),
        ),
        DashboardTile(
          id: 'recent_incidents',
          title: 'Recent incidents',
          wide: true,
          build: (_) => SectionCard(
            title: 'Recent incidents',
            subtitle: 'Status is derived from each incident’s newest log',
            action: TextButton(
              onPressed: onOpenIncidents,
              child: const Text('View incidents'),
            ),
            child: Column(
              children: incidents
                  .take(4)
                  .map(
                    (incident) => _DashboardRow(
                      icon: Icons.warning_amber_rounded,
                      iconColor: incident.currentStatus.color,
                      title: 'INC-${incident.id} · ${incident.description}',
                      subtitle:
                          '${incident.location} · ${incident.createdByName}',
                      trailing: StatusChip(
                        label: incident.currentStatus.label,
                        color: incident.currentStatus.color,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        DashboardTile(
          id: 'vessel_attention',
          title: 'Vessel attention',
          wide: true,
          build: (_) => SectionCard(
            title: 'Vessel attention',
            subtitle: 'Current vessel positions',
            action: TextButton(
              onPressed: onOpenVessels,
              child: const Text('View vessels'),
            ),
            child: Column(
              children: [
                ...vessels
                    .take(2)
                    .map(
                      (vessel) => _DashboardRow(
                        icon: Icons.directions_boat_rounded,
                        iconColor: vessel.status.color,
                        title: vessel.name,
                        subtitle: vessel.locationLabel,
                        trailing: StatusChip(
                          label: vessel.status.label,
                          color: vessel.status.color,
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),
        DashboardTile(
          id: 'incident_summary',
          title: 'Incident status summary',
          wide: true,
          build: (_) => _IncidentStatusSummary(
            incidents: incidents,
            onOpenIncidents: onOpenIncidents,
          ),
        ),
        DashboardTile(
          id: 'activity',
          title: 'Daily activity feed',
          wide: true,
          build: (_) => _DailyActivityFeed(
            incidents: incidents,
            tasks: tasks,
            movements: movements,
            onOpenReports: onOpenReports,
          ),
        ),
      ],
    );
  }
}

class _IncidentStatusSummary extends StatelessWidget {
  const _IncidentStatusSummary({
    required this.incidents,
    required this.onOpenIncidents,
  });

  final List<Incident> incidents;
  final VoidCallback onOpenIncidents;

  @override
  Widget build(BuildContext context) => SectionCard(
    title: 'Incident status summary',
    subtitle: 'Current status from the newest incident log',
    action: TextButton(
      onPressed: onOpenIncidents,
      child: const Text('View incidents'),
    ),
    child: Column(
      children: IncidentStatus.values.map((status) {
        final count = incidents
            .where((incident) => incident.currentStatus == status)
            .length;
        final proportion = incidents.isEmpty ? 0.0 : count / incidents.length;
        return Padding(
          padding: const EdgeInsets.only(bottom: 13),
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
                  const SizedBox(width: 9),
                  Expanded(child: Text(status.label)),
                  Text(
                    '$count',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: proportion,
                  minHeight: 5,
                  color: status.color,
                  backgroundColor: const Color(0xFFE9EEF2),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    ),
  );
}

class _DailyActivityFeed extends StatelessWidget {
  const _DailyActivityFeed({
    required this.incidents,
    required this.tasks,
    required this.movements,
    required this.onOpenReports,
  });

  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<CargoMovement> movements;
  final VoidCallback onOpenReports;

  @override
  Widget build(BuildContext context) {
    final activities = _buildDashboardActivities(
      incidents,
      tasks,
      movements,
    ).take(6).toList();
    return SectionCard(
      title: 'Daily activity feed',
      subtitle: 'Recent cargo, task and incident activities',
      action: TextButton(
        onPressed: onOpenReports,
        child: const Text('View reports'),
      ),
      child: activities.isEmpty
          ? const Text('No operational activities available.')
          : Column(
              children: activities.map((activity) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: activity.color.withValues(alpha: 0.11),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          activity.icon,
                          color: activity.color,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              activity.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${activity.reference} · ${formatDateTime(activity.time)}',
                              style: const TextStyle(
                                color: Color(0xFF7B8995),
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
    );
  }
}

class _DashboardActivity {
  const _DashboardActivity({
    required this.time,
    required this.title,
    required this.reference,
    required this.icon,
    required this.color,
  });

  final DateTime time;
  final String title;
  final String reference;
  final IconData icon;
  final Color color;
}

List<_DashboardActivity> _buildDashboardActivities(
  List<Incident> incidents,
  List<PortTask> tasks,
  List<CargoMovement> movements,
) {
  final activities = <_DashboardActivity>[
    ...incidents.map(
      (incident) => _DashboardActivity(
        time: incident.createdAt,
        title: 'Incident reported at ${incident.location}',
        reference: 'INC-${incident.id}',
        icon: Icons.health_and_safety_outlined,
        color: incident.currentStatus.color,
      ),
    ),
    ...tasks.map(
      (task) => _DashboardActivity(
        time: task.createdAt,
        title: 'Task created: ${task.name}',
        reference: 'TSK-${task.id}',
        icon: Icons.task_alt_outlined,
        color: task.currentStatus.color,
      ),
    ),
    ...movements.map(
      (movement) => _DashboardActivity(
        time: movement.createdAt,
        title: '${movement.type.label} for ${movement.vesselName}',
        reference:
            '${movement.type == CargoMovementType.onloading ? 'ONL' : 'UNL'}-${movement.id}',
        icon: Icons.local_shipping_outlined,
        color: movement.type.color,
      ),
    ),
  ];
  activities.sort((a, b) => b.time.compareTo(a.time));
  return activities;
}

class _DashboardRow extends StatelessWidget {
  const _DashboardRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 19),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Color(0xFF7B8995), fontSize: 9),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        trailing,
      ],
    ),
  );
}
