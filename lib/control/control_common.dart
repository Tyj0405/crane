import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../api/port_api.dart';
import '../api/harbour_api.dart' show HarbourApiException;
import '../widgets/area_picker.dart';
import 'package:flutter/material.dart';

export '../operations/desktop/common.dart'
    show StatusChip, MetricCard, SectionCard, HorizontalTable;

class SchemaGapNotice extends StatelessWidget {
  const SchemaGapNotice({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF7E8),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFF1D8A6)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.info_outline_rounded,
          color: Color(0xFF9B6A16),
          size: 19,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(color: Color(0xFF75551D), fontSize: 10),
          ),
        ),
      ],
    ),
  );
}

void showMockAction(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('$message This prototype uses local mock data.')),
  );
}

/// GeoJSON uses longitude first; FlutterMap uses latitude first.
List<LatLng> geoJsonPoints(Map<String, Object?>? geometry) {
  final points = <LatLng>[];
  void visit(Object? value) {
    if (value is! List) return;
    if (value.length >= 2 && value[0] is num && value[1] is num) {
      final lon = (value[0] as num).toDouble(),
          lat = (value[1] as num).toDouble();
      if (lon.isFinite && lat.isFinite && lon.abs() <= 180 && lat.abs() <= 90) {
        points.add(LatLng(lat, lon));
      }
    } else {
      for (final item in value) {
        visit(item);
      }
    }
  }

  visit(geometry?['coordinates']);
  return points;
}

LatLngBounds? geoJsonBounds(Map<String, Object?>? geometry) {
  final points = geoJsonPoints(geometry);
  return points.isEmpty ? null : LatLngBounds.fromPoints(points);
}

/// Shared by port facilities, storage and vessel navigation forms.
class AreaSelectionField extends FormField<Map<String, Object?>> {
  AreaSelectionField({
    super.key,
    Map<String, Object?>? area,
    PortBoundsSource? boundsSource,
    required ValueChanged<Map<String, Object?>> onChanged,
    bool required = false,
  }) : super(
         initialValue: area,
         validator: (value) =>
             required && geoJsonPoints(value).toSet().length < 3
             ? 'Choose an area with at least three points.'
             : null,
         builder: (field) => Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             OutlinedButton.icon(
               icon: const Icon(Icons.map_outlined),
               label: Text(
                 field.value == null ? 'Choose area' : 'Edit selected area',
               ),
               onPressed: () async {
                 final result = await showDialog<List<LatLng>>(
                   context: field.context,
                   builder: (_) => _AreaSelectionDialog(
                     area: field.value,
                     source: boundsSource,
                   ),
                 );
                 if (result == null || !field.mounted) return;
                 if (result.toSet().length < 3) {
                   ScaffoldMessenger.of(field.context).showSnackBar(
                     const SnackBar(
                       content: Text('Select at least three distinct points.'),
                     ),
                   );
                   return;
                 }
                 final geometry = convertGeoJsonMultiPolygon(result);
                 field.didChange(geometry);
                 if (geometry != null) {
                   onChanged(geometry);
                 }
               },
             ),
             Text(
               field.value == null ? 'No area selected' : 'Area selected',
               style: const TextStyle(fontSize: 12),
             ),
             if (field.hasError)
               Text(
                 field.errorText!,
                 style: TextStyle(
                   color: Theme.of(field.context).colorScheme.error,
                 ),
               ),
           ],
         ),
       );
}

class _AreaSelectionDialog extends StatefulWidget {
  const _AreaSelectionDialog({this.area, this.source});
  final Map<String, Object?>? area;
  final PortBoundsSource? source;
  @override
  State<_AreaSelectionDialog> createState() => _AreaSelectionDialogState();
}

class _AreaSelectionDialogState extends State<_AreaSelectionDialog> {
  late final List<LatLng> _points;
  LatLngBounds? _bounds;
  String? _error;
  bool _loading = true;
  @override
  void initState() {
    super.initState();
    _points = widget.area == null
        ? []
        : convertFromGeoJsonMultiPolygon(widget.area!) ?? [];
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final geometry = await widget.source?.getPortsBoundingBox();
      if (!mounted) return;
      _bounds = geoJsonBounds(widget.area) ?? geoJsonBounds(geometry);
    } catch (error) {
      if (mounted) _error = HarbourApiException.from(error).message;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => Dialog(
    child: SizedBox(
      width: 900,
      height: 650,
      child: Column(
        children: [
          ListTile(
            title: const Text('Select area'),
            subtitle: const Text(
              'Tap to add points; drag markers to adjust the boundary.',
            ),
            trailing: IconButton(
              tooltip: 'Cancel area selection',
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_error!),
                        TextButton(
                          onPressed: _load,
                          child: const Text('Retry'),
                        ),
                        TextButton(
                          onPressed: () => setState(() {
                            _error = null;
                            _bounds = geoJsonBounds(widget.area);
                          }),
                          child: const Text('Choose area manually'),
                        ),
                      ],
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      var camera = MapCamera(
                        crs: const Epsg3857(),
                        center: _bounds?.center ?? const LatLng(0, 0),
                        zoom: 2,
                        rotation: 0,
                        nonRotatedSize: constraints.biggest,
                      );
                      if (_bounds != null) {
                        camera = CameraFit.bounds(
                          bounds: _bounds!,
                          padding: const EdgeInsets.all(48),
                          maxZoom: 17,
                        ).fit(camera);
                      }
                      // The original picker uses the same Hero tag for both buttons.
                      return HeroMode(
                        enabled: false,
                        child: AreaPicker(
                          bounds: LatLngBounds.fromPoints([
                            LatLng(3.0437212, 101.356112152),
                            LatLng(3.051158138, 101.356112152),
                            LatLng(3.051158138, 101.3569374),
                            LatLng(3.0437212, 101.3569374),
                            LatLng(3.0437212, 101.356112152),
                          ]),
                          polyPoints: _points,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    ),
  );
}
