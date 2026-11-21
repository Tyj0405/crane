import '../../api/harbour_api.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../cargo_movement_details_dialog.dart';
import '../models.dart';
import '../shipping_photos.dart';
import 'mobile_common.dart';

class MobileCargoPage extends StatefulWidget {
  const MobileCargoPage({
    super.key,
    required this.cargos,
    required this.labels,
    required this.movements,
    required this.onCreateMovement,
    this.onGetCargoDetails,
    this.onListMovementVessels,
    this.onGetMovementDetails,
    this.movementGateway,
    this.onMovementChanged,
    this.onViewMovementFile,
  });

  final ShippingGateway? movementGateway;
  final Future<void> Function()? onMovementChanged;
  final List<Cargo> cargos;
  final List<ShippingLabel> labels;
  final List<CargoMovement> movements;
  final Future<void> Function(CargoMovement) onCreateMovement;
  final Future<CargoDetailsSnapshot> Function(int cargoId)? onGetCargoDetails;
  final Future<Map<int, String>> Function()? onListMovementVessels;
  final Future<CargoMovement> Function(CargoMovement)? onGetMovementDetails;
  final Future<Uint8List> Function(int)? onViewMovementFile;

  @override
  State<MobileCargoPage> createState() => _MobileCargoPageState();
}

class _MobileCargoPageState extends State<MobileCargoPage> {
  final _search = TextEditingController();
  CargoMovementType? _filter;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  CargoMovement? _latestMovement(int cargoId) {
    final matches = widget.movements
        .where(
          (movement) => movement.items.any((item) => item.cargoId == cargoId),
        )
        .toList();
    if (matches.isEmpty) return null;
    return matches.reduce(
      (latest, item) =>
          item.createdAt.isAfter(latest.createdAt) ? item : latest,
    );
  }

  List<Cargo> get _cargos {
    final query = _search.text.toLowerCase().trim();
    return widget.cargos.where((cargo) {
      final movement = _latestMovement(cargo.id);
      final queryMatch =
          query.isEmpty ||
          cargo.name.toLowerCase().contains(query) ||
          cargo.id.toString().contains(query) ||
          (movement?.vesselName.toLowerCase().contains(query) ?? false);
      final statusMatch = _filter == null || movement?.type == _filter;
      return queryMatch && statusMatch;
    }).toList();
  }

