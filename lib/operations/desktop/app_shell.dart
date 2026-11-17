import 'package:flutter/material.dart';

import '../mock_data.dart';
import '../models.dart';
import '../mobile/mobile_shell.dart';
import 'cargo_page.dart';
import 'dashboard_page.dart';
import 'incident_page.dart';
import 'notifications_page.dart';
import 'reports_page.dart';
import 'task_page.dart';

enum AppSection { dashboard, incidents, tasks, cargo, reports, notifications }

extension AppSectionUi on AppSection {
  String get label => switch (this) {
    AppSection.dashboard => 'Dashboard',
    AppSection.incidents => 'Incident Management',
    AppSection.tasks => 'Daily Task Management',
    AppSection.cargo => 'Cargo Operations',
    AppSection.reports => 'Operational Reports',
    AppSection.notifications => 'Notifications',
  };

  String get shortLabel => switch (this) {
    AppSection.dashboard => 'Dashboard',
    AppSection.incidents => 'Incidents',
    AppSection.tasks => 'Daily Tasks',
    AppSection.cargo => 'Cargo',
    AppSection.reports => 'Reports',
    AppSection.notifications => 'Notifications',
  };

  String get subtitle => switch (this) {
    AppSection.dashboard => 'Live overview from local mock records',
    AppSection.incidents => 'Report, review and track port incidents',
    AppSection.tasks => 'Plan and monitor daily operational work',
    AppSection.cargo => 'Review cargo, shipping and vessel movements',
    AppSection.reports => 'Generate and review daily operational reports',
    AppSection.notifications => 'Notification integration placeholder',
  };

  IconData get icon => switch (this) {
    AppSection.dashboard => Icons.grid_view_rounded,
    AppSection.incidents => Icons.health_and_safety_outlined,
    AppSection.tasks => Icons.task_alt_rounded,
    AppSection.cargo => Icons.inventory_2_outlined,
    AppSection.reports => Icons.assessment_outlined,
    AppSection.notifications => Icons.notifications_none_rounded,
  };
}

class OperationsShell extends StatefulWidget {
  const OperationsShell({super.key, this.onSwitchWorkspace});

  final VoidCallback? onSwitchWorkspace;

  @override
  State<OperationsShell> createState() => _OperationsShellState();
}

class _OperationsShellState extends State<OperationsShell> {
  AppSection _section = AppSection.dashboard;
  late List<Incident> _incidents;
  late List<PortTask> _tasks;
  late List<CargoMovement> _movements;
  late int _selectedDashboardId;

  @override
  void initState() {
    super.initState();
    _incidents = MockData.incidents();
    _tasks = MockData.tasks();
    _movements = [...MockData.movements];
    _selectedDashboardId = MockData.userDashboardPreference.dashboardId;
  }

  void _addIncident(Incident value) =>
      setState(() => _incidents = [value, ..._incidents]);

  void _addIncidentLog(Incident incident, IncidentLog log) {
    final index = _incidents.indexWhere((item) => item.id == incident.id);
    if (index < 0) return;
    setState(() {
      _incidents = [..._incidents]
        ..[index] = incident.copyWith(logs: [...incident.logs, log]);
    });
  }

  void _editIncident(IncidentEdit value) {
    final index = _incidents.indexWhere(
      (incident) => incident.id == value.incidentId,
    );
    if (index < 0) return;
    final current = _incidents[index];
    final locationId = value.specificLocationId;
    setState(() {
      _incidents = [..._incidents]
        ..[index] = Incident(
          id: current.id,
          description: value.description,
          berthId: value.locationType == IncidentLocationType.berth
              ? locationId
              : null,
          berthName: value.locationType == IncidentLocationType.berth
              ? 'Berth #$locationId'
              : null,
          wharfId: value.locationType == IncidentLocationType.wharf
              ? locationId
              : null,
          wharfName: value.locationType == IncidentLocationType.wharf
              ? 'Wharf #$locationId'
              : null,
          terminalId: value.locationType == IncidentLocationType.terminal
              ? locationId
              : null,
          terminalName: value.locationType == IncidentLocationType.terminal
              ? 'Terminal #$locationId'
              : null,
          portId: value.portId,
          portName: value.portId == current.portId
              ? current.portName
              : 'Port #${value.portId}',
          createdBy: current.createdBy,
          createdByName: current.createdByName,
          createdAt: current.createdAt,
          logs: current.logs,
          latestStatus: current.latestStatus,
          serverEvidenceCount: current.serverEvidenceCount,
          pendingImages: current.pendingImages,
        );
    });
  }

