import 'package:flutter/material.dart';

import '../control_common.dart';
import '../control_models.dart';

class ControlInfrastructurePage extends StatefulWidget {
  const ControlInfrastructurePage({
    super.key,
    required this.infrastructures,
    required this.vessels,
  });

  final List<InfrastructureRecord> infrastructures;
  final List<VesselRecord> vessels;

  @override
  State<ControlInfrastructurePage> createState() =>
      _ControlInfrastructurePageState();
}

class _ControlInfrastructurePageState extends State<ControlInfrastructurePage> {
  bool _showMap = false;
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final types = {'All', ...widget.infrastructures.map((item) => item.type)};
    final records = widget.infrastructures
        .where((item) => _filter == 'All' || item.type == _filter)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: SizedBox(
          width: 1280,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: types
                          .map(
                            (type) => ChoiceChip(
                              label: Text(type),
                              selected: _filter == type,
                              onSelected: (_) => setState(() => _filter = type),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                        value: false,
                        icon: Icon(Icons.table_rows_outlined),
                        label: Text('Records'),
                      ),
                      ButtonSegment(
                        value: true,
                        icon: Icon(Icons.map_outlined),
                        label: Text('Map'),
                      ),
                    ],
                    selected: {_showMap},
                    onSelectionChanged: (value) =>
                        setState(() => _showMap = value.first),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const SchemaGapNotice(
                message:
                    'Infrastructure records follow the supplied port, terminal, wharf, berth, anchorage, channel and storage schemas. Map positions remain schematic and manually maintained.',
              ),
              const SizedBox(height: 16),
              if (_showMap)
                _InfrastructureMap(
                  infrastructures: records,
                  vessels: widget.vessels,
                )
              else
                SectionCard(
                  title: 'Port infrastructure records',
                  subtitle:
                      'Ports, terminals, wharfs, berths, channels and storage areas',
                  action: FilledButton.icon(
                    onPressed: () => _recordDialog(context),
                    icon: const Icon(Icons.add_location_alt_outlined, size: 17),
                    label: const Text('Create infrastructure'),
                  ),
                  child: HorizontalTable(
                    table: DataTable(
                      columns: const [
                        DataColumn(label: Text('TYPE')),
                        DataColumn(label: Text('NAME')),
                        DataColumn(label: Text('IDENTIFICATION')),
                        DataColumn(label: Text('PARENT / LOCATION')),
                        DataColumn(label: Text('USAGE')),
                        DataColumn(label: Text('CAPACITY')),
                        DataColumn(label: Text('ACTIONS')),
                      ],
                      rows: records
                          .map(
                            (record) => DataRow(
                              cells: [
                                DataCell(
                                  StatusChip(
                                    label: record.type,
                                    color: const Color(0xFF397BC5),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    record.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                DataCell(Text(record.identification)),
                                DataCell(Text(record.locationLabel)),
                                DataCell(
                                  SizedBox(
                                    width: 120,
                                    child: LinearProgressIndicator(
                                      value: record.usageRatio,
                                      minHeight: 7,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    '${record.currentUsage} / ${record.usageLimit}',
                                  ),
                                ),
                                DataCell(
                                  Row(
                                    children: [
                                      IconButton(
                                        tooltip: 'Edit record',
                                        onPressed: () => _recordDialog(context),
                                        icon: const Icon(Icons.edit_outlined),
                                      ),
                                      IconButton(
                                        tooltip: 'Set usage limit',
                                        onPressed: () =>
                                            _usageDialog(context, record),
                                        icon: const Icon(Icons.speed_outlined),
                                      ),
                                      IconButton(
                                        tooltip: 'Remove record',
                                        onPressed: () => showMockAction(
                                          context,
                                          'Infrastructure removal confirmation opened.',
                                        ),
                                        icon: const Icon(Icons.delete_outline),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _recordDialog(BuildContext context) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Infrastructure record'),
      content: const SizedBox(
        width: 470,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Name')),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Identification')),
            SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(labelText: 'Mapped area / parent'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            showMockAction(context, 'Infrastructure record saved locally.');
          },
          child: const Text('Save mock'),
        ),
      ],
    ),
  );

  Future<void> _usageDialog(
    BuildContext context,
    InfrastructureRecord record,
  ) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Set usage limit · ${record.name}'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current usage: ${record.currentUsage}'),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: '${record.usageLimit}',
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'New usage limit'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            showMockAction(context, 'Usage limit updated locally.');
          },
          child: const Text('Update mock'),
        ),
      ],
    ),
  );
}

class _InfrastructureMap extends StatelessWidget {
  const _InfrastructureMap({
    required this.infrastructures,
    required this.vessels,
  });

  final List<InfrastructureRecord> infrastructures;
  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) => SectionCard(
    title: 'Schematic port map',
    subtitle:
        'Manual record visualization only; Project I explicitly excludes GPS/AIS tracking.',
    child: Container(
      height: 520,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4F7),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD1E2E8)),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _MapPainter())),
          const Positioned(
            left: 35,
            top: 35,
            child: _MapTag(
              icon: Icons.anchor_rounded,
              label: 'Anchorage A (schema gap)',
              color: Color(0xFF7B6A9D),
            ),
          ),
          const Positioned(
            left: 260,
            top: 190,
            child: _MapTag(
              icon: Icons.water_rounded,
              label: 'North Approach Channel',
              color: Color(0xFF397BC5),
            ),
          ),
          const Positioned(
            right: 55,
            top: 95,
            child: _MapTag(
              icon: Icons.dock_outlined,
              label: 'Wharf North · Berth A1',
              color: Color(0xFF16836E),
            ),
          ),
          const Positioned(
            right: 100,
            bottom: 65,
            child: _MapTag(
              icon: Icons.warehouse_outlined,
              label: 'Warehouse C',
              color: Color(0xFFDD8A23),
            ),
          ),
          ...vessels.asMap().entries.map(
            (entry) => Positioned(
              left: 80.0 + (entry.key * 145),
              bottom: 120.0 + ((entry.key % 2) * 95),
              child: Tooltip(
                message:
                    '${entry.value.name} · ${entry.value.status.label} · ${entry.value.locationLabel}',
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: entry.value.status.color,
                  child: const Icon(
                    Icons.directions_boat_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _MapTag extends StatelessWidget {
  const _MapTag({required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color(0x1F183044),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 17),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 10)),
      ],
    ),
  );
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final water = Paint()
      ..color = const Color(0xFFB8DCE6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 24;
    final land = Paint()
      ..color = const Color(0xFFD6E2D0)
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.68, 0, size.width * 0.32, size.height),
      land,
    );
    final channel = Path()
      ..moveTo(0, size.height * 0.72)
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.42,
        size.width * 0.48,
        size.height * 0.55,
        size.width * 0.75,
        size.height * 0.28,
      );
    canvas.drawPath(channel, water);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
