import 'package:flutter/material.dart';

import '../models.dart';
import 'mobile_common.dart';

class MobileCargoPage extends StatefulWidget {
  const MobileCargoPage({
    super.key,
    required this.cargos,
    required this.labels,
    required this.movements,
    required this.onCreateMovement,
    this.onGetCargoDetails,
  });

  final List<Cargo> cargos;
  final List<ShippingLabel> labels;
  final List<CargoMovement> movements;
  final Future<void> Function(CargoMovement) onCreateMovement;
  final Future<CargoDetailsSnapshot> Function(int cargoId)? onGetCargoDetails;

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
    final movement = await showModalBottomSheet<CargoMovement>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) =>
          _CargoUpdateSheet(cargo: cargo, labels: labels, nextId: maxId + 1),
    );
    if (movement == null) return;
    await widget.onCreateMovement(movement);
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
                            if (movement != null &&
                                movement.items
                                    .expand((item) => item.images)
                                    .isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.image_outlined,
                                    color: Color(0xFF0B737A),
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${movement.items.expand((item) => item.images).length} evidence image(s)',
                                    style: const TextStyle(
                                      color: Color(0xFF0B737A),
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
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
  });

  final Cargo cargo;
  final List<ShippingLabel> labels;
  final int nextId;

  @override
  State<_CargoUpdateSheet> createState() => _CargoUpdateSheetState();
}

class _CargoUpdateSheetState extends State<_CargoUpdateSheet> {
  final _remarks = TextEditingController();
  CargoMovementType _type = CargoMovementType.onloading;
  late ShippingLabel _label = widget.labels.first;
  String _vessel = 'MV Ocean Star';
  bool _includeEvidence = false;

  @override
  void dispose() {
    _remarks.dispose();
    super.dispose();
  }

  void _submit() {
    Navigator.pop(
      context,
      CargoMovement(
        id: widget.nextId,
        type: _type,
        shippingLabelId: _label.id,
        vesselId: switch (_vessel) {
          'MV Ocean Star' => 61,
          'MV Eastern Crest' => 62,
          _ => 63,
        },
        vesselName: _vessel,
        remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
        createdAt: DateTime.now(),
        items: [
          ShippingListItem(
            id: 10000 + widget.cargo.id,
            cargoId: widget.cargo.id,
            cargoName: widget.cargo.name,
            images: _includeEvidence
                ? [
                    RecordImage(
                      file: SchemaFile(
                        id: 60000 + widget.nextId,
                        filename: '${_type.name}_${widget.nextId}_evidence.jpg',
                        url:
                            'mock://files/${_type.name}_${widget.nextId}_evidence.jpg',
                        sizeKb: 670,
                        mimetype: 'image/jpeg',
                        uploaderId: 201,
                      ),
                      remarks: 'Mock cargo operation evidence.',
                    ),
                  ]
                : const [],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      18,
      0,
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
            'CGO-${widget.cargo.id} · ${widget.cargo.name}',
            style: const TextStyle(color: Color(0xFF6F7F8B), fontSize: 11),
          ),
          const SizedBox(height: 14),
          const MobileMockNotice(
            message:
                'The supplied schema represents cargo operations with onloading_labels and unloading_labels, so this form records one of those movement types.',
          ),
          const SizedBox(height: 13),
          DropdownButtonFormField<CargoMovementType>(
            initialValue: _type,
            decoration: const InputDecoration(labelText: 'Operation type'),
            items: CargoMovementType.values
                .map(
                  (type) =>
                      DropdownMenuItem(value: type, child: Text(type.label)),
                )
                .toList(),
            onChanged: (value) => setState(() => _type = value!),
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
                      'SHP-${label.id} · ${label.shippingCompanyName}',
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => _label = value!),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _vessel,
            decoration: const InputDecoration(labelText: 'Associated vessel'),
            items: const [
              DropdownMenuItem(
                value: 'MV Ocean Star',
                child: Text('MV Ocean Star'),
              ),
              DropdownMenuItem(
                value: 'MV Eastern Crest',
                child: Text('MV Eastern Crest'),
              ),
              DropdownMenuItem(
                value: 'MV Straits Pioneer',
                child: Text('MV Straits Pioneer'),
              ),
            ],
            onChanged: (value) => setState(() => _vessel = value!),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _remarks,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Remarks (optional)'),
          ),
          const SizedBox(height: 12),
          MobileEvidencePlaceholder(
            selected: _includeEvidence,
            onChanged: (value) => setState(() => _includeEvidence = value),
            tableLabel: _type == CargoMovementType.onloading
                ? 'onloading_list_item_images'
                : 'unloading_list_item_images',
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.check_circle_outline_rounded),
              label: const Text('Confirm cargo operation'),
            ),
          ),
        ],
      ),
    ),
  );
}
