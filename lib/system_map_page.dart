import 'package:flutter/material.dart';

import 'control/control_models.dart';

class SystemMapPage extends StatelessWidget {
  const SystemMapPage({
    super.key,
    required this.infrastructures,
    required this.vessels,
  });

  final List<InfrastructureRecord> infrastructures;
  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: const Color(0xFFEAF4F7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFCFE1E7)),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, color: Color(0xFF28727C)),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                'Schematic operational map based on stored infrastructure and manual vessel status. No live GPS or AIS integration is claimed.',
                style: TextStyle(color: Color(0xFF4F6973), fontSize: 10),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Port Klang infrastructure map',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
              ),
              const Text(
                'Terminals, wharfs, berths, anchorages, channels and storage',
                style: TextStyle(color: Color(0xFF74838F), fontSize: 10),
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, constraints) => Container(
                  height: constraints.maxWidth < 600 ? 620 : 520,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDDEFF3),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0xFFC7DDE3)),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: CustomPaint(
                      painter: _HarbourMapPainter(),
                      child: Stack(
                        children: [
                          ...infrastructures
                              .take(9)
                              .toList()
                              .asMap()
                              .entries
                              .map(
                                (entry) => Positioned.fill(
                                  child: Align(
                                    alignment: _alignmentFor(entry.key),
                                    child: _InfrastructureMarker(
                                      record: entry.value,
                                    ),
                                  ),
                                ),
                              ),
                          ...vessels
                              .take(4)
                              .toList()
                              .asMap()
                              .entries
                              .map(
                                (entry) => Positioned.fill(
                                  child: Align(
                                    alignment: _vesselAlignmentFor(entry.key),
                                    child: Tooltip(
                                      message:
                                          '${entry.value.name} · ${entry.value.locationLabel}',
                                      child: CircleAvatar(
                                        radius: 18,
                                        backgroundColor:
                                            entry.value.status.color,
                                        child: const Icon(
                                          Icons.directions_boat_rounded,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          const Positioned(
                            left: 14,
                            bottom: 10,
                            child: Text(
                              'SCHEMATIC MAP · MANUAL STATUS DATA',
                              style: TextStyle(
                                color: Color(0xFF52717A),
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Vessels currently in view',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: vessels
                    .map(
                      (vessel) => Container(
                        width: 245,
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: vessel.status.color.withValues(alpha: 0.07),
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: vessel.status.color.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.directions_boat_rounded,
                              color: vessel.status.color,
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    vessel.name,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${vessel.status.label} · ${vessel.locationLabel}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF74838F),
                                      fontSize: 9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    ],
  );

  static Alignment _alignmentFor(int index) {
    const positions = [
      Alignment(-0.72, -0.72),
      Alignment(0.02, -0.78),
      Alignment(0.72, -0.58),
      Alignment(-0.48, -0.08),
      Alignment(0.36, -0.05),
      Alignment(0.76, 0.35),
      Alignment(-0.65, 0.58),
      Alignment(0.05, 0.66),
      Alignment(0.62, 0.72),
    ];
    return positions[index % positions.length];
  }

  static Alignment _vesselAlignmentFor(int index) {
    const positions = [
      Alignment(-0.15, -0.35),
      Alignment(0.55, -0.22),
      Alignment(-0.2, 0.25),
      Alignment(0.35, 0.42),
    ];
    return positions[index % positions.length];
  }
}

class _InfrastructureMarker extends StatelessWidget {
  const _InfrastructureMarker({required this.record});

  final InfrastructureRecord record;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(maxWidth: 155),
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.94),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: _colorFor(record.type).withValues(alpha: 0.45)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x18000000),
          blurRadius: 8,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(_iconFor(record.type), size: 17, color: _colorFor(record.type)),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                record.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '${record.type} · ${record.currentUsage}/${record.usageLimit}',
                style: const TextStyle(color: Color(0xFF74838F), fontSize: 7),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  static IconData _iconFor(String type) => switch (type) {
    'Terminal' => Icons.account_tree_outlined,
    'Wharf' => Icons.dock_outlined,
    'Berth' => Icons.anchor_outlined,
    'Anchorage' => Icons.waves_outlined,
    'Channel' => Icons.water_rounded,
    'Warehouse' ||
    'Container Yard' ||
    'Liquid Tank' => Icons.warehouse_outlined,
    _ => Icons.location_on_outlined,
  };

  static Color _colorFor(String type) => switch (type) {
    'Terminal' => const Color(0xFF397BC5),
    'Wharf' => const Color(0xFF16836E),
    'Berth' => const Color(0xFF0B8D83),
    'Anchorage' => const Color(0xFF7B6A9D),
    'Channel' => const Color(0xFF2878A5),
    _ => const Color(0xFFDD8A23),
  };
}

class _HarbourMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final water = Paint()..color = const Color(0xFFB9DDE7);
    final land = Paint()..color = const Color(0xFFE8E1CF);
    final route = Paint()
      ..color = const Color(0xAAFFFFFF)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;
    final dock = Paint()
      ..color = const Color(0xFF78909C)
      ..strokeWidth = 12;

    canvas.drawRect(Offset.zero & size, water);
    final landPath = Path()
      ..moveTo(size.width * 0.72, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.58, size.height)
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.56,
        size.width * 0.72,
        0,
      )
      ..close();
    canvas.drawPath(landPath, land);

    final routePath = Path()
      ..moveTo(0, size.height * 0.42)
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.22,
        size.width * 0.42,
        size.height * 0.75,
        size.width,
        size.height * 0.45,
      );
    canvas.drawPath(routePath, route);
    canvas.drawLine(
      Offset(size.width * 0.72, size.height * 0.28),
      Offset(size.width * 0.5, size.height * 0.28),
      dock,
    );
    canvas.drawLine(
      Offset(size.width * 0.76, size.height * 0.62),
      Offset(size.width * 0.55, size.height * 0.62),
      dock,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
