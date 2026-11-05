import 'package:flutter/material.dart';

import '../models.dart';
import 'app_shell.dart';
import 'common.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({
    super.key,
    required this.incidents,
    required this.tasks,
    required this.cargos,
    required this.movements,
    required this.dashboards,
    required this.components,
    required this.layouts,
    required this.portDefaultPreference,
    required this.userPreference,
    required this.onDashboardChanged,
    required this.onNavigate,
  });

  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<Cargo> cargos;
  final List<CargoMovement> movements;
  final List<OperationsDashboardDefinition> dashboards;
  final List<DashboardComponentDefinition> components;
  final List<DashboardLayoutDefinition> layouts;
  final PortDefaultDashboardPreference portDefaultPreference;
  final UserDashboardPreference userPreference;
  final ValueChanged<int> onDashboardChanged;
  final ValueChanged<AppSection> onNavigate;

  OperationsDashboardDefinition get _dashboard => dashboards.firstWhere(
    (item) => item.id == userPreference.dashboardId,
    orElse: () => dashboards.first,
  );

  List<DashboardLayoutDefinition> get _activeLayouts {
    final result = layouts
        .where((item) => item.dashboardId == _dashboard.id)
        .toList();
    result.sort(
      (a, b) => ((a.data['order'] as int?) ?? 0).compareTo(
        (b.data['order'] as int?) ?? 0,
      ),
    );
    return result;
  }

  bool _enabled(int componentId) =>
      _activeLayouts.any((item) => item.componentId == componentId);

  String _titleFor(int componentId, String fallback) {
    final matches = _activeLayouts.where(
      (item) => item.componentId == componentId,
    );
    return matches.isEmpty ? fallback : matches.first.title;
  }

  Future<void> _chooseDashboard(BuildContext context) async {
    final selected = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Dashboard preference'),
        content: SizedBox(
          width: 560,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF7F8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Mock configuration mapped to dashboard_components, dashboard, dashboard_layouts, port_default_dashboard_preferences and user_dashboard_preferences.',
                  style: TextStyle(color: Color(0xFF41646C), fontSize: 11),
                ),
              ),
              const SizedBox(height: 14),
              ...dashboards.map((dashboard) {
                final componentCount = layouts
                    .where((item) => item.dashboardId == dashboard.id)
                    .length;
                final isPortDefault =
                    dashboard.id == portDefaultPreference.dashboardId;
                final selected = dashboard.id == userPreference.dashboardId;
                return Card(
                  color: selected ? const Color(0xFFE7F4F3) : null,
                  child: ListTile(
                    selected: selected,
                    leading: Icon(
                      selected
                          ? Icons.dashboard_customize_rounded
                          : Icons.dashboard_outlined,
                      color: const Color(0xFF0B737A),
                    ),
                    title: Text(
                      dashboard.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '$componentCount layout components${isPortDefault ? ' · Port default' : ''}',
                    ),
                    trailing: selected
                        ? const Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF0B737A),
                          )
                        : null,
                    onTap: () => Navigator.pop(context, dashboard.id),
                  ),
                );
              }),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
    if (selected != null && selected != userPreference.dashboardId) {
      onDashboardChanged(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final open = incidents
        .where((item) => item.currentStatus != IncidentStatus.resolved)
        .length;
    final activeTasks = tasks
        .where(
          (item) =>
              item.currentStatus == TaskStatus.pending ||
              item.currentStatus == TaskStatus.ongoing,
        )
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
                colors: [Color(0xFF0A5D65), Color(0xFF128A8C)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good afternoon, Port Administrator',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Current operational picture for Port Klang. All records are local mock data.',
                        style: TextStyle(
                          color: Color(0xFFD7F0F0),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Icon(
                      Icons.waves_rounded,
                      color: Color(0xFF8ED7D5),
                      size: 42,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _dashboard.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFDDE6EC)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.dashboard_customize_outlined,
                  color: Color(0xFF0B737A),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _dashboard.name,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        '${_activeLayouts.length} components · User preference for admin #${userPreference.userId}',
                        style: const TextStyle(
                          color: Color(0xFF71808E),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => _chooseDashboard(context),
                  icon: const Icon(Icons.tune_rounded, size: 18),
                  label: const Text('Customize dashboard'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final requestedColumns = constraints.maxWidth >= 1100
                  ? 4
                  : constraints.maxWidth >= 620
                  ? 2
                  : 1;
              final metricCount = [1, 2, 3, 4].where(_enabled).length;
              final columns = metricCount < requestedColumns
                  ? metricCount
                  : requestedColumns;
              final width =
                  (constraints.maxWidth - ((columns - 1) * 14)) / columns;
              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  if (_enabled(1))
                    MetricCard(
                      width: width,
                      label: _titleFor(1, 'Open incidents'),
                      value: '$open',
                      helper: '${incidents.length} total records',
                      icon: Icons.health_and_safety_outlined,
                      color: const Color(0xFFE55252),
                      onTap: () => onNavigate(AppSection.incidents),
                    ),
                  if (_enabled(2))
                    MetricCard(
                      width: width,
                      label: _titleFor(2, 'Active tasks'),
                      value: '$activeTasks',
                      helper: '${tasks.length} total tasks',
                      icon: Icons.pending_actions_outlined,
                      color: const Color(0xFFF09A36),
                      onTap: () => onNavigate(AppSection.tasks),
                    ),
                  if (_enabled(3))
                    MetricCard(
                      width: width,
                      label: _titleFor(3, 'Cargo records'),
                      value: '${cargos.length}',
                      helper: 'Schema-based catalogue',
                      icon: Icons.inventory_2_outlined,
                      color: const Color(0xFF397BC5),
                      onTap: () => onNavigate(AppSection.cargo),
                    ),
                  if (_enabled(4))
                    MetricCard(
                      width: width,
                      label: _titleFor(4, 'Vessel movements'),
                      value: '${movements.length}',
                      helper: 'Loading and unloading',
                      icon: Icons.directions_boat_outlined,
                      color: const Color(0xFF0B8D83),
                      onTap: () => onNavigate(AppSection.cargo),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          if (_enabled(5) || _enabled(6))
            LayoutBuilder(
              builder: (context, constraints) {
                final incidentCard = _RecentIncidents(
                  title: _titleFor(5, 'Recent incidents'),
                  incidents: incidents,
                  onViewAll: () => onNavigate(AppSection.incidents),
                );
                final taskCard = _TaskProgress(
                  title: _titleFor(6, 'Daily task progress'),
                  tasks: tasks,
                  onViewAll: () => onNavigate(AppSection.tasks),
                );
                if (!_enabled(5)) return taskCard;
                if (!_enabled(6)) return incidentCard;
                if (constraints.maxWidth < 900) {
                  return Column(
                    children: [
                      incidentCard,
                      const SizedBox(height: 16),
                      taskCard,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: incidentCard),
                    const SizedBox(width: 16),
                    Expanded(flex: 2, child: taskCard),
                  ],
                );
              },
            ),
          if (_enabled(7)) ...[
            const SizedBox(height: 20),
            SectionCard(
              title: _titleFor(7, 'Latest cargo movements'),
              subtitle: 'Based on onloading_labels and unloading_labels',
              child: HorizontalTable(
                table: DataTable(
                  columns: const [
                    DataColumn(label: Text('MOVEMENT')),
                    DataColumn(label: Text('VESSEL')),
                    DataColumn(label: Text('SHIPPING LABEL')),
                    DataColumn(label: Text('CARGO ITEMS')),
                    DataColumn(label: Text('CREATED AT')),
                    DataColumn(label: Text('REMARKS')),
                  ],
                  rows: movements
                      .map(
                        (movement) => DataRow(
                          cells: [
                            DataCell(
                              StatusChip(
                                label: movement.type.label,
                                color: movement.type.color,
                              ),
                            ),
                            DataCell(Text(movement.vesselName)),
                            DataCell(Text('SHP-${movement.shippingLabelId}')),
                            DataCell(Text('${movement.items.length}')),
                            DataCell(Text(formatDateTime(movement.createdAt))),
                            DataCell(Text(movement.remarks ?? '—')),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RecentIncidents extends StatelessWidget {
  const _RecentIncidents({
    required this.title,
    required this.incidents,
    required this.onViewAll,
  });
  final String title;
  final List<Incident> incidents;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final sorted = [...incidents]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return SectionCard(
      title: title,
      subtitle: 'Current status comes from the latest incident log',
      action: TextButton(onPressed: onViewAll, child: const Text('View all')),
      child: Column(
        children: sorted
            .take(4)
            .map(
              (incident) => Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFFEDF1F5))),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 7,
                      height: 38,
                      decoration: BoxDecoration(
                        color: incident.currentStatus.color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'INC-${incident.id} · ${incident.location}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            incident.description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF71808E),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    StatusChip(
                      label: incident.currentStatus.label,
                      color: incident.currentStatus.color,
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _TaskProgress extends StatelessWidget {
  const _TaskProgress({
    required this.title,
    required this.tasks,
    required this.onViewAll,
  });
  final String title;
  final List<PortTask> tasks;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final completed = tasks
        .where((t) => t.currentStatus == TaskStatus.completed)
        .length;
    final progress = tasks.isEmpty ? 0.0 : completed / tasks.length;
    return SectionCard(
      title: title,
      subtitle: 'Status is derived from each task\'s latest log',
      action: TextButton(onPressed: onViewAll, child: const Text('Manage')),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                '$completed / ${tasks.length}',
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text('${(progress * 100).round()}%'),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(value: progress, minHeight: 9),
          ),
          const SizedBox(height: 20),
          ...TaskStatus.values.map((status) {
            final count = tasks.where((t) => t.currentStatus == status).length;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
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
            );
          }),
        ],
      ),
    );
  }
}
