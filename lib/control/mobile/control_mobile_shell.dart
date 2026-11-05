import 'package:flutter/material.dart';

import '../control_common.dart';
import '../control_models.dart';

enum ControlMobileSection { overview, vessels, traffic, map }

extension ControlMobileSectionUi on ControlMobileSection {
  String get label => switch (this) {
    ControlMobileSection.overview => 'Port Control',
    ControlMobileSection.vessels => 'Vessels',
    ControlMobileSection.traffic => 'Traffic Board',
    ControlMobileSection.map => 'Port Map',
  };
}

class ControlMobileShell extends StatefulWidget {
  const ControlMobileShell({
    super.key,
    required this.vessels,
    required this.infrastructures,
    required this.entryRequests,
    required this.onVesselChanged,
    this.onSwitchWorkspace,
  });

  final List<VesselRecord> vessels;
  final List<InfrastructureRecord> infrastructures;
  final List<PortEntryRequestRecord> entryRequests;
  final ValueChanged<VesselRecord> onVesselChanged;
  final VoidCallback? onSwitchWorkspace;

  @override
  State<ControlMobileShell> createState() => _ControlMobileShellState();
}

class _ControlMobileShellState extends State<ControlMobileShell> {
  ControlMobileSection _section = ControlMobileSection.overview;

  Widget _page() => switch (_section) {
    ControlMobileSection.overview => _MobileOverview(
      vessels: widget.vessels,
      infrastructures: widget.infrastructures,
      pendingEntries: widget.entryRequests
          .where((item) => item.status == EntryRequestStatus.pending)
          .length,
      onNavigate: (value) => setState(() => _section = value),
    ),
    ControlMobileSection.vessels => _MobileVessels(
      vessels: widget.vessels,
      onChanged: widget.onVesselChanged,
    ),
    ControlMobileSection.traffic => _MobileTraffic(vessels: widget.vessels),
    ControlMobileSection.map => _MobileMap(vessels: widget.vessels),
  };

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF3F6F9),
    appBar: AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 37,
            height: 37,
            decoration: BoxDecoration(
              color: const Color(0xFF173B5C),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.shield_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _section.label,
                  style: const TextStyle(
                    color: Color(0xFF1B2F40),
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Text(
                  'Port Staff · Port Klang',
                  style: TextStyle(color: Color(0xFF7B8995), fontSize: 9),
                ),
              ],
            ),
          ),
          if (widget.onSwitchWorkspace != null)
            IconButton(
              key: const ValueKey('switch-to-operations-mobile'),
              tooltip: 'Open Operations & Service',
              onPressed: widget.onSwitchWorkspace,
              icon: const Icon(Icons.swap_horiz_rounded),
            ),
          const CircleAvatar(
            radius: 17,
            backgroundColor: Color(0xFFDCEFED),
            child: Text(
              'NA',
              style: TextStyle(
                color: Color(0xFF0B737A),
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    ),
    body: SafeArea(
      top: false,
      child: KeyedSubtree(key: ValueKey(_section), child: _page()),
    ),
    bottomNavigationBar: NavigationBar(
      height: 68,
      selectedIndex: _section.index,
      onDestinationSelected: (index) =>
          setState(() => _section = ControlMobileSection.values[index]),
      labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      destinations: const [
        NavigationDestination(
          key: ValueKey('control-mobile-overview'),
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Overview',
        ),
        NavigationDestination(
          key: ValueKey('control-mobile-vessels'),
          icon: Icon(Icons.directions_boat_outlined),
          selectedIcon: Icon(Icons.directions_boat_rounded),
          label: 'Vessels',
        ),
        NavigationDestination(
          key: ValueKey('control-mobile-traffic'),
          icon: Icon(Icons.view_kanban_outlined),
          selectedIcon: Icon(Icons.view_kanban_rounded),
          label: 'Traffic',
        ),
        NavigationDestination(
          key: ValueKey('control-mobile-map'),
          icon: Icon(Icons.map_outlined),
          selectedIcon: Icon(Icons.map_rounded),
          label: 'Map',
        ),
      ],
    ),
  );
}

