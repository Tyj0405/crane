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

// All forms use the original picker; keep API loading and cancellation here.
Future<List<LatLng>?> pickArea(
  BuildContext context, {
  required List<LatLng> points,
  PortBoundsSource? source,
}) async {
  try {
    final bounds = await source?.getBounds() ?? <LatLng>[];
    if (!context.mounted) return null;
    final result = await showDialog<List<LatLng>>(
      context: context,
      builder: (context) => Dialog(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ),
            Expanded(
              child: AreaPicker(bounds: bounds, polyPoints: List.of(points)),
            ),
          ],
        ),
      ),
    );
    if (result != null && result.isNotEmpty && result.toSet().length < 3) {
      throw const HarbourApiException('Select at least three distinct points.');
    }
    return result;
  } catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(HarbourApiException.from(error).message)),
      );
    }
    return null;
  }
}
