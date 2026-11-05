import 'package:flutter/material.dart';

import '../control_models.dart';
import 'control_access_page.dart';
import 'control_infrastructure_page.dart';
import 'control_organization_page.dart';
import 'control_overview_page.dart';
import 'control_shipper_page.dart';
import 'control_vessels_page.dart';

enum ControlDesktopSection {
  overview,
  organizations,
  access,
  infrastructure,
  vessels,
  shipperPortal,
}

extension ControlDesktopSectionUi on ControlDesktopSection {
  String get label => switch (this) {
    ControlDesktopSection.overview => 'Control Overview',
    ControlDesktopSection.organizations => 'Tenant & Companies',
    ControlDesktopSection.access => 'Users & Access Control',
    ControlDesktopSection.infrastructure => 'Port Infrastructure',
    ControlDesktopSection.vessels => 'Vessels & Port Entry',
    ControlDesktopSection.shipperPortal => 'Shipper Portal Preview',
  };

  String get subtitle => switch (this) {
    ControlDesktopSection.overview =>
      'Current port-control records from local mock data',
    ControlDesktopSection.organizations =>
      'Manage tenant identity and external company profiles',
    ControlDesktopSection.access =>
      'Manage tenant users, authentication, roles and policies',
    ControlDesktopSection.infrastructure =>
      'Maintain infrastructure records, limits and schematic mapping',
    ControlDesktopSection.vessels =>
      'Review vessels, entry requests and manual traffic status',
    ControlDesktopSection.shipperPortal =>
      'Preview the external shipping-company experience',
  };

  IconData get icon => switch (this) {
    ControlDesktopSection.overview => Icons.dashboard_outlined,
    ControlDesktopSection.organizations => Icons.apartment_outlined,
    ControlDesktopSection.access => Icons.admin_panel_settings_outlined,
    ControlDesktopSection.infrastructure => Icons.account_tree_outlined,
    ControlDesktopSection.vessels => Icons.directions_boat_outlined,
    ControlDesktopSection.shipperPortal => Icons.open_in_new_rounded,
  };
}

class ControlDesktopShell extends StatefulWidget {
  const ControlDesktopShell({
    super.key,
    required this.tenants,
    required this.companies,
    required this.users,
    required this.roles,
    required this.infrastructures,
    required this.vessels,
    required this.entryRequests,
    required this.onVesselChanged,
    required this.onRequestStatusChanged,
    required this.onCreateRequest,
    this.onSwitchWorkspace,
  });

  final List<TenantRecord> tenants;
  final List<CompanyRecord> companies;
  final List<UserAccountRecord> users;
  final List<RoleRecord> roles;
  final List<InfrastructureRecord> infrastructures;
  final List<VesselRecord> vessels;
  final List<PortEntryRequestRecord> entryRequests;
  final ValueChanged<VesselRecord> onVesselChanged;
  final void Function(int, EntryRequestStatus) onRequestStatusChanged;
  final ValueChanged<PortEntryRequestRecord> onCreateRequest;
  final VoidCallback? onSwitchWorkspace;

  @override
  State<ControlDesktopShell> createState() => _ControlDesktopShellState();
}

class _ControlDesktopShellState extends State<ControlDesktopShell> {
  ControlDesktopSection _section = ControlDesktopSection.overview;