  void _addTask(PortTask value) => setState(() => _tasks = [value, ..._tasks]);

  void _addTaskLog(PortTask task, TaskLog log) {
    final index = _tasks.indexWhere((item) => item.id == task.id);
    if (index < 0) return;
    setState(() {
      _tasks = [..._tasks]..[index] = task.copyWith(logs: [...task.logs, log]);
    });
  }

  void _assignTasks(Set<int> taskIds, int assignedUserId, String assigneeName) {
    setState(() {
      _tasks = _tasks
          .map(
            (task) => taskIds.contains(task.id)
                ? task.copyWith(
                    userId: assignedUserId,
                    assigneeName: assigneeName,
                  )
                : task,
          )
          .toList();
    });
  }

  Future<void> _addMovement(CargoMovement movement) async {
    setState(() => _movements = [movement, ..._movements]);
  }

  Widget _page() => switch (_section) {
    AppSection.dashboard => DashboardPage(
      incidents: _incidents,
      tasks: _tasks,
      cargos: MockData.cargos,
      movements: _movements,
      dashboards: MockData.dashboards,
      components: MockData.dashboardComponents,
      layouts: MockData.dashboardLayouts,
      portDefaultPreference: MockData.portDefaultDashboardPreference,
      userPreference: UserDashboardPreference(
        userId: MockData.userDashboardPreference.userId,
        dashboardId: _selectedDashboardId,
      ),
      onDashboardChanged: (value) =>
          setState(() => _selectedDashboardId = value),
      onNavigate: (value) => setState(() => _section = value),
    ),
    AppSection.incidents => IncidentPage(
      incidents: _incidents,
      onCreate: _addIncident,
      onEdit: _editIncident,
      onAddLog: _addIncidentLog,
      onViewFile: (_) async =>
          throw StateError('File preview is unavailable in local mock mode.'),
    ),
    AppSection.tasks => TaskPage(
      tasks: _tasks,
      onCreate: _addTask,
      onAddLog: _addTaskLog,
      onAssign: _assignTasks,
    ),
    AppSection.cargo => CargoPage(
      cargos: MockData.cargos,
      containers: MockData.containers,
      labels: MockData.shippingLabels,
      movements: _movements,
    ),
    AppSection.reports => ReportsPage(
      incidents: _incidents,
      tasks: _tasks,
      cargos: MockData.cargos,
      movements: _movements,
    ),
    AppSection.notifications => const NotificationsPage(),
  };

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth < 700) {
        return MobileOperationsShell(
          incidents: _incidents,
          tasks: _tasks,
          cargos: MockData.cargos,
          shippingLabels: MockData.shippingLabels,
          movements: _movements,
          staffId: 201,
          onCreateIncident: _addIncident,
          onAddIncidentLog: _addIncidentLog,
          onAddTaskLog: _addTaskLog,
          onCreateMovement: _addMovement,
          onSwitchWorkspace: widget.onSwitchWorkspace,
        );
      }

      return Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final expanded = constraints.maxWidth >= 1080;
            return Row(
              children: [
                _SideNavigation(
                  expanded: expanded,
                  selected: _section,
                  onSelected: (value) => setState(() => _section = value),
                ),
                Expanded(
                  child: Column(
                    children: [
                      _PageHeader(
                        section: _section,
                        onSwitchWorkspace: widget.onSwitchWorkspace,
                      ),
                      Expanded(
                        child: KeyedSubtree(
                          key: ValueKey(_section),
                          child: _page(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}

class _SideNavigation extends StatelessWidget {
  const _SideNavigation({
    required this.expanded,
    required this.selected,
    required this.onSelected,
  });

  final bool expanded;
  final AppSection selected;
  final ValueChanged<AppSection> onSelected;

  @override
  Widget build(BuildContext context) => Container(
    width: expanded ? 250 : 82,
    color: const Color(0xFF0A2033),
    padding: EdgeInsets.symmetric(horizontal: expanded ? 16 : 12),
    child: SafeArea(
      child: Column(
        children: [
          SizedBox(
            height: 86,
            child: Row(
              mainAxisAlignment: expanded
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF16A3A8),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(Icons.anchor_rounded, color: Colors.white),
                ),
                if (expanded) ...[
                  const SizedBox(width: 12),
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'HARBOUR',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        'PORT OPERATIONS',
                        style: TextStyle(
                          color: Color(0xFF89A0B3),
                          fontSize: 9,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (expanded)
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'WORKSPACE',
                  style: TextStyle(
                    color: Color(0xFF6F889C),
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                    letterSpacing: 1.3,
                  ),
                ),
              ),
            )
          else
            const SizedBox(height: 22),
          ...AppSection.values.map(
            (section) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Tooltip(
                message: expanded ? '' : section.shortLabel,
                child: Material(
                  color: selected == section
                      ? const Color(0xFF123F52)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                  child: InkWell(
                    key: ValueKey('nav-${section.name}'),
                    onTap: () => onSelected(section),
                    borderRadius: BorderRadius.circular(11),
                    child: SizedBox(
                      height: 47,
                      child: Row(
                        mainAxisAlignment: expanded
                            ? MainAxisAlignment.start
                            : MainAxisAlignment.center,
                        children: [
                          if (expanded) const SizedBox(width: 13),
                          Icon(
                            section.icon,
                            color: selected == section
                                ? const Color(0xFF50D2CF)
                                : const Color(0xFFA2B3C2),
                            size: 21,
                          ),
                          if (expanded) ...[
                            const SizedBox(width: 13),
                            Expanded(
                              child: Text(
                                section.shortLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: selected == section
                                      ? Colors.white
                                      : const Color(0xFFC3CFD9),
                                  fontWeight: selected == section
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Spacer(),
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: EdgeInsets.all(expanded ? 12 : 8),
            decoration: BoxDecoration(
              color: const Color(0xFF102C42),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              mainAxisAlignment: expanded
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: Color(0xFFDBEEF0),
                  child: Text(
                    'PA',
                    style: TextStyle(
                      color: Color(0xFF0B6E75),
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
                if (expanded) ...[
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Port Administrator',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        Text(
                          'Westport Terminal',
                          style: TextStyle(
                            color: Color(0xFF89A0B3),
                            fontSize: 10,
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
  );
}

class _PageHeader extends StatelessWidget {
  const _PageHeader({required this.section, this.onSwitchWorkspace});
  final AppSection section;
  final VoidCallback? onSwitchWorkspace;

  @override
  Widget build(BuildContext context) => Container(
    height: 82,
    padding: const EdgeInsets.symmetric(horizontal: 28),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: Color(0xFFE4EAF1))),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                section.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF162636),
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                section.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Color(0xFF738292), fontSize: 12),
              ),
            ],
          ),
        ),
        if (onSwitchWorkspace != null) ...[
          OutlinedButton.icon(
            key: const ValueKey('switch-to-control'),
            onPressed: onSwitchWorkspace,
            icon: const Icon(Icons.shield_outlined, size: 18),
            label: const Text('Control & Safety'),
          ),
          const SizedBox(width: 12),
        ],
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F7F9),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFDCE6EA)),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 17,
                color: Color(0xFF0B6E75),
              ),
              SizedBox(width: 6),
              Text(
                'Port Klang · PKG',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        IconButton.filledTonal(
          tooltip: 'Mock data only',
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('This prototype uses local mock data.'),
            ),
          ),
          icon: const Icon(Icons.cloud_off_outlined, size: 20),
        ),
      ],
    ),
  );
}
