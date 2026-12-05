import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_dragmarker/flutter_map_dragmarker.dart';
import 'package:flutter_map_line_editor/flutter_map_line_editor.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

Map<String, Object?>? convertGeoJsonMultiPolygon(List<LatLng> polyPoints) {
  var coordinates = polyPoints
      .map((ll) => [ll.longitude, ll.latitude])
      .toList();
  if (polyPoints.isEmpty) {
    return null;
  }

  final first = polyPoints.first;
  final last = polyPoints.last;

  if (first != last) {
    coordinates.add([first.longitude, first.latitude]);
  }

  return {
    'type': 'MultiPolygon',
    'coordinates': [
      [coordinates],
    ],
  };
}

List<LatLng>? convertFromGeoJsonMultiPolygon(Map<String, Object?> geojson) {
  if (geojson['type'] == 'MultiPolygon') {
    final coordinates = geojson['coordinates'] as List;

    if (coordinates.isEmpty) {
      return [];
    }

    final polyLines = coordinates[0]
        .map((ll) => ll.map((l) => LatLng(l[1], l[0])).toList())
        .toList();

    if (polyLines.isEmpty) {
      return [];
    }

    final polyPoints = List<LatLng>.from(polyLines[0]);
    if (polyPoints.isEmpty) {
      return [];
    }

    // polygons have last point as starting to close the loop
    if (polyPoints.first == polyPoints.last) {
      polyPoints.removeLast();
    }

    return polyPoints;
  }
  return null;
}

class AreaPicker extends StatefulWidget {
  final List<LatLng> bounds;
  final List<LatLng> polyPoints;

  const AreaPicker({super.key, required this.bounds, required this.polyPoints});

  @override
  State<StatefulWidget> createState() => _AreaPickerState();
}

class _AreaPickerState extends State<AreaPicker> {
  late PolyEditor polyEditor;

  @override
  void initState() {
    super.initState();

    polyEditor = PolyEditor(
      addClosePathMarker: true,
      points: widget.polyPoints,
      pointIcon: const Icon(Icons.crop_square, size: 23),
      intermediateIcon: const Icon(Icons.lens, size: 15, color: Colors.grey),
      callbackRefresh: (LatLng? _) => {setState(() {})},
    );
  }

  @override
  Widget build(BuildContext context) {
    final polygons = <Polygon>[];
    final areaPolygon = Polygon(
      color: const Color.fromRGBO(255, 87, 34, 0.5),
      borderColor: Colors.red,
      borderStrokeWidth: 4,
      points: widget.polyPoints,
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
          initialCenter: const LatLng(0, 0),
          initialZoom: 2,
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
          ?widget.polyPoints.isNotEmpty
              ? PolygonLayer(polygons: polygons)
              : null,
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
            heroTag: null,
            child: const Icon(Icons.replay),
            onPressed: () {
              setState(() {
                areaPolygon.points.clear();
              });
            },
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            heroTag: null,
            child: const Icon(Icons.play_arrow),
            onPressed: () {
              Navigator.pop(context, widget.polyPoints);
            },
          ),
        ],
      ),
    );
  }
}
