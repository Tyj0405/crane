import 'package:flutter/material.dart';

import 'control/control_mock_data.dart';
import 'control/control_models.dart';
import 'control/desktop/control_access_page.dart';
import 'control/desktop/control_infrastructure_page.dart';
import 'control/desktop/control_organization_page.dart';
import 'control/desktop/control_vessels_page.dart';
import 'operations/desktop/cargo_page.dart';
import 'operations/desktop/incident_page.dart';
import 'operations/desktop/task_page.dart';
import 'operations/mobile/mobile_shell.dart';
import 'operations/mock_data.dart';
import 'operations/models.dart';
import 'system_dashboard_page.dart';
import 'system_map_page.dart';

enum HarbourSection {
  dashboard,
  map,
  terminals,
  wharfs,
  berths,
  anchorages,
  channels,
  storage,
  incidents,
  tasks,
  shippingLabels,
  requests,
  vessels,
  shipLog,
  cargo,
  companies,
  users,
  roles,
  policies,
}

extension HarbourSectionUi on HarbourSection {
  String get label => switch (this) {
    HarbourSection.dashboard => 'Dashboard',
    HarbourSection.map => 'Map',
    HarbourSection.terminals => 'Terminals',
    HarbourSection.wharfs => 'Wharfs',
    HarbourSection.berths => 'Berths',
    HarbourSection.anchorages => 'Anchorages',
    HarbourSection.channels => 'Channels',
    HarbourSection.storage => 'Storage',
    HarbourSection.incidents => 'Incidents',
    HarbourSection.tasks => 'Tasks',
    HarbourSection.shippingLabels => 'Shipping Labels',
    HarbourSection.requests => 'Requests',
    HarbourSection.vessels => 'Vessels',
    HarbourSection.shipLog => 'Ship Log',
    HarbourSection.cargo => 'Cargo',
    HarbourSection.companies => 'Companies',
    HarbourSection.users => 'Users',
    HarbourSection.roles => 'Roles',
    HarbourSection.policies => 'Policies',
  };

  String get subtitle => switch (this) {
    HarbourSection.dashboard =>
      'Unified overview of port, operations, entries and administration',
    HarbourSection.map =>
      'Schematic infrastructure and manually updated vessel positions',
    HarbourSection.terminals =>
      'Review terminal records, capacity and current usage',
    HarbourSection.wharfs => 'Review wharf records, capacity and allocation',
    HarbourSection.berths => 'Review berth records and vessel allocation',
    HarbourSection.anchorages =>
      'Review anchorage records and current capacity',
    HarbourSection.channels => 'Review navigation channel records and usage',
    HarbourSection.storage => 'Warehouses, container yards and liquid tanks',
    HarbourSection.incidents => 'Report, review and track port incidents',
    HarbourSection.tasks => 'Plan and monitor daily operational work',
    HarbourSection.shippingLabels =>
      'Shipping, onloading and unloading records',
    HarbourSection.requests => 'Review vessel arrival and port entry requests',
    HarbourSection.vessels => 'Manage registered vessels and navigation status',
    HarbourSection.shipLog => 'Review manual vessel movement status history',
    HarbourSection.cargo => 'Manage cargo records and linked containers',
    HarbourSection.companies =>
      'Manage tenant accounts and registered company profiles',
    HarbourSection.users => 'Manage users and authentication methods',
    HarbourSection.roles => 'Manage roles and user assignments',
    HarbourSection.policies => 'Manage resource access policies',
  };

