import 'api/port_api.dart';
import 'api/harbour_api.dart' show HarbourApiException;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_geojson2/flutter_map_geojson2.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import 'control/control_models.dart';

class SystemMapPage extends StatefulWidget {
  const SystemMapPage({
    super.key,
    required this.infrastructures,
    required this.vessels,
    this.gateway,
  });
  final List<InfrastructureRecord> infrastructures;
  final List<VesselRecord> vessels;
  final PortGateway? gateway;
  @override
  State<SystemMapPage> createState() => _SystemMapPageState();
}

class _SystemMapPageState extends State<SystemMapPage> {
  late Future<(List<InfrastructureRecord>, List<LatLng>)> _future = _load();

  Future<(List<InfrastructureRecord>, List<LatLng>)> _load() async {
    final gateway = widget.gateway;
    if (gateway == null) return (widget.infrastructures, <LatLng>[]);
    final results = await Future.wait<Object>([
      gateway.loadPorts(),
      gateway is PortBoundsSource
          ? (gateway as PortBoundsSource).getBounds()
          : Future.value(<LatLng>[]),
    ]);
    return (
      results[0] as List<InfrastructureRecord>,
      results[1] as List<LatLng>,
    );
  }

  @override
  void didUpdateWidget(covariant SystemMapPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.gateway, widget.gateway) ||
        (widget.gateway == null &&
            oldWidget.infrastructures != widget.infrastructures)) {
      _future = _load();
    }
  }

  @override
  Widget build(BuildContext context) =>
      FutureBuilder<(List<InfrastructureRecord>, List<LatLng>)>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(HarbourApiException.from(snapshot.error!).message),
                  TextButton(
                    onPressed: () => setState(() {
                      _future = _load();
                    }),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          final (records, bounds) = snapshot.data!;

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: 'Refresh map',
                  icon: const Icon(Icons.refresh),
                  onPressed: () => setState(() {
                    _future = _load();
                  }),
                ),
              ),
              PortMapCard(
                key: ObjectKey(records),
                infrastructures: records,
                vessels: widget.vessels,
                bounds: bounds,
              ),
              const SizedBox(height: 14),
              VesselsCard(vessels: widget.vessels),
            ],
          );
        },
      );
}

List<Map<String, Object?>> geoJsonFeaturesFromInfrastructures(
    Iterable<InfrastructureRecord> infrastructures) {
  return infrastructures
      .where((infra) => infra.area != null)
      .map(
        (infra) => {
      'type': 'Feature',
      'properties': {
        'class': 'infrastructure',
        'type': infra.type,
        'name': infra.name,
        'identification': infra.identification,
      },
      'geometry': infra.area,
    },
  ).toList();
}

List<Map<String, Object?>> geoJsonFeaturesFromVessels(
  Iterable<VesselRecord> vessels,
) {
  return vessels
      .where((vessel) => vessel.coordinate != null)
      .map(
        (vessel) => {
      'type': 'Feature',
      'properties': {
        'class': 'vessel',
        'type': vessel.type,
        'name': vessel.name,
        'identification': vessel.callsign,
      },
      'geometry': vessel.coordinate,
    },
  ).toList();
}

const _infrastructureColors = <String, Color>{
  'Port': Color(0xFF2563EB),
  'Terminal': Color(0xFF0D9488),
  'Channel': Color(0xFF7C3AED),
  'Anchorage': Color(0xFFD97706),
};

Polygon onPolygon(
  List<LatLng> points,
  List<List<LatLng>>? holes,
  Map<String, dynamic> props, {
  GeoJsonStyleDefaults? defaults,
}) {
  final polygon = defaultOnPolygon(points, holes, props, defaults: defaults);
  var label = '';
  if (props.containsKey('type')) {
    label = "${props['type']} - ${props['identification']}";
  }

  final color = _infrastructureColors[props['type']];

  return Polygon(
    points: polygon.points,
    holePointsList: polygon.holePointsList,
    color: color?.withValues(alpha: 0.16) ?? polygon.color,
    borderColor: color ?? polygon.borderColor,
    borderStrokeWidth: color == null ? polygon.borderStrokeWidth : 2,
    hitValue: props,
    label: label,
    labelStyle: TextStyle(
      color: Color.alphaBlend(Colors.black54, color ?? const Color(0xFF334155)),
      backgroundColor: Colors.white,
      fontSize: 12,
      fontWeight: FontWeight.w700,
    ),
    rotateLabel: true,
    labelPlacementCalculator: const PolygonLabelPlacementCalculator.polylabel(),
  );
}