class _MobileOverview extends StatelessWidget {
  const _MobileOverview({
    required this.vessels,
    required this.infrastructures,
    required this.pendingEntries,
    required this.onNavigate,
  });

  final List<VesselRecord> vessels;
  final List<InfrastructureRecord> infrastructures;
  final int pendingEntries;
  final ValueChanged<ControlMobileSection> onNavigate;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF173B5C), Color(0xFF28727C)],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good afternoon, Nur Aisyah',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Manual vessel status and infrastructure allocation workspace.',
              style: TextStyle(color: Color(0xFFD7E8ED), fontSize: 10),
            ),
          ],
        ),
      ),
      const SizedBox(height: 13),
      Row(
        children: [
          Expanded(
            child: _MobileMetric(
              label: 'Vessels',
              value: '${vessels.length}',
              icon: Icons.directions_boat_outlined,
              color: const Color(0xFF397BC5),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _MobileMetric(
              label: 'Pending entries',
              value: '$pendingEntries',
              icon: Icons.fact_check_outlined,
              color: const Color(0xFFDD8A23),
            ),
          ),
        ],
      ),
      const SizedBox(height: 13),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Vessels requiring attention',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              ...vessels
                  .where(
                    (item) =>
                        item.status == VesselNavigationStatus.docking ||
                        item.status == VesselNavigationStatus.anchored,
                  )
                  .map(
                    (vessel) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: vessel.status.color.withValues(
                          alpha: 0.12,
                        ),
                        child: Icon(
                          Icons.directions_boat_rounded,
                          color: vessel.status.color,
                        ),
                      ),
                      title: Text(
                        vessel.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        vessel.locationLabel,
                        style: const TextStyle(fontSize: 9),
                      ),
                      trailing: ControlStatusChip(
                        label: vessel.status.label,
                        color: vessel.status.color,
                      ),
                    ),
                  ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onNavigate(ControlMobileSection.vessels),
                  icon: const Icon(Icons.update_rounded, size: 18),
                  label: const Text('Update vessel status'),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 13),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Infrastructure usage',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              ...infrastructures
                  .take(4)
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 11),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${item.type} · ${item.name}',
                              style: const TextStyle(fontSize: 10),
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
                    ),
                  ),
            ],
          ),
        ),
      ),
    ],
  );
}

