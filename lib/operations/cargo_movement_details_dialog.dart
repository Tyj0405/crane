import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'models.dart';
import 'shipping_photos.dart';

class CargoMovementDetailsDialog extends StatefulWidget {
  const CargoMovementDetailsDialog({
    super.key,
    required this.movement,
    this.loadDetails,
    this.viewFile,
  });

  final CargoMovement movement;
  final Future<CargoMovement> Function(CargoMovement)? loadDetails;
  final Future<Uint8List> Function(int)? viewFile;

  @override
  State<CargoMovementDetailsDialog> createState() =>
      _CargoMovementDetailsDialogState();
}

class _CargoMovementDetailsDialogState
    extends State<CargoMovementDetailsDialog> {
  late Future<CargoMovement> _details = _load();

  Future<CargoMovement> _load() async {
    final loadDetails = widget.loadDetails;
    return loadDetails == null
        ? widget.movement
        : await loadDetails(widget.movement);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text('${widget.movement.type.label} record'),
    scrollable: true,
    content: SizedBox(
      width: 620,
      child: FutureBuilder<CargoMovement>(
        future: _details,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const LinearProgressIndicator();
          }
          if (snapshot.hasError) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Could not load cargo operation: ${snapshot.error}'),
                TextButton(
                  onPressed: () => setState(() => _details = _load()),
                  child: const Text('Retry'),
                ),
              ],
            );
          }
          final movement = snapshot.requireData;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Shipping label: SHP-${movement.shippingLabelId}'),
              Text('Vessel: ${movement.vesselName}'),
              Text(formatDateTime(movement.createdAt)),
              if (movement.remarks?.isNotEmpty == true) Text(movement.remarks!),
              const SizedBox(height: 12),
              for (final item in movement.items) ...[
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('CGO-${item.cargoId} · ${item.cargoName}'),
                  subtitle: item.remarks == null ? null : Text(item.remarks!),
                ),
                if (item.images.isEmpty && item.pendingImages.isEmpty)
                  const Text('No photos')
                else
                  ShippingAttachmentPhotos(
                    key: ValueKey(item.id),
                    item: item,
                    viewFile: widget.viewFile,
                  ),
              ],
            ],
          );
        },
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Close'),
      ),
    ],
  );
}