class PortMapCard extends StatefulWidget {
  const PortMapCard({
    super.key,
    required this.infrastructures,
    required this.vessels,
    this.bounds = const [],
  });

  final List<InfrastructureRecord> infrastructures;
  final List<VesselRecord> vessels;
  final List<LatLng> bounds;

  @override
  State<PortMapCard> createState() => _PortMapCardState();
}

class _PortMapCardState extends State<PortMapCard> {
  final LayerHitNotifier<Object> _hitNotifier = ValueNotifier(null);
  Map<String, dynamic>? _selected;

  @override
  void didUpdateWidget(covariant PortMapCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.infrastructures != widget.infrastructures) _selected = null;
  }

  @override
  void dispose() {
    _hitNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Port infrastructure map',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            const Text(
              'Terminals, wharfs, berths, anchorages, channels and storage',
              style: TextStyle(color: Color(0xFF74838F), fontSize: 10),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                for (final entry in _infrastructureColors.entries)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.square_rounded, size: 12, color: entry.value),
                      const SizedBox(width: 6),
                      Text(entry.key, style: const TextStyle(fontSize: 12)),
                    ],
                  ),
              ],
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
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    _buildMap(context),
                    if (_selected != null)
                      Positioned(
                        top: 12,
                        right: 12,
                        left: constraints.maxWidth < 400 ? 12 : null,
                        child: _buildDetails(_selected!),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetails(Map<String, dynamic> props) {
    final type = props['type']?.toString() ?? 'Infrastructure';
    final color = _infrastructureColors[type] ?? const Color(0xFF475569);
    final name = props['name']?.toString().trim();
    final identification = props['identification']?.toString().trim();
    return Container(
      key: const ValueKey('map-area-details'),
      width: 320,
      constraints: const BoxConstraints(maxHeight: 280),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.35)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x260F172A),
            blurRadius: 20,
            offset: Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(height: 4, color: color),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
              child: Row(
                children: [
                  Icon(Icons.layers_outlined, size: 20, color: color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      type,
                      style: TextStyle(
                        color: Color.alphaBlend(Colors.black54, color),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close area details',
                    onPressed: () => setState(() => _selected = null),
                    icon: const Icon(Icons.close, size: 20),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name == null || name.isEmpty ? type : name,
                    style: const TextStyle(
                      color: Color(0xFF142D3B),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Identification',
                    style: TextStyle(color: Color(0xFF526475), fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    identification == null || identification.isEmpty
                        ? 'Not provided'
                        : identification,
                    style: const TextStyle(
                      color: Color(0xFF142D3B),
                      fontSize: 14,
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

  FlutterMap _buildMap(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: const LatLng(0, 0),
        initialZoom: 2,
        onTap: (_, _) {
          if (_hitNotifier.value?.hitValues.isNotEmpty != true) {
            setState(() => _selected = null);
          }
        },
        initialCameraFit: widget.bounds.isEmpty
            ? null
            : CameraFit.bounds(
                bounds: LatLngBounds.fromPoints(widget.bounds),
                padding: const EdgeInsets.all(48),
                maxZoom: 17,
              ),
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
            behavior: HitTestBehavior.translucent,
            onTap: () {
              final hits = _hitNotifier.value?.hitValues;
              if (hits == null || hits.isEmpty) {
                setState(() => _selected = null);
                return;
              }
              setState(() => _selected = hits.first as Map<String, dynamic>);
            },
            child: GeoJsonLayer.memory({
                'type': 'FeatureCollection',
                'features':
                geoJsonFeaturesFromInfrastructures(widget.infrastructures)
                  ..addAll(geoJsonFeaturesFromVessels(widget.vessels)),
              },
              onPolygon: onPolygon,
              hitNotifier: _hitNotifier,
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