  IconData get icon => switch (this) {
    HarbourSection.dashboard => Icons.grid_view_rounded,
    HarbourSection.map => Icons.map_outlined,
    HarbourSection.terminals => Icons.account_tree_outlined,
    HarbourSection.wharfs => Icons.dock_outlined,
    HarbourSection.berths => Icons.anchor_outlined,
    HarbourSection.anchorages => Icons.waves_outlined,
    HarbourSection.channels => Icons.water_rounded,
    HarbourSection.storage => Icons.warehouse_outlined,
    HarbourSection.incidents => Icons.health_and_safety_outlined,
    HarbourSection.tasks => Icons.task_alt_rounded,
    HarbourSection.shippingLabels => Icons.local_shipping_outlined,
    HarbourSection.requests => Icons.fact_check_outlined,
    HarbourSection.vessels => Icons.directions_boat_outlined,
    HarbourSection.shipLog => Icons.history_rounded,
    HarbourSection.cargo => Icons.inventory_2_outlined,
    HarbourSection.companies => Icons.apartment_rounded,
    HarbourSection.users => Icons.manage_accounts_outlined,
    HarbourSection.roles => Icons.shield_outlined,
    HarbourSection.policies => Icons.policy_outlined,
  };
}

class UnifiedHarbourShell extends StatefulWidget {
  const UnifiedHarbourShell({super.key});

  @override
  State<UnifiedHarbourShell> createState() => _UnifiedHarbourShellState();
}

class _UnifiedHarbourShellState extends State<UnifiedHarbourShell> {
  HarbourSection _section = HarbourSection.dashboard;
  late List<Incident> _incidents;
  late List<PortTask> _tasks;
  late List<Cargo> _cargos;
  late List<CargoContainer> _containers;
  late List<ShippingLabel> _shippingLabels;
  late List<CargoMovement> _movements;
  late List<VesselRecord> _vessels;
  late List<PortEntryRequestRecord> _entryRequests;

  @override
  void initState() {
    super.initState();
    _incidents = MockData.incidents();
    _tasks = MockData.tasks();
    _cargos = [...MockData.cargos];
    _containers = [...MockData.containers];
    _shippingLabels = [...MockData.shippingLabels];
    _movements = [...MockData.movements];
    _vessels = [...ControlMockData.vessels];
    _entryRequests = [...ControlMockData.entryRequests];
  }

  void _select(HarbourSection value) => setState(() => _section = value);

  void _addIncident(Incident value) {
    setState(() => _incidents = [value, ..._incidents]);
  }

  void _addIncidentLog(Incident incident, IncidentLog log) {
    final index = _incidents.indexWhere((item) => item.id == incident.id);
    if (index < 0) return;
    setState(() {
      _incidents = [..._incidents]
        ..[index] = incident.copyWith(logs: [...incident.logs, log]);
    });
  }

  void _addTask(PortTask value) {
    setState(() => _tasks = [value, ..._tasks]);
  }

  void _addTaskLog(PortTask task, TaskLog log) {
    final index = _tasks.indexWhere((item) => item.id == task.id);
    if (index < 0) return;
    setState(() {
      _tasks = [..._tasks]..[index] = task.copyWith(logs: [...task.logs, log]);
    });
  }

  void _createCargo(Cargo value) {
    setState(() => _cargos = [value, ..._cargos]);
  }

  void _updateCargo(Cargo value) {
    final index = _cargos.indexWhere((item) => item.id == value.id);
    if (index < 0) return;
    setState(() => _cargos = [..._cargos]..[index] = value);
  }

  void _saveContainer(CargoContainer value) {
    final index = _containers.indexWhere((item) => item.id == value.id);
    setState(() {
      if (index < 0) {
        _containers = [value, ..._containers];
      } else {
        _containers = [..._containers]..[index] = value;
      }
    });
  }

  void _createShippingLabel(ShippingLabel value) {
    setState(() => _shippingLabels = [value, ..._shippingLabels]);
  }

  void _recordCargoMovement(CargoMovement value) {
    setState(() => _movements = [value, ..._movements]);
  }

  void _updateVessel(VesselRecord value) {
    final index = _vessels.indexWhere((item) => item.id == value.id);
    if (index < 0) return;
    setState(() => _vessels = [..._vessels]..[index] = value);
  }

  void _updateRequestStatus(int id, EntryRequestStatus status) {
    final index = _entryRequests.indexWhere((item) => item.id == id);
    if (index < 0) return;
    setState(() {
      _entryRequests = [..._entryRequests]
        ..[index] = _entryRequests[index].copyWith(status: status);
    });
  }

