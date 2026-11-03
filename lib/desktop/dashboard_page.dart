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
    required this.onNavigate,
  });

  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<Cargo> cargos;
  final List<CargoMovement> movements;
  final ValueChanged<AppSection> onNavigate;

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
            child: const Row(
              children: [
                Expanded(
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
                Icon(Icons.waves_rounded, color: Color(0xFF8ED7D5), size: 54),
              ],
            ),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 1100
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
                  MetricCard(
                    width: width,
                    label: 'Open incidents',
                    value: '$open',
                    helper: '${incidents.length} total records',
                    icon: Icons.health_and_safety_outlined,
                    color: const Color(0xFFE55252),
                    onTap: () => onNavigate(AppSection.incidents),
                  ),
                  MetricCard(
                    width: width,
                    label: 'Active tasks',
                    value: '$activeTasks',
                    helper: '${tasks.length} total tasks',
                    icon: Icons.pending_actions_outlined,
                    color: const Color(0xFFF09A36),
                    onTap: () => onNavigate(AppSection.tasks),
                  ),
                  MetricCard(
                    width: width,
                    label: 'Cargo records',
                    value: '${cargos.length}',
                    helper: 'Schema-based catalogue',
                    icon: Icons.inventory_2_outlined,
                    color: const Color(0xFF397BC5),
                    onTap: () => onNavigate(AppSection.cargo),
                  ),
                  MetricCard(
                    width: width,
                    label: 'Vessel movements',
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
          LayoutBuilder(
            builder: (context, constraints) {
              final incidentCard = _RecentIncidents(
                incidents: incidents,
                onViewAll: () => onNavigate(AppSection.incidents),
              );
              final taskCard = _TaskProgress(
                tasks: tasks,
                onViewAll: () => onNavigate(AppSection.tasks),
              );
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
          const SizedBox(height: 20),
          SectionCard(
            title: 'Latest cargo movements',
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
      ),
    );
  }
}

class _RecentIncidents extends StatelessWidget {
  const _RecentIncidents({required this.incidents, required this.onViewAll});
  final List<Incident> incidents;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final sorted = [...incidents]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return SectionCard(
      title: 'Recent incidents',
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
  const _TaskProgress({required this.tasks, required this.onViewAll});
  final List<PortTask> tasks;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final completed = tasks
        .where((t) => t.currentStatus == TaskStatus.completed)
        .length;
    final progress = tasks.isEmpty ? 0.0 : completed / tasks.length;
    return SectionCard(
      title: 'Daily task progress',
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
