import 'package:flutter/material.dart';
import '../models.dart';
import '../shipping_photos.dart';

class EditShippingItemDialog extends StatefulWidget {
  const EditShippingItemDialog({
    super.key,
    required this.item,
    required this.cargoOptions,
    required this.pickPhotos,
    required this.onSave,
    this.photosOnly = false,
  });
  final ShippingListItem item;
  final Map<int, String> cargoOptions;
  final bool photosOnly;
  final Future<List<ShippingImageUpload>> Function() pickPhotos;
  final Future<void> Function(int, String, List<ShippingImageUpload>) onSave;
  @override
  State<EditShippingItemDialog> createState() => _EditShippingItemDialogState();
}

class _EditShippingItemDialogState extends State<EditShippingItemDialog> {
  final _form = GlobalKey<FormState>();
  late int _cargo = widget.item.cargoId;
  late String _remarks = widget.item.remarks ?? '';
  final _photos = <ShippingImageUpload>[];
  bool _busy = false;
  String? _error;
  Future<void> _pick() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final photos = await widget.pickPhotos();
      if (mounted) setState(() => _photos.addAll(photos));
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.onSave(_cargo, _remarks.trim(), List.of(_photos));
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = error.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: AlertDialog(
      title: Text(widget.photosOnly ? 'Add item photos' : 'Edit shipping item'),
      scrollable: true,
      content: SizedBox(
        width: 480,
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (!widget.photosOnly) ...[
                DropdownButtonFormField<int>(
                  initialValue: _cargo,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Cargo'),
                  items: widget.cargoOptions.entries
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(
                            'CGO-${e.key} · ${e.value}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: _busy
                      ? null
                      : (value) => setState(() => _cargo = value!),
                ),
                TextFormField(
                  initialValue: _remarks,
                  enabled: !_busy,
                  maxLength: 2000,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Item remarks'),
                  onChanged: (value) => _remarks = value,
                  validator: (value) => (value?.length ?? 0) > 2000
                      ? 'Use at most 2000 characters.'
                      : null,
                ),
              ],
              const SizedBox(height: 12),
              ShippingPhotoEditor(
                images: _photos,
                loading: _busy,
                onAdd: _busy ? null : _pick,
                onRemove: _busy
                    ? null
                    : (index) => setState(() => _photos.removeAt(index)),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _busy || (widget.photosOnly && _photos.isEmpty)
              ? null
              : _save,
          child: Text(_busy ? 'Saving…' : 'Save item'),
        ),
      ],
    ),
  );
}