class _MobileMetric extends StatelessWidget {
  const _MobileMetric({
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
      padding: const EdgeInsets.all(13),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF788691), fontSize: 9),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _MobileVessels extends StatelessWidget {
  const _MobileVessels({required this.vessels, required this.onChanged});

  final List<VesselRecord> vessels;
  final ValueChanged<VesselRecord> onChanged;

  @override
  Widget build(BuildContext context) => ListView.separated(
    padding: const EdgeInsets.all(16),
    itemCount: vessels.length,
    separatorBuilder: (_, _) => const SizedBox(height: 10),
    itemBuilder: (context, index) {
      final vessel = vessels[index];
      return Card(
        child: InkWell(
          onTap: () => _updateVessel(context, vessel),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        vessel.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    ControlStatusChip(
                      label: vessel.status.label,
                      color: vessel.status.color,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${vessel.imo} · ${vessel.callsign} · ${vessel.type}',
                  style: const TextStyle(color: Color(0xFF788691), fontSize: 9),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 16),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        vessel.locationLabel,
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                    Text(
                      formatControlDateTime(vessel.updatedAt),
                      style: const TextStyle(
                        color: Color(0xFF7D8B96),
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _updateVessel(context, vessel),
                    icon: const Icon(Icons.edit_location_alt_outlined),
                    label: const Text('Update status & allocation'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );

  Future<void> _updateVessel(BuildContext context, VesselRecord vessel) async {
    var status = vessel.status;
    var location = vessel.locationLabel;
    final value = await showModalBottomSheet<VesselRecord>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            0,
            18,
            MediaQuery.viewInsetsOf(context).bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Update ${vessel.name}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Manual field update; no GPS or AIS integration is claimed.',
                  style: TextStyle(color: Color(0xFF74838F), fontSize: 10),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<VesselNavigationStatus>(
                  initialValue: status,
                  decoration: const InputDecoration(labelText: 'Vessel status'),
                  items: VesselNavigationStatus.values
                      .map(
                        (item) => DropdownMenuItem(
                          value: item,
                          child: Text(item.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => status = value!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: location,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Infrastructure allocation',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'En route to Port Klang',
                      child: Text('En route to Port Klang'),
                    ),
                    DropdownMenuItem(
                      value: 'Anchorage A',
                      child: Text('Anchorage A (schema gap)'),
                    ),
                    DropdownMenuItem(
                      value: 'North Approach Channel',
                      child: Text('North Approach Channel'),
                    ),
                    DropdownMenuItem(
                      value: 'Berth A1',
                      child: Text('Berth A1'),
                    ),
                  ],
                  onChanged: (value) => setState(() => location = value!),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => Navigator.pop(
                      context,
                      vessel.copyWith(
                        status: status,
                        locationLabel: location,
                        updatedAt: DateTime.now(),
                      ),
                    ),
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: const Text('Save local update'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (value != null) onChanged(value);
  }
}

class _MobileTraffic extends StatelessWidget {
  const _MobileTraffic({required this.vessels});

  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const SchemaGapNotice(
        message:
            'Anchorage allocation appears in Project I and vessel_navigation_status, but its table definition is missing from the supplied SQL.',
      ),
      const SizedBox(height: 12),
      ...VesselNavigationStatus.values.map(
        (status) => Card(
          margin: const EdgeInsets.only(bottom: 11),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: status.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        status.label,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Text('${vessels.where((v) => v.status == status).length}'),
                  ],
                ),
                const SizedBox(height: 9),
                ...vessels
                    .where((item) => item.status == status)
                    .map(
                      (item) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        leading: const Icon(Icons.directions_boat_outlined),
                        title: Text(item.name),
                        subtitle: Text(item.locationLabel),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}

class _MobileMap extends StatelessWidget {
  const _MobileMap({required this.vessels});

  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        height: 500,
        decoration: BoxDecoration(
          color: const Color(0xFFEAF4F7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFD3E2E8)),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 18,
              top: 28,
              child: _MobileMapTag(
                label: 'Anchorage A',
                color: const Color(0xFF7B6A9D),
              ),
            ),
            Positioned(
              left: 90,
              top: 190,
              child: _MobileMapTag(
                label: 'North Channel',
                color: const Color(0xFF397BC5),
              ),
            ),
            Positioned(
              right: 18,
              top: 85,
              child: _MobileMapTag(
                label: 'Berth A1',
                color: const Color(0xFF16836E),
              ),
            ),
            Positioned(
              right: 28,
              bottom: 45,
              child: _MobileMapTag(
                label: 'Warehouse C',
                color: const Color(0xFFDD8A23),
              ),
            ),
            ...vessels.asMap().entries.map(
              (entry) => Positioned(
                left: 35.0 + ((entry.key % 2) * 145),
                top: 105.0 + (entry.key * 78),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 17,
                      backgroundColor: entry.value.status.color,
                      child: const Icon(
                        Icons.directions_boat_rounded,
                        color: Colors.white,
                        size: 17,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 3),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      color: Colors.white,
                      child: Text(
                        entry.value.name,
                        style: const TextStyle(fontSize: 7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 14,
              right: 14,
              bottom: 12,
              child: Text(
                'Schematic manual map · No GPS/AIS tracking',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF6F7F8B), fontSize: 9),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class _MobileMapTag extends StatelessWidget {
  const _MobileMapTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(9),
      border: Border.all(color: color.withValues(alpha: 0.35)),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.w700),
    ),
  );
}