  Widget _page() => switch (_section) {
    ControlDesktopSection.overview => ControlOverviewPage(
      tenants: widget.tenants,
      companies: widget.companies,
      users: widget.users,
      infrastructures: widget.infrastructures,
      vessels: widget.vessels,
      entryRequests: widget.entryRequests,
    ),
    ControlDesktopSection.organizations => ControlOrganizationPage(
      tenants: widget.tenants,
      companies: widget.companies,
    ),
    ControlDesktopSection.access => ControlAccessPage(
      users: widget.users,
      roles: widget.roles,
    ),
    ControlDesktopSection.infrastructure => ControlInfrastructurePage(
      infrastructures: widget.infrastructures,
      vessels: widget.vessels,
    ),
    ControlDesktopSection.vessels => ControlVesselsPage(
      vessels: widget.vessels,
      entryRequests: widget.entryRequests,
      onVesselChanged: widget.onVesselChanged,
      onRequestStatusChanged: widget.onRequestStatusChanged,
    ),
    ControlDesktopSection.shipperPortal => ControlShipperPage(
      vessels: widget.vessels,
      entryRequests: widget.entryRequests,
      onCreateRequest: widget.onCreateRequest,
    ),
  };

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Row(
      children: [
        _ControlNavigation(
          selected: _section,
          onSelected: (value) => setState(() => _section = value),
        ),
        Expanded(
          child: Column(
            children: [
              _ControlHeader(
                section: _section,
                onSwitchWorkspace: widget.onSwitchWorkspace,
              ),
              Expanded(
                child: KeyedSubtree(key: ValueKey(_section), child: _page()),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _ControlNavigation extends StatelessWidget {
  const _ControlNavigation({required this.selected, required this.onSelected});

  final ControlDesktopSection selected;
  final ValueChanged<ControlDesktopSection> onSelected;

  @override
  Widget build(BuildContext context) => Container(
    width: 260,
    color: const Color(0xFF112A41),
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: SafeArea(
      child: Column(
        children: [
          const SizedBox(
            height: 86,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Color(0xFF2B7180),
                  child: Icon(Icons.shield_outlined, color: Colors.white),
                ),
                SizedBox(width: 11),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'HARBOUR',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                    Text(
                      'CONTROL & SAFETY',
                      style: TextStyle(
                        color: Color(0xFF8EA7B9),
                        fontSize: 9,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 14, 12, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'ADMIN WORKSPACE',
                style: TextStyle(
                  color: Color(0xFF6E899C),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
          ...ControlDesktopSection.values.map(
            (section) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Material(
                color: selected == section
                    ? const Color(0xFF1B4860)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(11),
                child: InkWell(
                  key: ValueKey('control-nav-${section.name}'),
                  onTap: () => onSelected(section),
                  borderRadius: BorderRadius.circular(11),
                  child: SizedBox(
                    height: 48,
                    child: Row(
                      children: [
                        const SizedBox(width: 13),
                        Icon(
                          section.icon,
                          color: selected == section
                              ? const Color(0xFF66D3CF)
                              : const Color(0xFFA5B7C5),
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            section.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: selected == section
                                  ? Colors.white
                                  : const Color(0xFFC4D0D9),
                              fontSize: 12,
                              fontWeight: selected == section
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Spacer(),
          Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF18364D),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Color(0xFFDCEFED),
                  child: Text(
                    'PA',
                    style: TextStyle(
                      color: Color(0xFF0B737A),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Port Administrator',
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                      Text(
                        'Port Klang',
                        style: TextStyle(color: Color(0xFF8EA7B9), fontSize: 9),
                      ),
                    ],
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

class _ControlHeader extends StatelessWidget {
  const _ControlHeader({required this.section, this.onSwitchWorkspace});

  final ControlDesktopSection section;
  final VoidCallback? onSwitchWorkspace;

  @override
  Widget build(BuildContext context) => Container(
    height: 82,
    padding: const EdgeInsets.symmetric(horizontal: 27),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: Color(0xFFE1E8EE))),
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
                  color: Color(0xFF183044),
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                section.subtitle,
                style: const TextStyle(color: Color(0xFF74838F), fontSize: 11),
              ),
            ],
          ),
        ),
        if (onSwitchWorkspace != null) ...[
          OutlinedButton.icon(
            key: const ValueKey('switch-to-operations'),
            onPressed: onSwitchWorkspace,
            icon: const Icon(Icons.local_shipping_outlined, size: 18),
            label: const Text('Operations & Service'),
          ),
          const SizedBox(width: 12),
        ],
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F6F8),
            borderRadius: BorderRadius.circular(9),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.cloud_off_outlined,
                size: 16,
                color: Color(0xFF0B737A),
              ),
              SizedBox(width: 6),
              Text(
                'Local mock prototype',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
