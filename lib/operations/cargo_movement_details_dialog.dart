import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'models.dart';
import 'shipping_photos.dart';
import '../api/harbour_api.dart';

class CargoMovementDetailsDialog extends StatefulWidget {
  const CargoMovementDetailsDialog({
    super.key,
    required this.movement,
    this.loadDetails,
    this.viewFile,
    this.gateway,
    this.onChanged,
  });

  final CargoMovement movement;
  final ShippingGateway? gateway;
  final Future<void> Function()? onChanged;
  final Future<CargoMovement> Function(CargoMovement)? loadDetails;
  final Future<Uint8List> Function(int)? viewFile;

  @override
  State<CargoMovementDetailsDialog> createState() =>
      _CargoMovementDetailsDialogState();
}

class _CargoMovementDetailsDialogState
    extends State<CargoMovementDetailsDialog> {
  late Future<CargoMovement> _details = _load();
  bool _busy = false;
  String? _error;

  void _reloadDetails() {
    final details = _load();
    setState(() {
      _details = details;
    });
  }

  Future<void> _run(
    Future<void> Function() action, {
    bool close = false,
  }) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      if (!mounted) return;
      if (close) {
        Navigator.pop(context);
      } else {
        _reloadDetails();
      }
      await widget.onChanged?.call();
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _remove(
    String label,
    Future<void> Function() action, {
    bool close = false,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Remove $label?'),
        content: const Text(
          'This action removes the selected record or attachment link.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (mounted && confirmed == true) await _run(action, close: close);
  }

  Future<void> _edit(CargoMovement movement, {ShippingListItem? item}) async {
    await _run(() async {
      final api = widget.gateway!;
      final options = item == null
          ? await api.listMovementVessels()
          : {
              for (final cargo in (await api.getShippingLabel(
                movement.shippingLabelId,
              )).items)
                cargo.cargoId: cargo.cargoName,
            };
      if (!mounted) return;
      final saved = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => _MovementEditDialog(
          options: options,
          selected: item?.cargoId ?? movement.vesselId,
          remarks:
              item?.remarks ?? (item == null ? movement.remarks : null) ?? '',
          isItem: item != null,
          onSave: (id, remarks) async {
            if (item == null) {
              await api.updateMovement(movement, id, remarks);
            } else {
              await api.updateMovementItem(
                movement,
                ShippingListItem(
                  id: item.id,
                  cargoId: id,
                  cargoName: options[id]!,
                  remarks: remarks,
                ),
              );
            }
          },
        ),
      );
      if (saved != true) return;
    });
  }

  Future<void> _addPhotos(CargoMovement movement, ShippingListItem item) =>
      _run(() async {
        final photos = await pickShippingPhotos();
        if (photos.isEmpty) return;
        await widget.gateway!.updateMovementItem(
          movement,
          ShippingListItem(
            id: item.id,
            cargoId: item.cargoId,
            cargoName: item.cargoName,
            pendingImages: photos,
          ),
        );
      });

  Future<CargoMovement> _load() async {
    final loadDetails = widget.loadDetails;
    return loadDetails == null
        ? widget.movement
        : await loadDetails(widget.movement);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: Dialog(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: 620,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${widget.movement.type.label} record',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              if (_busy) const LinearProgressIndicator(),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              Flexible(
                child: SingleChildScrollView(
                  child: SizedBox(
                    width: double.infinity,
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
                              Text(
                                'Could not load cargo operation: ${snapshot.error}',
                              ),
                              TextButton(
                                onPressed: () => _reloadDetails(),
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
                            Text(
                              'Shipping label: SHP-${movement.shippingLabelId}',
                            ),
                            Text('Vessel: ${movement.vesselName}'),
                            Text(formatDateTime(movement.createdAt)),
                            if (movement.remarks?.isNotEmpty == true)
                              Text(movement.remarks!),
                            const SizedBox(height: 12),
                            if (widget.gateway != null)
                              Wrap(
                                spacing: 8,
                                children: [
                                  OutlinedButton(
                                    onPressed: _busy
                                        ? null
                                        : () => _edit(movement),
                                    child: const Text('Edit movement'),
                                  ),
                                  TextButton(
                                    onPressed: _busy
                                        ? null
                                        : () => _remove(
                                            'movement',
                                            () => widget.gateway!
                                                .removeMovement(movement),
                                            close: true,
                                          ),
                                    child: const Text('Delete movement'),
                                  ),
                                ],
                              ),
                            for (final item in movement.items) ...[
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  'CGO-${item.cargoId} · ${item.cargoName}',
                                ),
                                subtitle: item.remarks == null
                                    ? null
                                    : Text(item.remarks!),
                              ),
                              if (widget.gateway != null)
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    TextButton(
                                      onPressed: _busy
                                          ? null
                                          : () => _edit(movement, item: item),
                                      child: const Text('Edit item'),
                                    ),
                                    TextButton(
                                      onPressed: _busy
                                          ? null
                                          : () => _addPhotos(movement, item),
                                      child: const Text('Add photos'),
                                    ),
                                    TextButton(
                                      onPressed: _busy
                                          ? null
                                          : () => _remove(
                                              'cargo item',
                                              () => widget.gateway!
                                                  .removeMovementItem(
                                                    movement,
                                                    item.id,
                                                  ),
                                            ),
                                      child: const Text('Remove item'),
                                    ),
                                  ],
                                ),
                              if (item.images.isEmpty &&
                                  item.pendingImages.isEmpty)
                                const Text('No photos')
                              else
                                ShippingAttachmentPhotos(
                                  key: ValueKey(item.id),
                                  item: item,
                                  viewFile: widget.viewFile,
                                  onRemove: widget.gateway == null || _busy
                                      ? null
                                      : (image) => _remove(
                                          'photo',
                                          () => widget.gateway!
                                              .removeMovementPhoto(
                                                movement,
                                                item.id,
                                                image.file.id,
                                              ),
                                        ),
                                ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _busy ? null : () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _MovementEditDialog extends StatefulWidget {
  const _MovementEditDialog({
    required this.options,
    required this.selected,
    required this.remarks,
    required this.isItem,
    required this.onSave,
  });
  final Map<int, String> options;
  final int selected;
  final String remarks;
  final bool isItem;
  final Future<void> Function(int, String) onSave;
  @override
  State<_MovementEditDialog> createState() => _MovementEditDialogState();
}

class _MovementEditDialogState extends State<_MovementEditDialog> {
  late int? _selected = widget.options.containsKey(widget.selected)
      ? widget.selected
      : null;
  late String _remarks = widget.remarks;
  bool _saving = false;
  String? _error;
  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(_selected!, _remarks.trim());
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = error.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(widget.isItem ? 'Edit cargo item' : 'Edit movement'),
      scrollable: true,
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_error != null)
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            DropdownButtonFormField<int>(
              initialValue: _selected,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: widget.isItem ? 'Cargo in shipping label' : 'Vessel',
              ),
              items: widget.options.entries
                  .map(
                    (e) => DropdownMenuItem(
                      value: e.key,
                      child: Text(e.value, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: _saving
                  ? null
                  : (value) => setState(() => _selected = value),
            ),
            TextFormField(
              initialValue: _remarks,
              enabled: !_saving,
              maxLength: 2000,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Remarks'),
              onChanged: (value) => _remarks = value,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving || _selected == null ? null : _save,
          child: Text(_saving ? 'Saving…' : 'Save'),
        ),
      ],
    ),
  );
}