  Future<void> _updateCargo(Cargo cargo) async {
    var labels = widget.labels
        .where((label) => label.items.any((item) => item.cargoId == cargo.id))
        .toList();
    final getCargoDetails = widget.onGetCargoDetails;
    if (labels.isEmpty && getCargoDetails != null) {
      try {
        final details = await getCargoDetails(cargo.id);
        final shippingLabel = details.shippingLabel;
        if (shippingLabel != null) labels = [shippingLabel];
      } catch (error) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Unable to load cargo details: $error')),
        );
        return;
      }
    }
    if (!mounted) return;
    if (labels.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This cargo is not linked to a shipping label yet.'),
        ),
      );
      return;
    }
    final maxId = widget.movements.fold<int>(
      0,
      (max, item) => item.id > max ? item.id : max,
    );
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => _CargoUpdateSheet(
        cargo: cargo,
        labels: labels,
        nextId: maxId + 1,
        loadVessels:
            widget.onListMovementVessels ??
            () async => {
              for (final movement in widget.movements)
                movement.vesselId: movement.vesselName,
            },
        onSubmit: widget.onCreateMovement,
      ),
    );
  }

  Future<void> _showMovementHistory(Cargo cargo) async {
    final history =
        widget.movements
            .where(
              (movement) =>
                  movement.items.any((item) => item.cargoId == cargo.id),
            )
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final selected = await showDialog<CargoMovement>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Movement history'),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final movement in history)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('${movement.type.label} Â· ${movement.vesselName}'),
                subtitle: Text(
                  'SHP-${movement.shippingLabelId} Â· ${formatDateTime(movement.createdAt)}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pop(context, movement),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
    if (!mounted || selected == null) return;
    await showDialog<void>(
      context: context,
      builder: (_) => CargoMovementDetailsDialog(
        gateway: widget.movementGateway,
        onChanged: widget.onMovementChanged,
        movement: selected,
        loadDetails: widget.onGetMovementDetails,
        viewFile: widget.onViewMovementFile,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: TextField(
          controller: _search,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            hintText: 'Search cargo ID, name or vessel',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
      ),
      SizedBox(
        height: 48,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          scrollDirection: Axis.horizontal,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: _filter == null,
              onSelected: (_) => setState(() => _filter = null),
            ),
            const SizedBox(width: 7),
            ...CargoMovementType.values.expand(
              (type) => [
                ChoiceChip(
                  label: Text(type.label),
                  selected: _filter == type,
                  onSelected: (_) => setState(() => _filter = type),
                ),
                const SizedBox(width: 7),
              ],
            ),
          ],
        ),
      ),
      Expanded(
        child: _cargos.isEmpty
            ? const Center(child: Text('No cargo records found.'))
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 7, 16, 20),
                itemCount: _cargos.length,
                separatorBuilder: (_, _) => const SizedBox(height: 11),
                itemBuilder: (context, index) {
                  final cargo = _cargos[index];
                  final movement = _latestMovement(cargo.id);
                  final color = movement?.type.color ?? const Color(0xFF72828E);
                  return Card(
                    child: InkWell(
                      onTap: () => _updateCargo(cargo),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'CGO-${cargo.id}',
                                    style: const TextStyle(
                                      color: Color(0xFF0B737A),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                MobileStatusPill(
                                  label: movement?.type.label ?? 'Registered',
                                  color: color,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              cargo.name,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              cargo.description,
                              style: const TextStyle(
                                color: Color(0xFF667784),
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 11),
                            Row(
                              children: [
                                const Icon(
                                  Icons.directions_boat_outlined,
                                  color: Color(0xFF74848F),
                                  size: 16,
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    movement?.vesselName ??
                                        'No movement recorded',
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                                Text(
                                  movement == null
                                      ? '${formatNumber(cargo.quantity)} ${cargo.unitAbbreviation}'
                                      : formatDateTime(movement.createdAt),
                                  style: const TextStyle(
                                    color: Color(0xFF7D8B96),
                                    fontSize: 9,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 11),
                            Row(
                              children: [
                                _StageDot(
                                  label: 'Registered',
                                  active: true,
                                  color: const Color(0xFF0B737A),
                                ),
                                _StageLine(active: movement != null),
                                _StageDot(
                                  label: movement?.type.label ?? 'Movement',
                                  active: movement != null,
                                  color: color,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () => _updateCargo(cargo),
                                icon: const Icon(
                                  Icons.sync_alt_rounded,
                                  size: 18,
                                ),
                                label: const Text('Record cargo operation'),
                              ),
                            ),
                            if (movement != null)
                              SizedBox(
                                width: double.infinity,
                                child: TextButton.icon(
                                  onPressed: () => _showMovementHistory(cargo),
                                  icon: const Icon(Icons.history),
                                  label: const Text('Movement history'),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    ],
  );
}

class _StageDot extends StatelessWidget {
  const _StageDot({
    required this.label,
    required this.active,
    required this.color,
  });
  final String label;
  final bool active;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        width: 9,
        height: 9,
        decoration: BoxDecoration(
          color: active ? color : const Color(0xFFD6DEE4),
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(height: 3),
      Text(label, style: const TextStyle(fontSize: 8)),
    ],
  );
}

class _StageLine extends StatelessWidget {
  const _StageLine({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      height: 2,
      margin: const EdgeInsets.fromLTRB(6, 0, 6, 11),
      color: active ? const Color(0xFF0B737A) : const Color(0xFFD6DEE4),
    ),
  );
}

class _CargoUpdateSheet extends StatefulWidget {
  const _CargoUpdateSheet({
    required this.cargo,
    required this.labels,
    required this.nextId,
    required this.loadVessels,
    required this.onSubmit,
  });

  final Cargo cargo;
  final List<ShippingLabel> labels;
  final int nextId;
  final Future<Map<int, String>> Function() loadVessels;
  final Future<void> Function(CargoMovement) onSubmit;

  @override
  State<_CargoUpdateSheet> createState() => _CargoUpdateSheetState();
}

class _CargoUpdateSheetState extends State<_CargoUpdateSheet> {
  final _remarks = TextEditingController();
  CargoMovementType _type = CargoMovementType.onloading;
  late ShippingLabel _label = widget.labels.first;
  int? _vesselId;
  late Future<Map<int, String>> _vessels = widget.loadVessels();
  final _photos = <ShippingImageUpload>[];
  bool _picking = false;
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _pickPhotos(
    Future<List<ShippingImageUpload>> Function() pick,
  ) async {
    setState(() {
      _picking = true;
      _error = null;
    });
    try {
      final photos = await pick();
      if (mounted) setState(() => _photos.addAll(photos));
    } catch (error) {
      if (mounted) setState(() => _error = 'Could not add photos: $error');
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  Future<void> _submit(int vesselId, String vesselName) async {
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final remarks = _remarks.text.trim();
      await widget.onSubmit(
        CargoMovement(
          id: widget.nextId,
          type: _type,
          shippingLabelId: _label.id,
          vesselId: vesselId,
          vesselName: vesselName,
          remarks: remarks.isEmpty ? null : remarks,
          createdAt: DateTime.now(),
          items: [
            ShippingListItem(
              id: 10000 + widget.cargo.id,
              cargoId: widget.cargo.id,
              cargoName: widget.cargo.name,
              remarks: remarks.isEmpty ? null : remarks,
              pendingImages: List.of(_photos),
            ),
          ],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        setState(() {
          _submitting = false;
          _error = 'Could not record cargo operation: $error';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_submitting && !_picking,
    child: SafeArea(
      top: false,
      child: FutureBuilder<Map<int, String>>(
        future: _vessels,
        builder: (context, snapshot) => _form(context, snapshot),
      ),
    ),
  );

  Widget _form(BuildContext context, AsyncSnapshot<Map<int, String>> snapshot) {
    final vessels = snapshot.data ?? const <int, String>{};
    final vesselId = _vesselId;
    final busy = _submitting || _picking;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        18,
        20,
        18,
        MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Record cargo operation',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 5),
            Text(
              'CGO-${widget.cargo.id} Â· ${widget.cargo.name}',
              style: const TextStyle(color: Color(0xFF6F7F8B), fontSize: 11),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<CargoMovementType>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Operation type'),
              items: CargoMovementType.values
                  .map(
                    (type) =>
                        DropdownMenuItem(value: type, child: Text(type.label)),
                  )
                  .toList(),
              onChanged: busy
                  ? null
                  : (value) => setState(() => _type = value!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<ShippingLabel>(
              initialValue: _label,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Shipping label'),
              items: widget.labels
                  .map(
                    (label) => DropdownMenuItem(
                      value: label,
                      child: Text(
                        'SHP-${label.id} Â· ${label.shippingCompanyName}',
                      ),
                    ),
                  )
                  .toList(),
              onChanged: busy
                  ? null
                  : (value) => setState(() => _label = value!),
            ),
            const SizedBox(height: 12),
            if (snapshot.connectionState != ConnectionState.done)
              const LinearProgressIndicator(semanticsLabel: 'Loading vessels')
            else if (snapshot.hasError || vessels.isEmpty)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      snapshot.hasError
                          ? 'Could not load vessels: ${snapshot.error}'
                          : 'No vessels are available.',
                    ),
                  ),
                  TextButton(
                    onPressed: busy
                        ? null
                        : () => setState(() {
                            _vesselId = null;
                            _vessels = widget.loadVessels();
                          }),
                    child: const Text('Retry'),
                  ),
                ],
              )
            else
              DropdownButtonFormField<int>(
                initialValue: vesselId,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Associated vessel',
                ),
                items: [
                  for (final vessel in vessels.entries)
                    DropdownMenuItem(
                      value: vessel.key,
                      child: Text(
                        '${vessel.value} (VES-${vessel.key})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: busy
                    ? null
                    : (value) => setState(() => _vesselId = value),
              ),
            const SizedBox(height: 12),
            TextField(
              controller: _remarks,
              enabled: !busy,
              maxLines: 3,
              maxLength: 2000,
              decoration: const InputDecoration(
                labelText: 'Remarks (optional)',
              ),
            ),
            const SizedBox(height: 12),
            ShippingPhotoEditor(
              images: _photos,
              loading: _picking,
              onAdd: _submitting ? null : () => _pickPhotos(pickShippingPhotos),
              onRemove: busy
                  ? null
                  : (index) => setState(() => _photos.removeAt(index)),
            ),
            TextButton.icon(
              onPressed: busy ? null : () => _pickPhotos(takeShippingPhoto),
              icon: const Icon(Icons.photo_camera_outlined),
              label: const Text('Take photo'),
            ),
            if (_error != null)
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed:
                    busy || vesselId == null || !vessels.containsKey(vesselId)
                    ? null
                    : () => _submit(vesselId, vessels[vesselId]!),
                icon: const Icon(Icons.check_circle_outline_rounded),
                label: Text(
                  _submitting ? 'Savingâ€¦' : 'Confirm cargo operation',
                ),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: busy ? null : () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
