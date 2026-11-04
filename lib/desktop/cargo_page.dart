import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

enum CargoView { shippingLabels, catalogue, movements }

class CargoPage extends StatefulWidget {
  const CargoPage({
    super.key,
    required this.cargos,
    required this.labels,
    required this.movements,
  });

  final List<Cargo> cargos;
  final List<ShippingLabel> labels;
  final List<CargoMovement> movements;

  @override
  State<CargoPage> createState() => _CargoPageState();
}

class _CargoPageState extends State<CargoPage> {
  CargoView _view = CargoView.shippingLabels;
  String _query = '';

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 850 ? 3 : 1;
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
                MetricCard(
                  width: width,
                  label: 'Shipping labels',
                  value: '${widget.labels.length}',
                  helper: 'Between registered companies',
                  icon: Icons.local_shipping_outlined,
                  color: const Color(0xFF397BC5),
                  onTap: () => setState(() => _view = CargoView.shippingLabels),
                ),
                MetricCard(
                  width: width,
                  label: 'Cargo catalogue',
                  value: '${widget.cargos.length}',
                  helper: '${formatNumber(quantity)} total units',
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFF0B8D83),
                  onTap: () => setState(() => _view = CargoView.catalogue),
                ),
                MetricCard(
                  width: width,
                  label: 'Movement labels',
                  value: '${widget.movements.length}',
                  helper: 'Onloading + unloading',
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
                    _ViewChip(
                      label: 'Shipping labels',
                      selected: _view == CargoView.shippingLabels,
                      onTap: () =>
                          setState(() => _view = CargoView.shippingLabels),
                    ),
                    _ViewChip(
                      label: 'Cargo catalogue',
                      selected: _view == CargoView.catalogue,
                      onTap: () => setState(() => _view = CargoView.catalogue),
                    ),
                    _ViewChip(
                      label: 'Loading / unloading',
                      selected: _view == CargoView.movements,
                      onTap: () => setState(() => _view = CargoView.movements),
                    ),
                  ],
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
