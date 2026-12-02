import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_dragmarker/flutter_map_dragmarker.dart';
import 'package:flutter_map_line_editor/flutter_map_line_editor.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class AreaPicker extends StatefulWidget {
  final LatLng center;
  final double zoom;

  const AreaPicker({super.key, required this.center, required this.zoom});

  @override
  State<StatefulWidget> createState() => _AreaPickerState();
}

class _AreaPickerState extends State<AreaPicker> {
  late PolyEditor polyEditor;
  final polyPoints = <LatLng>[];

  @override
  void initState() {
    super.initState();

    polyEditor = PolyEditor(
      addClosePathMarker: true,
      points: polyPoints,
      pointIcon: const Icon(Icons.crop_square, size: 23),
      intermediateIcon: const Icon(Icons.lens, size: 15, color: Colors.grey),
      callbackRefresh: (LatLng? _) => {setState(() {})},
    );
  }

  Map<String, Object?> _getGeoJsonMultiPolygon() {
    return {
      'type': 'MultiPolygon',
      'coordinates': [
        [
          polyPoints
              .map((ll) => [ll.longitude, ll.latitude])
              .toList(),
        ],
      ],
    };
  }

  @override
  Widget build(BuildContext context) {
    final polygons = <Polygon>[];
    final areaPolygon = Polygon(
      color: const Color.fromRGBO(255, 87, 34, 0.5),
      borderColor: Colors.red,
      borderStrokeWidth: 4,
      points: polyPoints,
    );
    polygons.add(areaPolygon);

    return Scaffold(
      body: FlutterMap(
        options: MapOptions(
          onTap: (_, ll) {
            polyEditor.add(areaPolygon.points, ll);
          },
          // For backwards compatibility with pre v5 don't use const
          // ignore: prefer_const_constructors
          initialCenter: widget.center,
          initialZoom: widget.zoom,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.anchoranger.harbour',
          ),
          ?polyPoints.isNotEmpty ? PolygonLayer(polygons: polygons) : null,
          DragMarkers(markers: polyEditor.edit()),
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
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            child: const Icon(Icons.replay),
            onPressed: () {
              setState(() {
                areaPolygon.points.clear();
              });
            },
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            child: const Icon(Icons.play_arrow),
            onPressed: () {
              Navigator.pop(context, _getGeoJsonMultiPolygon());
            },
          ),
        ],
      ),
    );
  }
}
