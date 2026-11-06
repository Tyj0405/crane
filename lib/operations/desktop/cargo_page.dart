import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

enum CargoView { shippingLabels, catalogue, containers, movements }

class CargoPage extends StatefulWidget {
  const CargoPage({
    super.key,
    required this.cargos,
    required this.containers,
    required this.labels,
    required this.movements,
    this.availableViews = const [
      CargoView.shippingLabels,
      CargoView.catalogue,
      CargoView.containers,
      CargoView.movements,
    ],
    this.initialView = CargoView.shippingLabels,
  }) : assert(availableViews.length > 0);

  final List<Cargo> cargos;
  final List<CargoContainer> containers;
  final List<ShippingLabel> labels;
  final List<CargoMovement> movements;
  final List<CargoView> availableViews;
  final CargoView initialView;

  @override
  State<CargoPage> createState() => _CargoPageState();
}

class _CargoPageState extends State<CargoPage> {
  late CargoView _view;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _view = widget.availableViews.contains(widget.initialView)
        ? widget.initialView
        : widget.availableViews.first;
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 1000
                ? 4
                : constraints.maxWidth >= 650
                ? 2
                : 1;
            final width =
                (constraints.maxWidth - ((columns - 1) * 14)) / columns;
            final quantity = widget.cargos.fold<double>(
              0,
              (sum, c) => sum + c.quantity,
            );
            return Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                if (widget.availableViews.contains(CargoView.shippingLabels))
                  MetricCard(
                    width: width,
                    label: 'Shipping labels',
                    value: '${widget.labels.length}',
                    helper: 'Between registered companies',
                    icon: Icons.local_shipping_outlined,
                    color: const Color(0xFF397BC5),
                    onTap: () =>
                        setState(() => _view = CargoView.shippingLabels),
                  ),
                if (widget.availableViews.contains(CargoView.catalogue))
                  MetricCard(
                    width: width,
                    label: 'Cargo catalogue',
                    value: '${widget.cargos.length}',
                    helper: '${formatNumber(quantity)} total units',
                    icon: Icons.inventory_2_outlined,
                    color: const Color(0xFF0B8D83),
                    onTap: () => setState(() => _view = CargoView.catalogue),
                  ),
                if (widget.availableViews.contains(CargoView.containers))
                  MetricCard(
                    width: width,
                    label: 'Containers',
                    value: '${widget.containers.length}',
                    helper: 'Standard size + cargo links',
                    icon: Icons.view_in_ar_outlined,
                    color: const Color(0xFF7B6A9D),
                    onTap: () => setState(() => _view = CargoView.containers),
                  ),
                if (widget.availableViews.contains(CargoView.movements))
                  MetricCard(
                    width: width,
                    label: 'Onloading / unloading',
                    value: '${widget.movements.length}',
                    helper: 'Movement labels and evidence',
                    icon: Icons.directions_boat_outlined,
                    color: const Color(0xFFF09A36),
                    onTap: () => setState(() => _view = CargoView.movements),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    if (widget.availableViews.contains(
                      CargoView.shippingLabels,
                    ))
                      _ViewChip(
                        label: 'Shipping',
                        selected: _view == CargoView.shippingLabels,
                        onTap: () =>
                            setState(() => _view = CargoView.shippingLabels),
                      ),
                    if (widget.availableViews.contains(CargoView.catalogue))
                      _ViewChip(
                        label: 'Cargo catalogue',
                        selected: _view == CargoView.catalogue,
                        onTap: () =>
                            setState(() => _view = CargoView.catalogue),
                      ),
                    if (widget.availableViews.contains(CargoView.containers))
                      _ViewChip(
                        label: 'Containers',
                        selected: _view == CargoView.containers,
                        onTap: () =>
                            setState(() => _view = CargoView.containers),
                      ),
                    if (widget.availableViews.contains(CargoView.movements))
                      _ViewChip(
                        label: 'Onloading / unloading',
                        selected: _view == CargoView.movements,
                        onTap: () =>
                            setState(() => _view = CargoView.movements),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2F7F8),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    widget.availableViews.contains(CargoView.shippingLabels)
                        ? 'Schema coverage: shipping labels, routes and list items together with onloading and unloading movement records.'
                        : 'Schema coverage: cargo catalogue, containers, standardized sizes and container-to-cargo relationships.',
                    style: const TextStyle(
                      color: Color(0xFF4E6B73),
                      fontSize: 10,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: 360,
                  child: TextField(
                    onChanged: (value) => setState(() => _query = value),
                    decoration: const InputDecoration(
                      hintText: 'Search current cargo view',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Divider(),
                _table(),
              ],
            ),
          ),
        ),
      ],
    ),
  );

  Widget _table() {
    final query = _query.toLowerCase().trim();
    switch (_view) {
      case CargoView.shippingLabels:
        final labels = widget.labels.where(
          (label) =>
              query.isEmpty ||
              label.companyName.toLowerCase().contains(query) ||
              label.shippingCompanyName.toLowerCase().contains(query) ||
              label.id.toString().contains(query),
        );
        return HorizontalTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('LABEL ID')),
              DataColumn(label: Text('OWNER COMPANY')),
              DataColumn(label: Text('SHIPPING COMPANY')),
              DataColumn(label: Text('ROUTE')),
              DataColumn(label: Text('ITEMS')),
              DataColumn(label: Text('EVIDENCE')),
              DataColumn(label: Text('CREATED AT')),
              DataColumn(label: Text('REMARKS')),
            ],
            rows: labels.map((label) {
              final routes = [...label.routes]
                ..sort((a, b) => a.orderNo.compareTo(b.orderNo));
              return DataRow(
                cells: [
                  DataCell(
                    Text(
                      'SHP-${label.id}',
                      style: const TextStyle(
                        color: Color(0xFF0B6E75),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  DataCell(Text(label.companyName)),
                  DataCell(Text(label.shippingCompanyName)),
                  DataCell(
                    SizedBox(
                      width: 230,
                      child: Text(
                        routes.map((r) => r.addressLabel).join(' → '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  DataCell(Text('${label.items.length}')),
                  DataCell(
                    Text(
                      '${label.items.expand((item) => item.images).length} image(s)',
                    ),
                  ),
                  DataCell(Text(formatDateTime(label.createdAt))),
                  DataCell(Text(label.remarks ?? '—')),
                ],
              );
            }).toList(),
          ),
        );
      case CargoView.catalogue:
        final cargos = widget.cargos.where(
          (cargo) =>
              query.isEmpty ||
              cargo.name.toLowerCase().contains(query) ||
              cargo.description.toLowerCase().contains(query),
        );
        return HorizontalTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('CARGO ID')),
              DataColumn(label: Text('NAME')),
              DataColumn(label: Text('DESCRIPTION')),
              DataColumn(label: Text('QUANTITY')),
              DataColumn(label: Text('UNIT SIZE (H × W × L)')),
            ],
            rows: cargos
                .map(
                  (cargo) => DataRow(
                    cells: [
                      DataCell(Text('CGO-${cargo.id}')),
                      DataCell(
                        Text(
                          cargo.name,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      DataCell(
                        SizedBox(width: 260, child: Text(cargo.description)),
                      ),
                      DataCell(
                        Text(
                          '${formatNumber(cargo.quantity)} ${cargo.unitAbbreviation}',
                        ),
                      ),
                      DataCell(
                        Text(
                          '${cargo.unitHeightM} × ${cargo.unitWidthM} × ${cargo.unitLengthM} m',
                        ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
        );
      case CargoView.containers:
        final containers = widget.containers.where((container) {
          final cargoNames = widget.cargos
              .where((cargo) => container.cargoIds.contains(cargo.id))
              .map((cargo) => cargo.name)
              .join(' ')
              .toLowerCase();
          return query.isEmpty ||
              container.cin.toLowerCase().contains(query) ||
              container.size.label.toLowerCase().contains(query) ||
              cargoNames.contains(query);
        });
        return HorizontalTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('CONTAINER ID')),
              DataColumn(label: Text('CIN')),
              DataColumn(label: Text('STANDARD SIZE')),
              DataColumn(label: Text('SIZE ID')),
              DataColumn(label: Text('LINKED CARGOS')),
              DataColumn(label: Text('RELATION')),
            ],
            rows: containers.map((container) {
              final cargoNames = widget.cargos
                  .where((cargo) => container.cargoIds.contains(cargo.id))
                  .map((cargo) => 'CGO-${cargo.id} · ${cargo.name}')
                  .join(', ');
              return DataRow(
                cells: [
                  DataCell(Text('CTR-${container.id}')),
                  DataCell(
                    Text(
                      container.cin,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  DataCell(Text(container.size.label)),
                  DataCell(Text('${container.size.id}')),
                  DataCell(
                    SizedBox(
                      width: 320,
                      child: Text(cargoNames.isEmpty ? '—' : cargoNames),
                    ),
                  ),
                  const DataCell(Text('container_cargos')),
                ],
              );
            }).toList(),
          ),
        );
      case CargoView.movements:
        final movements = widget.movements.where(
          (movement) =>
              query.isEmpty ||
              movement.vesselName.toLowerCase().contains(query) ||
              movement.type.label.toLowerCase().contains(query),
        );
        return HorizontalTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('MOVEMENT ID')),
              DataColumn(label: Text('TYPE')),
              DataColumn(label: Text('VESSEL')),
              DataColumn(label: Text('SHIPPING LABEL')),
              DataColumn(label: Text('CARGO ITEMS')),
              DataColumn(label: Text('EVIDENCE')),
              DataColumn(label: Text('CREATED AT')),
              DataColumn(label: Text('REMARKS')),
            ],
            rows: movements
                .map(
                  (movement) => DataRow(
                    cells: [
                      DataCell(
                        Text(
                          '${movement.type == CargoMovementType.onloading ? 'ONL' : 'UNL'}-${movement.id}',
                        ),
                      ),
                      DataCell(
                        StatusChip(
                          label: movement.type.label,
                          color: movement.type.color,
                        ),
                      ),
                      DataCell(Text(movement.vesselName)),
                      DataCell(Text('SHP-${movement.shippingLabelId}')),
                      DataCell(
                        Text(movement.items.map((i) => i.cargoName).join(', ')),
                      ),
                      DataCell(
                        Text(
                          '${movement.items.expand((item) => item.images).length} image(s)',
                        ),
                      ),
                      DataCell(Text(formatDateTime(movement.createdAt))),
                      DataCell(Text(movement.remarks ?? '—')),
                    ],
                  ),
                )
                .toList(),
          ),
        );
    }
  }
}

class _ViewChip extends StatelessWidget {
  const _ViewChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ChoiceChip(
    label: Text(label),
    selected: selected,
    onSelected: (_) => onTap(),
    showCheckmark: false,
    selectedColor: const Color(0xFFDAEFEE),
  );
}
