import 'package:flutter/material.dart';

import 'control/control_models.dart';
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
    required this.onCustomizeDashboard,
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
  final VoidCallback onCustomizeDashboard;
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

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF123A52), Color(0xFF147B7E)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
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
              ),
              const SizedBox(width: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.end,
                children: [
                  OutlinedButton.icon(
                    onPressed: onCustomizeDashboard,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF8EE0DD)),
                    ),
                    icon: const Icon(Icons.dashboard_customize_outlined),
                    label: const Text('Customize'),
                  ),
                  OutlinedButton.icon(
                    onPressed: onOpenReports,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF8EE0DD)),
                    ),
                    icon: const Icon(Icons.assessment_outlined),
                    label: const Text('Reports'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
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
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 1120
                ? 4
                : constraints.maxWidth >= 650
                ? 2
                : 1;
            final width =
                (constraints.maxWidth - ((columns - 1) * 14)) / columns;
            return Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                _DashboardMetric(
                  width: width,
                  label: 'Open incidents',
                  value: '${openIncidents.length}',
                  helper: 'Latest log is not resolved',
                  icon: Icons.health_and_safety_outlined,
                  color: const Color(0xFFE04E4E),
                  onTap: onOpenIncidents,
                ),
                _DashboardMetric(
                  width: width,
                  label: 'Active tasks',
                  value: '${activeTasks.length}',
                  helper: 'Pending or ongoing work',
                  icon: Icons.task_alt_rounded,
                  color: const Color(0xFF397BC5),
                  onTap: onOpenTasks,
                ),
                _DashboardMetric(
                  width: width,
                  label: 'Pending entries',
                  value: '—',
                  helper: 'Not available yet',
                  icon: Icons.login_rounded,
                  color: const Color(0xFFDD8A23),
                ),
                _DashboardMetric(
                  width: width,
                  label: 'Registered vessels',
                  value: '${vessels.length}',
                  helper: 'Manual navigation status',
                  icon: Icons.directions_boat_outlined,
                  color: const Color(0xFF0B8D83),
                  onTap: onOpenVessels,
                ),
                _DashboardMetric(
                  width: width,
                  label: 'Cargo records',
                  value: '${cargos.length}',
                  helper: 'Catalogue and shipping data',
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFF7B6A9D),
                  onTap: onOpenCargo,
                ),
                _DashboardMetric(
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
                _DashboardMetric(
                  width: width,
                  label: 'Registered infrastructure',
                  value: infrastructureCount?.toString() ?? '—',
                  helper: infrastructureCount == null
                      ? 'Awaiting server data'
                      : 'Ports, locations and facilities',
                  icon: Icons.account_tree_outlined,
                  color: const Color(0xFF16836E),
                ),
                _DashboardMetric(
                  width: width,
                  label: 'System users',
                  value: userCount?.toString() ?? '—',
                  helper: resourceStatus,
                  icon: Icons.manage_accounts_outlined,
                  color: const Color(0xFF3D6D99),
                ),
                _DashboardMetric(
                  width: width,
                  label: 'Companies',
                  value: companyCount?.toString() ?? '—',
                  helper: resourceStatus,
                  icon: Icons.apartment_rounded,
                  color: const Color(0xFF8A6542),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final incidentCard = _DashboardSection(
              title: 'Recent incidents',
              subtitle: 'Status is derived from each incident’s newest log',
              actionLabel: 'View incidents',
              onAction: onOpenIncidents,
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
                        trailing: _StatusPill(
                          label: incident.currentStatus.label,
                          color: incident.currentStatus.color,
                        ),
                      ),
                    )
                    .toList(),
              ),
            );
            final entryCard = _DashboardSection(
              title: 'Vessel attention',
              subtitle: 'Current vessel positions',
              actionLabel: 'View vessels',
              onAction: onOpenVessels,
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
                          trailing: _StatusPill(
                            label: vessel.status.label,
                            color: vessel.status.color,
                          ),
                        ),
                      ),
                ],
              ),
            );

            if (constraints.maxWidth < 900) {
              return Column(
                children: [incidentCard, const SizedBox(height: 14), entryCard],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: incidentCard),
                const SizedBox(width: 14),
                Expanded(child: entryCard),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final incidentSummary = _IncidentStatusSummary(
              incidents: incidents,
              onOpenIncidents: onOpenIncidents,
            );
            final activityFeed = _DailyActivityFeed(
              incidents: incidents,
              tasks: tasks,
              movements: movements,
              onOpenReports: onOpenReports,
            );
            if (constraints.maxWidth < 900) {
              return Column(
                children: [
                  incidentSummary,
                  const SizedBox(height: 14),
                  activityFeed,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: incidentSummary),
                const SizedBox(width: 14),
                Expanded(flex: 3, child: activityFeed),
              ],
            );
          },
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
  Widget build(BuildContext context) => _DashboardSection(
    title: 'Incident status summary',
    subtitle: 'Current status from the newest incident log',
    actionLabel: 'View incidents',
    onAction: onOpenIncidents,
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
    return _DashboardSection(
      title: 'Daily activity feed',
      subtitle: 'Recent cargo, task and incident activities',
      actionLabel: 'View reports',
      onAction: onOpenReports,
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

class _DashboardMetric extends StatelessWidget {
  const _DashboardMetric({
    required this.width,
    required this.label,
    required this.value,
    required this.helper,
    required this.icon,
    required this.color,
    this.onTap,
  });

  final double width;
  final String label;
  final String value;
  final String helper;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.11),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      helper,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF7B8995),
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
    required this.child,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF798793),
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(onPressed: onAction, child: Text(actionLabel)),
            ],
          ),
          const Divider(height: 22),
          child,
        ],
      ),
    ),
  );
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

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.w700),
    ),
  );
}