  List<InfrastructureRecord> _infrastructureOf(String type) => ControlMockData
      .infrastructures
      .where((record) => record.type == type)
      .toList();

  List<InfrastructureRecord> _infrastructureWhere(Set<String> types) =>
      ControlMockData.infrastructures
          .where((record) => types.contains(record.type))
          .toList();

  Widget _page() => switch (_section) {
    HarbourSection.dashboard => SystemDashboardPage(
      incidents: _incidents,
      tasks: _tasks,
      cargos: _cargos,
      companies: ControlMockData.companies,
      users: ControlMockData.users,
      infrastructures: ControlMockData.infrastructures,
      vessels: _vessels,
      entryRequests: _entryRequests,
      onOpenIncidents: () => _select(HarbourSection.incidents),
      onOpenTasks: () => _select(HarbourSection.tasks),
      onOpenRequests: () => _select(HarbourSection.requests),
      onOpenVessels: () => _select(HarbourSection.vessels),
      onOpenCargo: () => _select(HarbourSection.cargo),
    ),
    HarbourSection.map => SystemMapPage(
      infrastructures: ControlMockData.infrastructures,
      vessels: _vessels,
    ),
    HarbourSection.terminals => ControlInfrastructurePage(
      key: const ValueKey('terminal-records'),
      infrastructures: _infrastructureOf('Terminal'),
      vessels: _vessels,
    ),
    HarbourSection.wharfs => ControlInfrastructurePage(
      key: const ValueKey('wharf-records'),
      infrastructures: _infrastructureOf('Wharf'),
      vessels: _vessels,
    ),
    HarbourSection.berths => ControlInfrastructurePage(
      key: const ValueKey('berth-records'),
      infrastructures: _infrastructureOf('Berth'),
      vessels: _vessels,
    ),
    HarbourSection.anchorages => ControlInfrastructurePage(
      key: const ValueKey('anchorage-records'),
      infrastructures: _infrastructureOf('Anchorage'),
      vessels: _vessels,
    ),
    HarbourSection.channels => ControlInfrastructurePage(
      key: const ValueKey('channel-records'),
      infrastructures: _infrastructureOf('Channel'),
      vessels: _vessels,
    ),
    HarbourSection.storage => ControlInfrastructurePage(
      key: const ValueKey('storage-records'),
      infrastructures: _infrastructureWhere({
        'Warehouse',
        'Container Yard',
        'Liquid Tank',
      }),
      vessels: _vessels,
    ),
    HarbourSection.incidents => IncidentPage(
      incidents: _incidents,
      onCreate: _addIncident,
      onAddLog: _addIncidentLog,
    ),
    HarbourSection.tasks => TaskPage(
      tasks: _tasks,
      onCreate: _addTask,
      onAddLog: _addTaskLog,
    ),
    HarbourSection.shippingLabels => CargoPage(
      key: const ValueKey('shipping-labels-page'),
      cargos: _cargos,
      containers: _containers,
      labels: _shippingLabels,
      movements: _movements,
      onCreateShippingLabel: _createShippingLabel,
      availableViews: const [CargoView.shippingLabels, CargoView.movements],
      initialView: CargoView.shippingLabels,
    ),
    HarbourSection.requests => ControlEntryRequestsPage(
      entryRequests: _entryRequests,
      onRequestStatusChanged: _updateRequestStatus,
    ),
    HarbourSection.vessels => ControlRegisteredVesselsPage(
      vessels: _vessels,
      onVesselChanged: _updateVessel,
    ),
    HarbourSection.shipLog => ControlShipLogPage(vessels: _vessels),
    HarbourSection.cargo => CargoPage(
      key: const ValueKey('cargo-and-containers-page'),
      cargos: _cargos,
      containers: _containers,
      labels: _shippingLabels,
      movements: _movements,
      onCreateCargo: _createCargo,
      onUpdateCargo: _updateCargo,
      onSaveContainer: _saveContainer,
      availableViews: const [CargoView.catalogue, CargoView.containers],
      initialView: CargoView.catalogue,
    ),
    HarbourSection.companies => ControlOrganizationPage(
      tenants: ControlMockData.tenants,
      companies: ControlMockData.companies,
    ),
    HarbourSection.users => ControlAccessPage(
      users: ControlMockData.users,
      roles: ControlMockData.roles,
      initialView: AccessView.users,
      showSwitcher: false,
    ),
    HarbourSection.roles => ControlAccessPage(
      users: ControlMockData.users,
      roles: ControlMockData.roles,
      initialView: AccessView.roles,
      showSwitcher: false,
    ),
    HarbourSection.policies => ControlAccessPage(
      users: ControlMockData.users,
      roles: ControlMockData.roles,
      initialView: AccessView.policies,
      showSwitcher: false,
    ),
  };

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth < 800) {
        return MobileOperationsShell(
          incidents: _incidents,
          tasks: _tasks,
          cargos: _cargos,
          shippingLabels: _shippingLabels,
          movements: _movements,
          onCreateIncident: _addIncident,
          onAddIncidentLog: _addIncidentLog,
          onAddTaskLog: _addTaskLog,
          onCreateMovement: _recordCargoMovement,
        );
      }

      return Scaffold(
        body: Row(
          children: [
            _HarbourNavigation(selected: _section, onSelected: _select),
            Expanded(
              child: Column(
                children: [
                  _PageHeader(section: _section),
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
        ),
      );
    },
  );
}

class _HarbourNavigation extends StatefulWidget {
  const _HarbourNavigation({required this.selected, required this.onSelected});

  final HarbourSection selected;
  final ValueChanged<HarbourSection> onSelected;

  @override
  State<_HarbourNavigation> createState() => _HarbourNavigationState();
}

class _HarbourNavigationState extends State<_HarbourNavigation> {
  bool _portExpanded = false;
  bool _activitiesExpanded = false;
  bool _arrivalsExpanded = false;
  bool _usersExpanded = false;

  @override
  void didUpdateWidget(covariant _HarbourNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _expandGroupContaining(widget.selected);
    }
  }

  void _expandGroupContaining(HarbourSection section) {
    if ({
      HarbourSection.terminals,
      HarbourSection.wharfs,
      HarbourSection.berths,
      HarbourSection.anchorages,
      HarbourSection.channels,
      HarbourSection.storage,
    }.contains(section)) {
      _portExpanded = true;
    } else if ({
      HarbourSection.incidents,
      HarbourSection.tasks,
    }.contains(section)) {
      _activitiesExpanded = true;
    } else if ({
      HarbourSection.shippingLabels,
      HarbourSection.requests,
    }.contains(section)) {
      _arrivalsExpanded = true;
    } else if ({
      HarbourSection.users,
      HarbourSection.roles,
      HarbourSection.policies,
    }.contains(section)) {
      _usersExpanded = true;
    }
  }

  Widget _item(HarbourSection section, {bool nested = false}) =>
      _NavigationItem(
        section: section,
        selected: widget.selected,
        onSelected: widget.onSelected,
        nested: nested,
      );

  @override
  Widget build(BuildContext context) => Container(
    width: 260,
    color: const Color(0xFF0A2033),
    child: SafeArea(
      child: Column(
        children: [
          const _BrandHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _item(HarbourSection.dashboard),
                  _item(HarbourSection.map),
                  _NavigationGroupLabel(
                    label: 'PORT',
                    icon: Icons.anchor_outlined,
                    expanded: _portExpanded,
                    onTap: () => setState(() => _portExpanded = !_portExpanded),
                  ),
                  if (_portExpanded) ...[
                    _item(HarbourSection.terminals, nested: true),
                    _item(HarbourSection.wharfs, nested: true),
                    _item(HarbourSection.berths, nested: true),
                    _item(HarbourSection.anchorages, nested: true),
                    _item(HarbourSection.channels, nested: true),
                    _item(HarbourSection.storage, nested: true),
                  ],
                  _NavigationGroupLabel(
                    label: 'ACTIVITIES',
                    icon: Icons.settings_suggest_outlined,
                    expanded: _activitiesExpanded,
                    onTap: () => setState(
                      () => _activitiesExpanded = !_activitiesExpanded,
                    ),
                  ),
                  if (_activitiesExpanded) ...[
                    _item(HarbourSection.incidents, nested: true),
                    _item(HarbourSection.tasks, nested: true),
                  ],
                  _NavigationGroupLabel(
                    label: 'ARRIVALS',
                    icon: Icons.login_rounded,
                    expanded: _arrivalsExpanded,
                    onTap: () =>
                        setState(() => _arrivalsExpanded = !_arrivalsExpanded),
                  ),
                  if (_arrivalsExpanded) ...[
                    _item(HarbourSection.shippingLabels, nested: true),
                    _item(HarbourSection.requests, nested: true),
                  ],
                  const SizedBox(height: 8),
                  _item(HarbourSection.vessels),
                  _item(HarbourSection.shipLog, nested: true),
                  _item(HarbourSection.cargo),
                  _item(HarbourSection.companies),
                  _NavigationGroupLabel(
                    label: 'USERS',
                    icon: Icons.manage_accounts_outlined,
                    expanded: _usersExpanded,
                    onTap: () =>
                        setState(() => _usersExpanded = !_usersExpanded),
                  ),
                  if (_usersExpanded) ...[
                    _item(HarbourSection.users, nested: true),
                    _item(HarbourSection.roles, nested: true),
                    _item(HarbourSection.policies, nested: true),
                  ],
                ],
              ),
            ),
          ),
          const _SignedInUser(),
        ],
      ),
    ),
  );
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 82,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFF16A3A8),
              borderRadius: BorderRadius.all(Radius.circular(13)),
            ),
            child: SizedBox(
              width: 43,
              height: 43,
              child: Icon(Icons.anchor_rounded, color: Colors.white),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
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
                  'MANAGEMENT SYSTEM',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF89A0B3),
                    fontSize: 9,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _NavigationGroupLabel extends StatelessWidget {
  const _NavigationGroupLabel({
    required this.label,
    required this.icon,
    required this.expanded,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      key: ValueKey('nav-group-${label.toLowerCase()}'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 14, 8, 8),
        child: Row(
          children: [
            Icon(icon, size: 15, color: const Color(0xFF6F889C)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF7890A3),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            AnimatedRotation(
              turns: expanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 160),
              child: const Icon(
                Icons.expand_more_rounded,
                size: 17,
                color: Color(0xFF6F889C),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.section,
    required this.selected,
    required this.onSelected,
    this.nested = false,
  });

  final HarbourSection section;
  final HarbourSection selected;
  final ValueChanged<HarbourSection> onSelected;
  final bool nested;

  @override
  Widget build(BuildContext context) {
    final active = section == selected;
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Material(
        color: active ? const Color(0xFF123F52) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          key: ValueKey('nav-${section.name}'),
          onTap: () => onSelected(section),
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            height: 43,
            child: Row(
              children: [
                SizedBox(width: nested ? 25 : 12),
                Icon(
                  section.icon,
                  size: 19,
                  color: active
                      ? const Color(0xFF50D2CF)
                      : const Color(0xFFA2B3C2),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    section.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: active ? Colors.white : const Color(0xFFC3CFD9),
                      fontSize: 13,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SignedInUser extends StatelessWidget {
  const _SignedInUser();

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(14, 6, 14, 14),
    padding: const EdgeInsets.all(11),
    decoration: BoxDecoration(
      color: const Color(0xFF102C42),
      borderRadius: BorderRadius.circular(13),
    ),
    child: const Row(
      children: [
        CircleAvatar(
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
        SizedBox(width: 10),
        Expanded(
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
                style: TextStyle(color: Color(0xFF89A0B3), fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _PageHeader extends StatelessWidget {
  const _PageHeader({required this.section});

  final HarbourSection section;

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
          tooltip: 'Notifications placeholder',
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Notification integration pending.')),
          ),
          icon: const Badge(child: Icon(Icons.notifications_none_rounded)),
        ),
      ],
    ),
  );
}
