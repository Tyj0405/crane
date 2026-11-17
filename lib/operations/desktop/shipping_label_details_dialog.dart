import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../models.dart';
import 'shipping_photos.dart';

class ShippingLabelDetailsDialog extends StatefulWidget {
  const ShippingLabelDetailsDialog({
    super.key,
    required this.label,
    this.loadDetails,
    this.viewFile,
  });

  final ShippingLabel label;
  final Future<ShippingLabel> Function(int labelId)? loadDetails;
  final Future<Uint8List> Function(int fileId)? viewFile;

  @override
  State<ShippingLabelDetailsDialog> createState() =>
      _ShippingLabelDetailsDialogState();
}

class _ShippingLabelDetailsDialogState
    extends State<ShippingLabelDetailsDialog> {
  late Future<ShippingLabel> _details;
  final Map<int, Future<Uint8List>> _files = {};
  String? _expandedPhoto;

  @override
  void initState() {
    super.initState();
    _details = _loadDetails();
  }

  Future<ShippingLabel> _loadDetails() async => widget.loadDetails == null
      ? widget.label
      : await widget.loadDetails!(widget.label.id);

  Future<Uint8List> _viewFile(int fileId) =>
      _files.putIfAbsent(fileId, () async {
        final viewFile = widget.viewFile;
        if (viewFile == null) {
          throw StateError('Connect to the server to view this photo.');
        }
        return viewFile(fileId);
      });

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text('$label: $value'),
  );

  Widget _image(RecordImage image) => FutureBuilder<Uint8List>(
    future: _viewFile(image.file.id),
    builder: (context, snapshot) {
      if (snapshot.connectionState != ConnectionState.done) {
        return const SizedBox(
          height: 120,
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (snapshot.hasError) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Could not load photo: ${snapshot.error}',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _files.remove(image.file.id)),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry photo'),
            ),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'File reference #${image.file.id}',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 380),
            child: Image.memory(
              snapshot.requireData,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const SizedBox(
                height: 100,
                child: Center(child: Text('Unable to decode this image.')),
              ),
            ),
          ),
          if (image.remarks?.isNotEmpty == true) Text(image.remarks!),
        ],
      );
    },
  );

  Widget _item(ShippingListItem item) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.inventory_2_outlined),
          title: Text('CGO-${item.cargoId} · ${item.cargoName}'),
          subtitle: Text(item.remarks ?? 'No item remarks'),
          trailing: Text(
            '${item.images.length + item.pendingImages.length} image(s)',
          ),
        ),
        for (final image in item.images) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: ActionChip(
              key: ValueKey('shipping-photo-${item.id}-${image.file.id}'),
              avatar: Icon(
                _expandedPhoto == '${item.id}:${image.file.id}'
                    ? Icons.expand_less
                    : Icons.image_outlined,
                size: 18,
              ),
              label: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Text(
                  'File #${image.file.id} · ${image.file.filename} · ${image.file.sizeKb} KB',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              onPressed: () => setState(() {
                final key = '${item.id}:${image.file.id}';
                _expandedPhoto = _expandedPhoto == key ? null : key;
              }),
            ),
          ),
          if (_expandedPhoto == '${item.id}:${image.file.id}') ...[
            const SizedBox(height: 8),
            _image(image),
          ],
        ],
        if (item.pendingImages.isNotEmpty)
          ShippingPhotoEditor(images: item.pendingImages),
      ],
    ),
  );

  Widget _content(ShippingLabel label) {
    final routes = [...label.routes]
      ..sort((a, b) => a.orderNo.compareTo(b.orderNo));
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _detail('Company', label.companyName),
          _detail('Shipping company', label.shippingCompanyName),
          _detail(
            'Ordered route',
            routes
                .map(
                  (route) =>
                      '${route.orderNo}. ${route.addressLabel}${route.callsign == null ? '' : ' (${route.callsign})'}',
                )
                .join(' → '),
          ),
          _detail('Created at', formatDateTime(label.createdAt)),
          _detail('Remarks', label.remarks ?? '—'),
          const SizedBox(height: 16),
          const Text(
            'Cargo list items and photos',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          ...label.items.map(_item),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text('Shipping label SHP-${widget.label.id}'),
    content: SizedBox(
      width: 680,
      child: FutureBuilder<ShippingLabel>(
        future: _details,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const SizedBox(
              height: 160,
              child: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.hasError) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Could not load shipping label: ${snapshot.error}'),
                TextButton.icon(
                  onPressed: () => setState(() => _details = _loadDetails()),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ],
            );
          }
          return _content(snapshot.requireData);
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
