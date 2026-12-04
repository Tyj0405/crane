import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_geojson2/flutter_map_geojson2.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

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
      PortMapCard(infrastructures: infrastructures),
      const SizedBox(height: 14),
      VesselsCard(vessels: vessels),
    ],
  );
}

Map<String, Object?> geoJsonFeatureCollectionsFromInfrastructureRecords(
  Iterable<InfrastructureRecord> infrastructures,
) {
  return {
    'type': 'FeatureCollection',
    'features': infrastructures
        .where((infra) => infra.area != null)
        .map(
          (infra) => {
            'type': 'Feature',
            'properties': {
              // 'fill': 'rgba(130, 47, 47, 1)',
              // 'fill-opacity': 0.3,
              'type': infra.type,
              'name': infra.name,
              'identification': infra.identification,
            },
            'geometry': infra.area,
          },
        )
        .toList(),
  };
}

Polygon onPolygon(
  List<LatLng> points,
  List<List<LatLng>>? holes,
  Map<String, dynamic> props, {
  GeoJsonStyleDefaults? defaults,
}) {
  final polygon = defaultOnPolygon(points, holes, props, defaults: defaults);
  var label = '';
  if (props.containsValue('type')) {
    label = "${props['type']} - ${props['identification']}";
  }

  return Polygon(
    points: polygon.points,
    holePointsList: polygon.holePointsList,
    color: polygon.color,
    borderColor: polygon.borderColor,
    borderStrokeWidth: polygon.borderStrokeWidth,
    hitValue: props,
    label: label,
  );
}

class PortMapCard extends StatelessWidget {
  const PortMapCard({super.key, required this.infrastructures});

  final List<InfrastructureRecord> infrastructures;

  @override
  Widget build(BuildContext context) {
    return Card(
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
                child: _buildMap(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  FlutterMap _buildMap(BuildContext context) {
    final LayerHitNotifier<Object> hitNotifier = ValueNotifier(null);

    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(3.051158137869781, 101.35611215220187),
        initialZoom: 15,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.anchoranger.harbour',
        ),
        MouseRegion(
          hitTestBehavior: HitTestBehavior.deferToChild,
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () async {
              final LayerHitResult<Object>? result = hitNotifier.value;
              if (result == null) return;

              final props = result.hitValues.first as Map<String, dynamic>;
              final entry = OverlayEntry(
                builder: (_) => Positioned(
                  top: result.point.dy + 150, // magic numbers
                  left: result.point.dx + 120,
                  child: Material(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          props['identification'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text("Name: ${props['name']}"),
                        const SizedBox(height: 4),
                        Text("Type: ${props['type']}"),
                      ],
                    ),
                  ),
                ),
              );

              Overlay.of(context).insert(entry);
              await Future.delayed(Duration(seconds: 4));
              entry.remove();
            },
            child: GeoJsonLayer.memory(
              geoJsonFeatureCollectionsFromInfrastructureRecords(
                infrastructures,
              ),
              onPolygon: onPolygon,
              hitNotifier: hitNotifier,
            ),
          ),
        ),
        RichAttributionWidget(
          attributions: [
            TextSourceAttribution(
              'OpenStreetMap contributors',
              onTap: () => launchUrl(
                Uri.parse('https://openstreetmap.org/copyright'),
              ), // (external)
            ),
          ],
        ),
      ],
    );
  }
}

class VesselsCard extends StatelessWidget {
  const VesselsCard({super.key, required this.vessels});

  final List<VesselRecord> vessels;

  @override
  Widget build(BuildContext context) {
    return Card(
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
    );
  }
}
