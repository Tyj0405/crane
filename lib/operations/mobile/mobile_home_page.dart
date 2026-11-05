import 'package:flutter/material.dart';

import '../models.dart';
import 'mobile_common.dart';
import 'mobile_shell.dart';

class MobileHomePage extends StatelessWidget {
  const MobileHomePage({
    super.key,
    required this.staffId,
    required this.incidents,
    required this.tasks,
    required this.movements,
    required this.onNavigate,
  });

  final int staffId;
  final List<Incident> incidents;
  final List<PortTask> tasks;
  final List<CargoMovement> movements;
  final ValueChanged<MobileSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    final myTasks = tasks.where((item) => item.userId == staffId).toList();
    final myIncidents = incidents
        .where((item) => item.createdBy == staffId)
        .toList();
    final activeTasks = myTasks
        .where(
          (item) =>
              item.currentStatus == TaskStatus.pending ||
              item.currentStatus == TaskStatus.ongoing,
        )
        .length;
    final openIncidents = myIncidents
        .where((item) => item.currentStatus != IncidentStatus.resolved)
        .length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0A626B), Color(0xFF159396)],
              ),
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, Nur Aisyah',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Your field operations snapshot for Port Klang',
                  style: TextStyle(color: Color(0xFFD4EEEE), fontSize: 11),
                ),
                SizedBox(height: 14),
                MobileMockNotice(
                  message: 'Mobile prototype · changes stay in memory only.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _SummaryTile(
                  label: 'Cargo',
                  value: '${movements.length}',
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFF397BC5),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SummaryTile(
                  label: 'My tasks',
                  value: '$activeTasks',
                  icon: Icons.task_alt_outlined,
                  color: const Color(0xFF0B8D83),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SummaryTile(
                  label: 'Incidents',
                  value: '$openIncidents',
                  icon: Icons.warning_amber_rounded,
                  color: const Color(0xFFF09A36),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          MobileSectionCard(
            title: 'Quick actions',
            child: Row(
              children: [
                Expanded(
                  child: _QuickAction(
                    icon: Icons.add_alert_outlined,
                    label: 'Report incident',
                    onTap: () => onNavigate(MobileSection.incidents),
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.edit_note_rounded,
                    label: 'Update task',
                    onTap: () => onNavigate(MobileSection.tasks),
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.sync_alt_rounded,
                    label: 'Cargo update',
                    onTap: () => onNavigate(MobileSection.cargo),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          MobileSectionCard(
            title: 'Cargo activities',
            subtitle: 'Latest onloading and unloading records',
            action: TextButton(
              onPressed: () => onNavigate(MobileSection.cargo),
              child: const Text('View all'),
            ),
            child: Column(
              children: movements.take(2).map((movement) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 11),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: movement.type.color.withValues(alpha: 0.11),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.local_shipping_outlined,
                          color: movement.type.color,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movement.items
                                  .map((item) => item.cargoName)
                                  .join(', '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              movement.vesselName,
                              style: const TextStyle(
                                color: Color(0xFF7A8995),
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                      MobileStatusPill(
                        label: movement.type.label,
                        color: movement.type.color,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          MobileSectionCard(
            title: 'Assigned task progress',
            subtitle: 'Tasks assigned to your staff account',
            action: TextButton(
              onPressed: () => onNavigate(MobileSection.tasks),
              child: const Text('View tasks'),
            ),
            child: myTasks.isEmpty
                ? const Text('No assigned tasks.')
                : Column(
                    children: myTasks.take(2).map((task) {
                      final progress = switch (task.currentStatus) {
                        TaskStatus.pending => 0.08,
                        TaskStatus.ongoing => 0.55,
                        TaskStatus.completed => 1.0,
                        TaskStatus.notCompleted => 0.0,
                      };
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    task.name,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                MobileStatusPill(
                                  label: task.currentStatus.label,
                                  color: task.currentStatus.color,
                                ),
                              ],
                            ),
                            const SizedBox(height: 7),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 6,
                                color: task.currentStatus.color,
                                backgroundColor: const Color(0xFFE6ECEF),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Due ${formatDateTime(task.endAt)} · visual progress derived from status',
                              style: const TextStyle(
                                color: Color(0xFF87939E),
                                fontSize: 8,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 19),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFF758391), fontSize: 9),
          ),
        ],
      ),
    ),
  );
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F7F8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF0B737A), size: 21),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    ),
  );
}
