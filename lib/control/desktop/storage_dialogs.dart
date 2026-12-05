import '../../widgets/area_picker.dart';
import '../control_common.dart';
import '../../api/port_api.dart';
import 'package:flutter/material.dart';
import '../../administration/action_dialog.dart';
import '../../api/harbour_api.dart' show HarbourApiException;
import '../../api/storage_api.dart';
import '../control_models.dart';

/// Uses the shared saving/retry dialog for storage details and linked contents.
class StorageEditor extends StatefulWidget {
  const StorageEditor({
    super.key,
    required this.gateway,
    this.record,
    this.contents = false,
    this.boundsSource,
  });
  final StorageGateway gateway;
  final PortBoundsSource? boundsSource;
  final InfrastructureRecord? record;
  final bool contents;
  @override
  State<StorageEditor> createState() => _StorageEditorState();
}

class _StorageEditorState extends State<StorageEditor> {
  final _name = TextEditingController();
  final _capacity = TextEditingController();
  String _type = 'Warehouse';
  Map<String, Object?>? _area;
  bool _loading = true;
  String? _error;
  String _query = '';
  InfrastructureRecord? _record;
  List<StorageChoice> _choices = [];
  List<StorageChoice> _wharfs = [];
  int? _wharfId;
  final _selected = <int>{};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (widget.record case final record?) {
        final details = await widget.gateway.getStorage(record);
        if (!mounted) return;
        _record = details.record;
        _area = details.record.area;
        _type = details.record.type;
        _name.text = details.record.name;
        _capacity.text = details.record.usageLimit.toString();
        _wharfId = details.record.parentId;
        if (widget.contents) {
          final options = await widget.gateway.listContentsOptions(record.type);
          if (!mounted) return;
          // Preserve linked records absent from the catalogue until explicitly unchecked.
          _choices = {
            for (final c in [...options, ...details.contents]) c.id: c,
          }.values.toList();
          _selected
            ..clear()
            ..addAll(details.contents.map((c) => c.id));
        }
      } else {
        _wharfs = await widget.gateway.listWharfs();
      }
    } catch (error) {
      if (mounted) _error = HarbourApiException.from(error).message;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _capacity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.record != null;
    final title = widget.contents
        ? (_type == 'Warehouse' ? 'Manage cargos' : 'Manage containers')
        : editing
        ? 'Edit $_type'
        : 'Create storage';
    if (_loading || _error != null || (!editing && _wharfs.isEmpty)) {
      return AlertDialog(
        title: Text(title),
        content: _loading
            ? const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              )
            : Text(_error ?? 'Create a wharf in Port before adding storage.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          if (!_loading)
            TextButton(onPressed: _load, child: const Text('Retry')),
        ],
      );
    }
    if (widget.contents) {
      final visible = _choices
          .where((c) => c.label.toLowerCase().contains(_query.toLowerCase()))
          .toList();
      return ActionDialog(
        title: title,
        submitLabel: 'Save selection',
        fields: [
          Text(_record!.name),
          const Text(
            'Checked items are linked to this location. Unchecking removes the link.',
          ),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Search items',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
          Text('${_selected.length} selected'),
          if (visible.isEmpty) const Text('No matching items.'),
          SizedBox(
            height: 280,
            child: ListView.builder(
              itemCount: visible.length,
              itemBuilder: (context, index) {
                final choice = visible[index];
                return CheckboxListTile(
                  key: ValueKey('storage-item-${choice.id}'),
                  title: Text(choice.label),
                  value: _selected.contains(choice.id),
                  onChanged: (v) => setState(() {
                    if (v == true) {
                      _selected.add(choice.id);
                    } else {
                      _selected.remove(choice.id);
                    }
                  }),
                );
              },
            ),
          ),
        ],
        submit: () => widget.gateway.updateContents(_record!, {..._selected}),
      );
    }
    return ActionDialog(
      title: title,
      submitLabel: editing ? 'Save changes' : 'Create',
      fields: [
        if (!editing)
          DropdownButtonFormField<String>(
            initialValue: _type,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Storage type'),
            items: [
              'Warehouse',
              'Container Yard',
              'Liquid Tank',
            ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (v) {
              if (v != null) setState(() => _type = v);
            },
          ),
        TextFormField(
          controller: _name,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: requiredText,
        ),
        if (!editing)
          DropdownButtonFormField<int>(
            initialValue: _wharfId,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Wharf'),
            items: _wharfs
                .map(
                  (w) => DropdownMenuItem(
                    value: w.id,
                    child: Text(w.label, overflow: TextOverflow.ellipsis),
                  ),
                )
                .toList(),
            onChanged: (v) => _wharfId = v,
            validator: (v) => v == null ? 'Select a wharf.' : null,
          )
        else
          Text('Wharf: ${_record!.locationLabel} (#${_record!.parentId})'),
        TextButton(
          onPressed: () async {
            final selected = await pickArea(
              context,
              points: _area == null
                  ? []
                  : convertFromGeoJsonMultiPolygon(_area!) ?? [],
              source: widget.boundsSource,
            );
            if (selected != null && mounted) {
              setState(() => _area = convertGeoJsonMultiPolygon(selected));
            }
          },
          child: const Text('Choose area'),
        ),
        if (_type == 'Liquid Tank')
          TextFormField(
            controller: _capacity,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Maximum volume (L)'),
            validator: (v) {
              final n = int.tryParse(v?.trim() ?? '');
              return n == null || n <= 0 || n > 2147483647
                  ? 'Enter a whole number from 1 to 2147483647.'
                  : null;
            },
          ),
      ],
      submit: () => widget.gateway.saveStorage(
        InfrastructureRecord(
          id: _record?.id ?? 0,
          type: _type,
          name: _name.text.trim(),
          identification: '',
          area: _area,
          parentId: _wharfId,
          parentType: 'Wharf',
          locationLabel:
              _record?.locationLabel ??
              _wharfs.firstWhere((w) => w.id == _wharfId).label,
          currentUsage: _record?.currentUsage ?? 0,
          usageLimit: _type == 'Liquid Tank'
              ? int.parse(_capacity.text.trim())
              : 0,
        ),
        create: !editing,
      ),
    );
  }
}
