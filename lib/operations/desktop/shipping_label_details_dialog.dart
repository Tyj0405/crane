import 'edit_shipping_item_dialog.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../models.dart';
import '../shipping_photos.dart';
import 'edit_shipping_label_dialog.dart';

class ShippingLabelDetailsDialog extends StatefulWidget {
  const ShippingLabelDetailsDialog({
    super.key,
    required this.label,
    this.loadDetails,
    this.viewFile,
    this.loadOptions,
    this.onEdit,
    this.onDelete,
    this.onRemovePhoto,
    this.cargos = const [],
    this.onUpdateItem,
    this.onRemoveItem,
    this.pickPhotos,
  });

  final List<Cargo> cargos;
  final Future<void> Function(
    int, {
    int? cargoId,
    String? remarks,
    List<ShippingImageUpload> photos,
  })?
  onUpdateItem;
  final Future<void> Function(int)? onRemoveItem;
  final Future<List<ShippingImageUpload>> Function()? pickPhotos;
  final ShippingLabel label;
  final Future<ShippingLabel> Function(int labelId)? loadDetails;
  final Future<Uint8List> Function(int fileId)? viewFile;

  final Future<ShippingFormOptions> Function()? loadOptions;
  final Future<void> Function(int labelId, ShippingLabelEdit edit)? onEdit;
  final Future<void> Function(int labelId)? onDelete;
  final Future<void> Function(int itemId, int fileId)? onRemovePhoto;

  @override
  State<ShippingLabelDetailsDialog> createState() =>
      _ShippingLabelDetailsDialogState();
}

class _ShippingLabelDetailsDialogState
    extends State<ShippingLabelDetailsDialog> {
  late Future<ShippingLabel> _details;
  bool _busy = false;
  String? _actionError;

  @override
  void initState() {
    super.initState();
    _details = _loadDetails();
  }

  Future<ShippingLabel> _loadDetails() async => widget.loadDetails == null
      ? widget.label
      : await widget.loadDetails!(widget.label.id);

  void _reload() => setState(() {
    _actionError = null;
    _details = _loadDetails();
  });

  Future<void> _edit(ShippingLabel label) async {
    final updated = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => EditShippingLabelDialog(
        label: label,
        loadOptions: widget.loadOptions!,
        onSave: widget.onEdit!,
      ),
    );
    if (mounted && updated == true) _reload();
  }

  Future<void> _confirmAction({
    required String title,
    required String message,
    required String actionText,
    required Future<void> Function() action,
    bool closeAfter = false,
  }) async {
    if (_busy) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(actionText),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true || _busy) return;
    setState(() {
      _busy = true;
      _actionError = null;
    });
    try {
      await action();
      if (!mounted) return;
      if (closeAfter) {
        Navigator.pop(context);
      } else {
        setState(() => _busy = false);
        _reload();
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _actionError = error.toString();
      });
    }
  }

  Future<void> _editItem(
    ShippingListItem item, {
    bool photosOnly = false,
  }) async {
    final label = await _details;
    if (!mounted) return;
    final used = label.items
        .where((other) => other.id != item.id)
        .map((other) => other.cargoId)
        .toSet();
    final options = <int, String>{
      item.cargoId: item.cargoName,
      for (final cargo in widget.cargos.where(
        (cargo) => !used.contains(cargo.id),
      ))
        cargo.id: cargo.name,
    };
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => EditShippingItemDialog(
        item: item,
        cargoOptions: options,
        photosOnly: photosOnly,
        pickPhotos: widget.pickPhotos ?? pickShippingPhotos,
        onSave: (cargoId, remarks, photos) => widget.onUpdateItem!(
          item.id,
          cargoId: photosOnly ? null : cargoId,
          remarks: photosOnly ? null : remarks,
          photos: photos,
        ),
      ),
    );
    if (mounted && saved == true) _reload();
  }

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text('$label: $value'),
  );

  Widget _item(ShippingListItem item) => Padding(
    key: ValueKey(item.id),
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.inventory_2_outlined),
          title: Text('CGO-${item.cargoId} Â· ${item.cargoName}'),
          subtitle: Text(item.remarks ?? 'No item remarks'),
          trailing: Text(
            '${item.images.length + item.pendingImages.length} image(s)',
          ),
        ),
        Wrap(
          spacing: 8,
          children: [
            if (widget.onUpdateItem != null) ...[
              TextButton(
                onPressed: _busy ? null : () => _editItem(item),
                child: const Text('Edit item'),
              ),
              TextButton(
                onPressed: _busy
                    ? null
                    : () => _editItem(item, photosOnly: true),
                child: const Text('Add photos'),
              ),
            ],
            if (widget.onRemoveItem != null)
              TextButton(
                onPressed: _busy
                    ? null
                    : () => _confirmAction(
                        title: 'Remove shipping item?',
                        message:
                            'Remove CGO-${item.cargoId} and its attachment links from this shipping label?',
                        actionText: 'Remove item',
                        action: () => widget.onRemoveItem!(item.id),
                      ),
                child: const Text('Remove item'),
              ),
          ],
        ),
        ShippingAttachmentPhotos(
          item: item,
          viewFile: widget.viewFile,
          onRemove: widget.onRemovePhoto == null || _busy
              ? null
              : (image) => _confirmAction(
                  title: 'Remove attachment?',
                  message:
                      'Remove "${image.file.filename}" from cargo CGO-${item.cargoId}? The uploaded file stays in the file library.',
                  actionText: 'Remove',
                  action: () => widget.onRemovePhoto!(item.id, image.file.id),
                ),
        ),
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
                .join(' â†’ '),
          ),
          _detail('Created at', formatDateTime(label.createdAt)),
          _detail(
            'Remarks',
            label.remarks?.isNotEmpty == true ? label.remarks! : 'â€”',
          ),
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
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: FutureBuilder<ShippingLabel>(
      future: _details,
      builder: (context, snapshot) {
        final ready =
            snapshot.connectionState == ConnectionState.done &&
            snapshot.hasData;
        return AlertDialog(
          title: Text('Shipping label SHP-${widget.label.id}'),
          content: SizedBox(
            width: 680,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_busy) const LinearProgressIndicator(),
                if (_actionError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _actionError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                Flexible(
                  child: AbsorbPointer(
                    absorbing: _busy,
                    child: ready
                        ? _content(snapshot.requireData)
                        : snapshot.hasError
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Could not load shipping label: ${snapshot.error}',
                              ),
                              TextButton.icon(
                                onPressed: _reload,
                                icon: const Icon(Icons.refresh),
                                label: const Text('Retry'),
                              ),
                            ],
                          )
                        : const SizedBox(
                            height: 160,
                            child: Center(child: CircularProgressIndicator()),
                          ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            if (ready && widget.onDelete != null)
              TextButton.icon(
                onPressed: _busy
                    ? null
                    : () => _confirmAction(
                        title: 'Archive shipping label?',
                        message:
                            'Archive SHP-${widget.label.id}? It will disappear from active lists while its routes, cargo links, attachments and movement history remain stored.',
                        actionText: 'Archive label',
                        action: () => widget.onDelete!(widget.label.id),
                        closeAfter: true,
                      ),
                icon: const Icon(Icons.delete_outline),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                label: const Text('Archive label'),
              ),
            if (ready && widget.onEdit != null && widget.loadOptions != null)
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _edit(snapshot.requireData),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit label'),
              ),
            TextButton(
              onPressed: _busy ? null : () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    ),
  );
}
