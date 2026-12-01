import '../../api/harbour_api.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../widgets/harbour_paginated_table.dart';
import '../cargo_movement_details_dialog.dart';
import '../models.dart';
import '../shipping_photos.dart';
import 'common.dart';
import 'shipping_label_details_dialog.dart';

enum CargoView { overview, shippingLabels, catalogue, containers, movements }

class CargoPage extends StatefulWidget {
  const CargoPage({
    super.key,
    required this.cargos,
    required this.containers,
    required this.labels,
    required this.movements,
    this.unitOfMeasures = const [],
    this.containerSizes = const [],
    this.loading = false,
    this.errorMessage,
    this.onRefresh,
    this.onGetCargoDetails,
    this.onCreateCargo,
    this.onUpdateCargo,
    this.onSaveContainer,
    this.onCreateShippingLabel,
    this.onGetShippingFormOptions,
    this.onGetShippingLabel,
    this.onEditShippingLabel,
    this.onDeleteShippingLabel,
    this.onRemoveShippingLabelPhoto,
    this.onUpdateShippingItem,
    this.onRemoveShippingItem,
    this.onGetMovementDetails,
    this.movementGateway,
    this.onMovementChanged,
    this.onViewShippingFile,
    this.onPickShippingPhotos,
    this.onViewSelected,
    this.availableViews = const [
      CargoView.overview,
      CargoView.shippingLabels,
      CargoView.catalogue,
      CargoView.containers,
      CargoView.movements,
    ],
    this.initialView = CargoView.overview,
  }) : assert(availableViews.length > 0);

  final ShippingGateway? movementGateway;
  final Future<void> Function()? onMovementChanged;
  final Future<void> Function(
    int, {
    int? cargoId,
    String? remarks,
    List<ShippingImageUpload> photos,
  })?
  onUpdateShippingItem;
  final Future<void> Function(int)? onRemoveShippingItem;
  final List<Cargo> cargos;
  final List<CargoContainer> containers;
  final List<ShippingLabel> labels;
  final List<CargoMovement> movements;
  final List<CargoUnitOfMeasure> unitOfMeasures;
  final List<ContainerStandardizedSize> containerSizes;
  final bool loading;
  final String? errorMessage;
  final Future<void> Function()? onRefresh;
  final Future<CargoDetailsSnapshot> Function(int cargoId)? onGetCargoDetails;
  final Future<void> Function(Cargo)? onCreateCargo;
  final Future<void> Function(Cargo)? onUpdateCargo;
  final Future<void> Function(CargoContainer)? onSaveContainer;
  final Future<void> Function(ShippingLabel)? onCreateShippingLabel;
  final Future<ShippingFormOptions> Function()? onGetShippingFormOptions;
  final Future<ShippingLabel> Function(int labelId)? onGetShippingLabel;
  final Future<void> Function(int labelId, ShippingLabelEdit edit)?
  onEditShippingLabel;
  final Future<void> Function(int labelId)? onDeleteShippingLabel;
  final Future<void> Function(int itemId, int fileId)?
  onRemoveShippingLabelPhoto;
  final Future<CargoMovement> Function(CargoMovement)? onGetMovementDetails;
  final Future<Uint8List> Function(int fileId)? onViewShippingFile;
  final Future<List<ShippingImageUpload>> Function()? onPickShippingPhotos;
  final ValueChanged<CargoView>? onViewSelected;
  final List<CargoView> availableViews;
  final CargoView initialView;

  @override
  State<CargoPage> createState() => _CargoPageState();
}

class _CargoPageState extends State<CargoPage> {
  late CargoView _view;
  String _query = '';
  bool _refreshing = false;
  String _movementFilter = 'All movements';

  @override
  void initState() {
    super.initState();
    _view = widget.availableViews.contains(widget.initialView)
        ? widget.initialView
        : widget.availableViews.first;
  }

  Future<void> _refresh() async {
    if (_refreshing || widget.loading || widget.onRefresh == null) return;
    setState(() => _refreshing = true);
    try {
      await widget.onRefresh!();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(HarbourApiException.from(error).message)),
        );
      }
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  String get _refreshTooltip => switch (_view) {
    CargoView.overview => 'Refresh cargo overview',
    CargoView.catalogue => 'Refresh cargo records',
    CargoView.containers => 'Refresh containers',
    CargoView.shippingLabels => 'Refresh shipping labels',
    CargoView.movements =>
      _isCargoDashboard ? 'Refresh cargo tracking' : 'Refresh movement records',
  };

  void _selectView(CargoView view) {
    final onViewSelected = widget.onViewSelected;
    if (onViewSelected != null) {
      onViewSelected(view);
      return;
    }
    setState(() => _view = view);
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(
      children: [
        if (widget.loading || _refreshing)
          const LinearProgressIndicator(minHeight: 3),
        if (widget.errorMessage case final String message) ...[
          MaterialBanner(
            content: Text(message),
            leading: const Icon(Icons.cloud_off_outlined),
            actions: [
              TextButton(
                onPressed:
                    widget.loading || _refreshing || widget.onRefresh == null
                    ? null
                    : _refresh,
                child: const Text('Retry'),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _pageTitle,
                    style: const TextStyle(
                      color: Color(0xFF172838),
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _pageDescription,
                    style: const TextStyle(
                      color: Color(0xFF71808E),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (widget.availableViews.contains(CargoView.overview) &&
                _view != CargoView.overview)
              TextButton.icon(
                onPressed: () => _selectView(CargoView.overview),
                icon: const Icon(Icons.dashboard_outlined),
                label: const Text('Back to overview'),
              ),
          ],
        ),
        const SizedBox(height: 16),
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
                    onTap: () => _selectView(CargoView.shippingLabels),
                  ),
                if (widget.availableViews.contains(CargoView.catalogue))
                  MetricCard(
                    width: width,
                    label: 'Cargo catalogue',
                    value: '${widget.cargos.length}',
                    helper: '${formatNumber(quantity)} total units',
                    icon: Icons.inventory_2_outlined,
                    color: const Color(0xFF0B8D83),
                    onTap: () => _selectView(CargoView.catalogue),
                  ),
                if (widget.availableViews.contains(CargoView.containers))
                  MetricCard(
                    width: width,
                    label: 'Containers',
                    value: '${widget.containers.length}',
                    helper: 'Standard size + cargo links',
                    icon: Icons.view_in_ar_outlined,
                    color: const Color(0xFF7B6A9D),
                    onTap: () => _selectView(CargoView.containers),
                  ),
                if (widget.availableViews.contains(CargoView.movements))
                  MetricCard(
                    width: width,
                    label: _isCargoDashboard
                        ? 'Cargo tracking'
                        : 'Onloading / unloading',
                    value: '${widget.movements.length}',
                    helper: _isCargoDashboard
                        ? 'Current status and movement history'
                        : 'Movement labels and evidence',
                    icon: Icons.directions_boat_outlined,
                    color: const Color(0xFFF09A36),
                    onTap: () => _selectView(CargoView.movements),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        SectionCard(
          title: _viewTitle,
          subtitle: _viewDescription,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                children: [
                  if (widget.availableViews.contains(CargoView.overview))
                    _ViewChip(
                      label: 'Overview',
                      selected: _view == CargoView.overview,
                      onTap: () => _selectView(CargoView.overview),
                    ),
                  if (widget.availableViews.contains(CargoView.shippingLabels))
                    _ViewChip(
                      label: 'Shipping labels',
                      selected: _view == CargoView.shippingLabels,
                      onTap: () => _selectView(CargoView.shippingLabels),
                    ),
                  if (widget.availableViews.contains(CargoView.catalogue))
                    _ViewChip(
                      label: 'Cargo records',
                      selected: _view == CargoView.catalogue,
                      onTap: () => _selectView(CargoView.catalogue),
                    ),
                  if (widget.availableViews.contains(CargoView.containers))
                    _ViewChip(
                      label: 'Containers',
                      selected: _view == CargoView.containers,
                      onTap: () => _selectView(CargoView.containers),
                    ),
                  if (widget.availableViews.contains(CargoView.movements))
                    _ViewChip(
                      label: _isCargoDashboard
                          ? 'Cargo tracking'
                          : 'Movement records',
                      selected: _view == CargoView.movements,
                      onTap: () => _selectView(CargoView.movements),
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
                  _scopeMessage,
                  style: const TextStyle(
                    color: Color(0xFF4E6B73),
                    fontSize: 10,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (_view != CargoView.overview) ...[
                    SizedBox(
                      width: 360,
                      child: TextField(
                        onChanged: (value) => setState(() => _query = value),
                        decoration: InputDecoration(
                          hintText: switch (_view) {
                            CargoView.shippingLabels =>
                              'Search shipping label or company',
                            CargoView.containers => 'Search container or cargo',
                            CargoView.movements =>
                              'Search vessel or movement type',
                            _ => 'Search cargo ID or name',
                          },
                          prefixIcon: const Icon(Icons.search_rounded),
                        ),
                      ),
                    ),
                  ],
                  if (_view == CargoView.movements && _isCargoDashboard)
                    SizedBox(
                      width: 240,
                      child: DropdownButtonFormField<String>(
                        initialValue: _movementFilter,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Current cargo status',
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'All movements',
                            child: Text('All movements'),
                          ),
                          DropdownMenuItem(
                            value: 'Registered',
                            child: Text('Registered'),
                          ),
                          DropdownMenuItem(
                            value: 'Onloading',
                            child: Text('Onloading'),
                          ),
                          DropdownMenuItem(
                            value: 'Unloading',
                            child: Text('Unloading'),
                          ),
                        ],
                        onChanged: (value) => setState(
                          () => _movementFilter = value ?? 'All movements',
                        ),
                      ),
                    ),
                  if (_primaryActionLabel != null)
                    FilledButton.icon(
                      onPressed: _openPrimaryAction,
                      icon: Icon(_primaryActionIcon),
                      label: Text(_primaryActionLabel!),
                    ),
                  IconButton.filledTonal(
                    tooltip: _refreshTooltip,
                    onPressed:
                        widget.loading ||
                            _refreshing ||
                            widget.onRefresh == null
                        ? null
                        : _refresh,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(),
              _table(),
            ],
          ),
        ),
      ],
    ),
  );

  bool get _isCargoDashboard =>
      widget.availableViews.contains(CargoView.overview);

  String get _pageTitle =>
      _isCargoDashboard ? 'Cargo operations dashboard' : 'Shipping operations';

  String get _pageDescription => _isCargoDashboard
      ? 'Register cargo first, then link containers and track loading or unloading activity.'
      : 'Manage shipping labels and review onloading or unloading records.';

  String get _viewTitle => switch (_view) {
    CargoView.overview => 'Cargo overview',
    CargoView.shippingLabels => 'Shipping label records',
    CargoView.catalogue => 'Cargo records',
    CargoView.containers => 'Container links',
    CargoView.movements =>
      _isCargoDashboard
          ? 'Cargo tracking and history'
          : 'Loading and unloading records',
  };

  String get _viewDescription => switch (_view) {
    CargoView.overview =>
      'A single operational summary. Open a sub-dashboard below when you need to manage records.',
    CargoView.shippingLabels =>
      'Review cargo ownership, shipping companies, routes and label contents.',
    CargoView.catalogue => 'Create and maintain cargo master information only.',
    CargoView.containers =>
      'Register standardized containers and manage their cargo links.',
    CargoView.movements =>
      _isCargoDashboard
          ? 'Track each cargo record by its latest operation and complete movement history.'
          : 'Review each recorded onloading or unloading operation by shipping label.',
  };

  String get _scopeMessage => switch (_view) {
    CargoView.overview =>
      'Workflow: register cargo → link a container or shipping label → record loading/unloading → review current status and history.',
    CargoView.shippingLabels =>
      'Shipping labels connect cargo with companies, ordered routes and later vessel movements.',
    CargoView.catalogue =>
      'Cargo records contain name, description, quantity, unit of measure and unit dimensions. Related entities are linked later.',
    CargoView.containers =>
      'Containers use standardized sizes; container_cargos stores the cargo links.',
    CargoView.movements =>
      _isCargoDashboard
          ? 'Each row represents one cargo. Current status is derived from its latest movement.'
          : 'Each row represents one shipping movement and the cargo items recorded in it.',
  };

  String? get _primaryActionLabel => switch (_view) {
    CargoView.overview => null,
    CargoView.shippingLabels when widget.onCreateShippingLabel != null =>
      'Create shipping label',
    CargoView.catalogue when widget.onCreateCargo != null => 'Register cargo',
    CargoView.containers when widget.onSaveContainer != null =>
      'Register container',
    _ => null,
  };

  IconData get _primaryActionIcon => switch (_view) {
    CargoView.overview => Icons.dashboard_outlined,
    CargoView.shippingLabels => Icons.add_card_outlined,
    CargoView.catalogue => Icons.add_box_outlined,
    CargoView.containers => Icons.add_to_photos_outlined,
    CargoView.movements => Icons.history_rounded,
  };

  void _openPrimaryAction() {
    switch (_view) {
      case CargoView.overview:
        break;
      case CargoView.shippingLabels:
        _openShippingLabelForm();
        break;
      case CargoView.catalogue:
        _openCargoForm();
        break;
      case CargoView.containers:
        _openContainerForm();
        break;
      case CargoView.movements:
        break;
    }
  }

  int _nextId(Iterable<int> ids, int fallback) =>
      ids.isEmpty ? fallback : ids.reduce((a, b) => a > b ? a : b) + 1;

  Future<void> _openCargoForm([Cargo? existing]) async {
    final onSave = existing == null
        ? widget.onCreateCargo
        : widget.onUpdateCargo;
    if (onSave == null) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _CargoFormDialog(
        onSave: onSave,
        existing: existing,
        nextId: _nextId(widget.cargos.map((item) => item.id), 301),
        unitOptions: widget.unitOfMeasures.isNotEmpty
            ? {
                for (final item in widget.unitOfMeasures)
                  item.id: item.abbreviation,
              }
            : {
                for (final item in widget.cargos)
                  item.unitOfMeasureId: item.unitAbbreviation,
              },
      ),
    );
  }

  Future<void> _openContainerForm([CargoContainer? existing]) async {
    final onSave = widget.onSaveContainer;
    if (onSave == null) return;
    final sizes = <int, ContainerStandardizedSize>{
      for (final size in widget.containerSizes) size.id: size,
      for (final container in widget.containers)
        container.size.id: container.size,
    }.values.toList();
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _ContainerFormDialog(
        onSave: onSave,
        existing: existing,
        nextId: _nextId(widget.containers.map((item) => item.id), 401),
        sizes: sizes,
        cargos: widget.cargos,
      ),
    );
  }

  Future<void> _openShippingLabelForm() async {
    final onCreate = widget.onCreateShippingLabel;
    if (onCreate == null) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _ShippingLabelFormDialog(
        nextId: _nextId(widget.labels.map((item) => item.id), 701),
        labels: widget.labels,
        cargos: widget.cargos,
        loadOptions: widget.onGetShippingFormOptions,
        onCreate: onCreate,
        onPickPhotos: widget.onPickShippingPhotos ?? pickShippingPhotos,
      ),
    );
  }

  void _showSessionMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  CargoMovement? _latestMovementFor(int cargoId) {
    CargoMovement? latest;
    for (final movement in widget.movements) {
      if (!movement.items.any((item) => item.cargoId == cargoId)) continue;
      if (latest == null || movement.createdAt.isAfter(latest.createdAt)) {
        latest = movement;
      }
    }
    return latest;
  }

  List<ShippingLabel> _labelsFor(int cargoId) => widget.labels
      .where((label) => label.items.any((item) => item.cargoId == cargoId))
      .toList();

  List<CargoContainer> _containersFor(int cargoId) => widget.containers
      .where((container) => container.cargoIds.contains(cargoId))
      .toList();

  String _companyNamesFor(Cargo cargo) {
    final names = _labelsFor(
      cargo.id,
    ).map((label) => label.companyName).toSet();
    names.addAll(cargo.companyNames);
    return names.isEmpty ? 'Not linked' : names.join(', ');
  }

  int _movementEvidenceCount(CargoMovement movement) {
    final loaded = movement.items.expand((item) => item.images).length;
    return loaded > movement.evidenceCount ? loaded : movement.evidenceCount;
  }

  int _labelEvidenceCount(ShippingLabel label) {
    final loaded = label.items.expand((item) => item.images).length;
    return loaded > label.evidenceCount ? loaded : label.evidenceCount;
  }

  Future<void> _showCargoDetails(Cargo cargo) async {
    var resolvedCargo = cargo;
    var labels = _labelsFor(cargo.id)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    var containers = _containersFor(cargo.id);
    var movements =
        widget.movements
            .where(
              (movement) =>
                  movement.items.any((item) => item.cargoId == cargo.id),
            )
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final getDetails = widget.onGetCargoDetails;
    if (getDetails != null) {
      try {
        final details = await getDetails(cargo.id);
        resolvedCargo = details.cargo;
        containers = details.containers;
        movements = details.movements;
        labels = details.shippingLabel == null ? [] : [details.shippingLabel!];
      } catch (error) {
        if (mounted) _showSessionMessage(error.toString());
        return;
      }
    }
    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('CGO-${resolvedCargo.id} · ${resolvedCargo.name}'),
        content: SizedBox(
          width: 720,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const _DialogSectionTitle('Cargo record'),
                _DetailLine('Description', resolvedCargo.description),
                _DetailLine(
                  'Quantity',
                  '${formatNumber(resolvedCargo.quantity)} ${resolvedCargo.unitAbbreviation}',
                ),
                _DetailLine(
                  'Unit of measure',
                  '${resolvedCargo.unitAbbreviation} (UOM-${resolvedCargo.unitOfMeasureId})',
                ),
                _DetailLine(
                  'Unit dimensions',
                  '${resolvedCargo.unitHeightM} × ${resolvedCargo.unitWidthM} × ${resolvedCargo.unitLengthM} m',
                ),
                const SizedBox(height: 16),
                const _DialogSectionTitle('Related records'),
                _DetailLine(
                  'Shipping labels',
                  labels.isEmpty
                      ? 'Not linked'
                      : labels.map((label) => 'SHP-${label.id}').join(', '),
                ),
                _DetailLine(
                  'Companies',
                  labels.isEmpty
                      ? _companyNamesFor(cargo)
                      : labels
                            .map((item) => item.companyName)
                            .toSet()
                            .join(', '),
                ),
                _DetailLine(
                  'Containers',
                  containers.isEmpty
                      ? 'Not linked'
                      : containers
                            .map(
                              (container) =>
                                  '${container.cin} (${container.size.label})',
                            )
                            .join(', '),
                ),
                const SizedBox(height: 16),
                const _DialogSectionTitle('Loading and unloading history'),
                if (movements.isEmpty)
                  const _EmptyDialogMessage(
                    icon: Icons.history_rounded,
                    message:
                        'No loading or unloading record has been linked to this cargo.',
                  )
                else
                  ...movements.map(
                    (movement) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: movement.type.color.withValues(
                          alpha: 0.12,
                        ),
                        child: Icon(
                          movement.type == CargoMovementType.onloading
                              ? Icons.upload_rounded
                              : Icons.download_rounded,
                          color: movement.type.color,
                        ),
                      ),
                      title: Text(
                        '${movement.type.label} · ${movement.vesselName}',
                      ),
                      subtitle: Text(
                        '${formatDateTime(movement.createdAt)} · SHP-${movement.shippingLabelId}\n${movement.remarks ?? 'No remarks'}',
                      ),
                      trailing: Text(
                        '${_movementEvidenceCount(movement)} image(s)',
                      ),
                      onTap: () => _showMovementDetails(movement),
                      isThreeLine: true,
                    ),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showShippingLabelDetails(ShippingLabel label) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ShippingLabelDetailsDialog(
        label: label,
        loadDetails: widget.onGetShippingLabel,
        loadOptions: widget.onGetShippingFormOptions,
        viewFile: widget.onViewShippingFile,
        onEdit: widget.onEditShippingLabel,
        onDelete: widget.onDeleteShippingLabel,
        onRemovePhoto: widget.onRemoveShippingLabelPhoto,
        cargos: widget.cargos,
        onUpdateItem: widget.onUpdateShippingItem,
        onRemoveItem: widget.onRemoveShippingItem,
        pickPhotos: widget.onPickShippingPhotos,
      ),
    );
  }

  void _showMovementDetails(CargoMovement movement) {
    showDialog<void>(
      context: context,
      builder: (context) => CargoMovementDetailsDialog(
        gateway: widget.movementGateway,
        onChanged: widget.onMovementChanged,
        movement: movement,
        loadDetails: widget.onGetMovementDetails,
        viewFile: widget.onViewShippingFile,
      ),
    );
  }

  Widget _overviewDashboard() {
    final registered = widget.cargos
        .where((cargo) => _latestMovementFor(cargo.id) == null)
        .length;
    final onloading = widget.cargos.where((cargo) {
      return _latestMovementFor(cargo.id)?.type == CargoMovementType.onloading;
    }).length;
    final unloading = widget.cargos.where((cargo) {
      return _latestMovementFor(cargo.id)?.type == CargoMovementType.unloading;
    }).length;
    final recentMovements = [...widget.movements]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    void openCargoStatus(String status) {
      if (widget.onViewSelected != null) {
        _selectView(CargoView.movements);
        return;
      }
      setState(() {
        _view = CargoView.movements;
        _movementFilter = status;
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 850 ? 4 : 2;
            final width =
                (constraints.maxWidth - ((columns - 1) * 12)) / columns;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _CargoStatusSummary(
                  width: width,
                  label: 'Registered',
                  value: registered,
                  helper: 'Waiting for a movement record',
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFF6B7785),
                  onTap: () => openCargoStatus('Registered'),
                ),
                _CargoStatusSummary(
                  width: width,
                  label: 'Onloading',
                  value: onloading,
                  helper: 'Latest operation is loading',
                  icon: Icons.upload_rounded,
                  color: const Color(0xFF397BC5),
                  onTap: () => openCargoStatus('Onloading'),
                ),
                _CargoStatusSummary(
                  width: width,
                  label: 'Unloading',
                  value: unloading,
                  helper: 'Latest operation is unloading',
                  icon: Icons.download_rounded,
                  color: const Color(0xFF0B8D83),
                  onTap: () => openCargoStatus('Unloading'),
                ),
                _CargoStatusSummary(
                  width: width,
                  label: 'Linked containers',
                  value: widget.containers.length,
                  helper: 'Open the container sub-dashboard',
                  icon: Icons.view_in_ar_outlined,
                  color: const Color(0xFF7B6A9D),
                  onTap: () => _selectView(CargoView.containers),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 22),
        const Text(
          'Recent cargo activity',
          style: TextStyle(
            color: Color(0xFF1C2E3D),
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'The newest onloading and unloading records across all cargo.',
          style: TextStyle(color: Color(0xFF82909D), fontSize: 10),
        ),
        const SizedBox(height: 10),
        if (recentMovements.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: Text(
                'No cargo movement has been recorded yet.',
                style: TextStyle(color: Color(0xFF82909D)),
              ),
            ),
          )
        else
          ...recentMovements
              .take(5)
              .map(
                (movement) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: movement.type.color.withValues(
                      alpha: 0.11,
                    ),
                    child: Icon(
                      movement.type == CargoMovementType.onloading
                          ? Icons.upload_rounded
                          : Icons.download_rounded,
                      color: movement.type.color,
                    ),
                  ),
                  title: Text(
                    '${movement.type.label} · ${movement.items.map((item) => item.cargoName).join(', ')}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${movement.vesselName} · SHP-${movement.shippingLabelId}',
                  ),
                  trailing: Text(formatDateTime(movement.createdAt)),
                  onTap: () => _showMovementDetails(movement),
                ),
              ),
      ],
    );
  }

  Widget _cargoTrackingTable(String query) {
    final cargos = widget.cargos.where((cargo) {
      final latest = _latestMovementFor(cargo.id);
      final status = latest?.type.label ?? 'Registered';
      final matchesStatus =
          _movementFilter == 'All movements' || status == _movementFilter;
      final matchesQuery =
          query.isEmpty ||
          cargo.id.toString().contains(query) ||
          cargo.name.toLowerCase().contains(query) ||
          status.toLowerCase().contains(query) ||
          (latest?.vesselName.toLowerCase().contains(query) ?? false);
      return matchesStatus && matchesQuery;
    });

    return _ScrollableCargoTable(
      table: DataTable(
        columns: const [
          DataColumn(label: Text('CARGO ID')),
          DataColumn(label: Text('CARGO NAME')),
          DataColumn(label: Text('CURRENT STATUS')),
          DataColumn(label: Text('LATEST VESSEL')),
          DataColumn(label: Text('MOVEMENT RECORDS')),
          DataColumn(label: Text('LATEST UPDATE')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: cargos.map((cargo) {
          final history = widget.movements
              .where(
                (movement) =>
                    movement.items.any((item) => item.cargoId == cargo.id),
              )
              .toList();
          final latest = _latestMovementFor(cargo.id);
          final status = latest?.type.label ?? 'Registered';
          final statusColor = latest?.type.color ?? const Color(0xFF6B7785);
          return DataRow(
            cells: [
              DataCell(Text('CGO-${cargo.id}')),
              DataCell(
                Text(
                  cargo.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              DataCell(StatusChip(label: status, color: statusColor)),
              DataCell(Text(latest?.vesselName ?? 'Not assigned')),
              DataCell(Text('${history.length}')),
              DataCell(
                Text(
                  latest == null
                      ? 'No movement recorded'
                      : formatDateTime(latest.createdAt),
                ),
              ),
              DataCell(
                TextButton.icon(
                  onPressed: () => _showCargoDetails(cargo),
                  icon: const Icon(Icons.history_rounded, size: 18),
                  label: const Text('View history'),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _table() {
    final query = _query.toLowerCase().trim();
    switch (_view) {
      case CargoView.overview:
        return _overviewDashboard();
      case CargoView.shippingLabels:
        final labels = widget.labels.where(
          (label) =>
              query.isEmpty ||
              label.companyName.toLowerCase().contains(query) ||
              label.shippingCompanyName.toLowerCase().contains(query) ||
              label.id.toString().contains(query),
        );
        return _ScrollableCargoTable(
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
              DataColumn(label: Text('ACTIONS')),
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
                  DataCell(Text('${_labelEvidenceCount(label)} image(s)')),
                  DataCell(Text(formatDateTime(label.createdAt))),
                  DataCell(Text(label.remarks ?? '—')),
                  DataCell(
                    TextButton.icon(
                      onPressed: () => _showShippingLabelDetails(label),
                      icon: const Icon(Icons.visibility_outlined, size: 18),
                      label: const Text('View'),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        );
      case CargoView.catalogue:
        final cargos = widget.cargos.where((cargo) {
          return query.isEmpty ||
              cargo.id.toString().contains(query) ||
              cargo.name.toLowerCase().contains(query) ||
              cargo.description.toLowerCase().contains(query) ||
              cargo.unitAbbreviation.toLowerCase().contains(query);
        });
        return _ScrollableCargoTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('CARGO ID')),
              DataColumn(label: Text('NAME')),
              DataColumn(label: Text('QUANTITY')),
              DataColumn(label: Text('UNIT OF MEASURE')),
              DataColumn(label: Text('UNIT SIZE (H × W × L)')),
              DataColumn(label: Text('ACTIONS')),
            ],
            rows: cargos.map((cargo) {
              return DataRow(
                cells: [
                  DataCell(Text('CGO-${cargo.id}')),
                  DataCell(
                    Text(
                      cargo.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  DataCell(
                    Text(
                      '${formatNumber(cargo.quantity)} ${cargo.unitAbbreviation}',
                    ),
                  ),
                  DataCell(Text(cargo.unitAbbreviation)),
                  DataCell(
                    Text(
                      '${cargo.unitHeightM} × ${cargo.unitWidthM} × ${cargo.unitLengthM} m',
                    ),
                  ),
                  DataCell(
                    SizedBox(
                      width: 96,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            tooltip: 'View details and history',
                            onPressed: () => _showCargoDetails(cargo),
                            icon: const Icon(Icons.visibility_outlined),
                          ),
                          IconButton(
                            tooltip: 'Edit cargo record',
                            onPressed: widget.onUpdateCargo == null
                                ? null
                                : () => _openCargoForm(cargo),
                            icon: const Icon(Icons.edit_outlined),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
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
        return _ScrollableCargoTable(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('CONTAINER ID')),
              DataColumn(label: Text('CIN')),
              DataColumn(label: Text('STANDARD SIZE')),
              DataColumn(label: Text('SIZE ID')),
              DataColumn(label: Text('LINKED CARGOS')),
              DataColumn(label: Text('RELATION')),
              DataColumn(label: Text('ACTIONS')),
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
                  DataCell(
                    TextButton.icon(
                      onPressed: widget.onSaveContainer == null
                          ? null
                          : () => _openContainerForm(container),
                      icon: const Icon(Icons.link_rounded, size: 18),
                      label: const Text('Manage links'),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        );
      case CargoView.movements:
        if (_isCargoDashboard) {
          return _cargoTrackingTable(query);
        }
        final movements = widget.movements.where(
          (movement) =>
              query.isEmpty ||
              movement.vesselName.toLowerCase().contains(query) ||
              movement.type.label.toLowerCase().contains(query),
        );
        return _ScrollableCargoTable(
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
              DataColumn(label: Text('ACTIONS')),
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
                        Text('${_movementEvidenceCount(movement)} image(s)'),
                      ),
                      DataCell(Text(formatDateTime(movement.createdAt))),
                      DataCell(Text(movement.remarks ?? '—')),
                      DataCell(
                        TextButton.icon(
                          onPressed: () => _showMovementDetails(movement),
                          icon: const Icon(Icons.visibility_outlined, size: 18),
                          label: const Text('View'),
                        ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
        );
    }
  }
}

class _ScrollableCargoTable extends StatelessWidget {
  const _ScrollableCargoTable({required this.table});

  final DataTable table;

  @override
  Widget build(BuildContext context) => HarbourPaginatedTable(table: table);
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

class _CargoStatusSummary extends StatelessWidget {
  const _CargoStatusSummary({
    required this.width,
    required this.label,
    required this.value,
    required this.helper,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final double width;
  final String label;
  final int value;
  final String helper;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Material(
      color: color.withValues(alpha: 0.07),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$value $label',
                      style: const TextStyle(
                        color: Color(0xFF1C2E3D),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      helper,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF82909D),
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: color, size: 18),
            ],
          ),
        ),
      ),
    ),
  );
}

class _CargoFormDialog extends StatefulWidget {
  const _CargoFormDialog({
    required this.nextId,
    required this.onSave,
    required this.unitOptions,
    this.existing,
  });

  final int nextId;
  final Future<void> Function(Cargo) onSave;
  final Map<int, String> unitOptions;
  final Cargo? existing;

  @override
  State<_CargoFormDialog> createState() => _CargoFormDialogState();
}

class _CargoFormDialogState extends State<_CargoFormDialog> {
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;
  String? _error;
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _quantityController;
  late final TextEditingController _heightController;
  late final TextEditingController _widthController;
  late final TextEditingController _lengthController;
  late final Map<int, String> _unitOptions;
  late int _unitId;

  @override
  void initState() {
    super.initState();
    final cargo = widget.existing;
    _unitOptions = {...widget.unitOptions};
    if (_unitOptions.isEmpty) _unitOptions[1] = 'unit';
    _unitId = cargo?.unitOfMeasureId ?? _unitOptions.keys.first;
    _nameController = TextEditingController(text: cargo?.name ?? '');
    _descriptionController = TextEditingController(
      text: cargo?.description ?? '',
    );
    _quantityController = TextEditingController(
      text: cargo == null ? '' : formatNumber(cargo.quantity),
    );
    _heightController = TextEditingController(
      text: cargo?.unitHeightM.toString() ?? '',
    );
    _widthController = TextEditingController(
      text: cargo?.unitWidthM.toString() ?? '',
    );
    _lengthController = TextEditingController(
      text: cargo?.unitLengthM.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _heightController.dispose();
    _widthController.dispose();
    _lengthController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving) return;
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(
        Cargo(
          id: widget.existing?.id ?? widget.nextId,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          quantity: double.parse(_quantityController.text.trim()),
          unitOfMeasureId: _unitId,
          unitAbbreviation: _unitOptions[_unitId]!,
          unitHeightM: double.parse(_heightController.text.trim()),
          unitWidthM: double.parse(_widthController.text.trim()),
          unitLengthM: double.parse(_lengthController.text.trim()),
        ),
      );
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = HarbourApiException.from(error).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(widget.existing == null ? 'Register cargo' : 'Edit cargo'),
      content: SizedBox(
        width: 720,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                const Text(
                  'Fields follow cargos and unit_of_measures in the ERD.',
                  style: TextStyle(color: Color(0xFF60717F), fontSize: 12),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  enabled: !_saving,
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Cargo name'),
                  validator: _requiredText,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  enabled: !_saving,
                  controller: _descriptionController,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: _requiredText,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 250,
                      child: TextFormField(
                        enabled: !_saving,
                        controller: _quantityController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Quantity',
                        ),
                        validator: _positiveNumber,
                      ),
                    ),
                    SizedBox(
                      width: 250,
                      child: DropdownButtonFormField<int>(
                        initialValue: _unitId,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Unit of measure',
                        ),
                        items: _unitOptions.entries
                            .map(
                              (entry) => DropdownMenuItem(
                                value: entry.key,
                                child: Text(
                                  '${entry.value} (UOM-${entry.key})',
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: _saving
                            ? null
                            : (value) => setState(
                                () =>
                                    _unitId = value ?? _unitOptions.keys.first,
                              ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Unit dimensions (metres)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _DimensionField(
                      enabled: !_saving,
                      controller: _heightController,
                      label: 'Height',
                    ),
                    _DimensionField(
                      enabled: !_saving,
                      controller: _widthController,
                      label: 'Width',
                    ),
                    _DimensionField(
                      enabled: !_saving,
                      controller: _lengthController,
                      label: 'Length',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(
            _saving
                ? 'Saving…'
                : widget.existing == null
                ? 'Register cargo'
                : 'Save changes',
          ),
        ),
      ],
    ),
  );
}

class _DimensionField extends StatelessWidget {
  const _DimensionField({
    required this.controller,
    required this.label,
    this.enabled = true,
  });

  final bool enabled;

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 180,
    child: TextFormField(
      enabled: enabled,
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: '$label (m)'),
      validator: _positiveNumber,
    ),
  );
}

class _ContainerFormDialog extends StatefulWidget {
  const _ContainerFormDialog({
    required this.nextId,
    required this.onSave,
    required this.sizes,
    required this.cargos,
    this.existing,
  });

  final int nextId;
  final Future<void> Function(CargoContainer) onSave;
  final List<ContainerStandardizedSize> sizes;
  final List<Cargo> cargos;
  final CargoContainer? existing;

  @override
  State<_ContainerFormDialog> createState() => _ContainerFormDialogState();
}

class _ContainerFormDialogState extends State<_ContainerFormDialog> {
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;
  String? _error;
  late final TextEditingController _cinController;
  late final Set<int> _cargoIds;
  int? _sizeId;

  @override
  void initState() {
    super.initState();
    _cinController = TextEditingController(text: widget.existing?.cin ?? '');
    _cargoIds = {...?widget.existing?.cargoIds};
    _sizeId = widget.existing?.size.id;
    if (_sizeId == null && widget.sizes.isNotEmpty) {
      _sizeId = widget.sizes.first.id;
    }
  }

  @override
  void dispose() {
    _cinController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving) return;
    if (!_formKey.currentState!.validate() || _sizeId == null) return;
    final size = widget.sizes.firstWhere((item) => item.id == _sizeId);
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(
        CargoContainer(
          id: widget.existing?.id ?? widget.nextId,
          cin: _cinController.text.trim().toUpperCase(),
          size: size,
          cargoIds: _cargoIds.toList()..sort(),
        ),
      );
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = HarbourApiException.from(error).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(
        widget.existing == null
            ? 'Register container'
            : 'Manage container links',
      ),
      content: SizedBox(
        width: 680,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                const Text(
                  'Container details use containers, container_standardized_sizes, and container_cargos.',
                  style: TextStyle(color: Color(0xFF60717F), fontSize: 12),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 280,
                      child: TextFormField(
                        enabled: !_saving,
                        controller: _cinController,
                        textCapitalization: TextCapitalization.characters,
                        maxLength: 11,
                        decoration: const InputDecoration(
                          labelText: 'Container identification number (CIN)',
                          counterText: '',
                        ),
                        validator: (value) {
                          final text = (value?.trim() ?? '').toUpperCase();
                          if (!RegExp(r'^[A-Z]{4}[0-9]{7}$').hasMatch(text)) {
                            return 'Use 4 letters followed by 7 digits';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(
                      width: 280,
                      child: DropdownButtonFormField<int>(
                        initialValue: _sizeId,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Standardized size',
                        ),
                        items: widget.sizes
                            .map(
                              (size) => DropdownMenuItem(
                                value: size.id,
                                child: Text('${size.label} (SIZE-${size.id})'),
                              ),
                            )
                            .toList(),
                        onChanged: _saving || widget.sizes.isEmpty
                            ? null
                            : (value) => setState(() => _sizeId = value),
                        validator: (value) => value == null
                            ? 'No standardized size is available'
                            : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'Linked cargo records',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Selections update the container_cargos relationship.',
                  style: TextStyle(color: Color(0xFF60717F), fontSize: 12),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.cargos
                      .map(
                        (cargo) => FilterChip(
                          label: Text('CGO-${cargo.id} · ${cargo.name}'),
                          selected: _cargoIds.contains(cargo.id),
                          onSelected: _saving
                              ? null
                              : (selected) => setState(() {
                                  if (selected) {
                                    _cargoIds.add(cargo.id);
                                  } else {
                                    _cargoIds.remove(cargo.id);
                                  }
                                }),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(
            _saving
                ? 'Saving…'
                : widget.existing == null
                ? 'Register container'
                : 'Save links',
          ),
        ),
      ],
    ),
  );
}

class _ShippingLabelFormDialog extends StatefulWidget {
  const _ShippingLabelFormDialog({
    required this.nextId,
    required this.labels,
    required this.cargos,
    this.loadOptions,
    required this.onCreate,
    required this.onPickPhotos,
  });

  final int nextId;
  final List<ShippingLabel> labels;
  final List<Cargo> cargos;
  final Future<ShippingFormOptions> Function()? loadOptions;
  final Future<void> Function(ShippingLabel) onCreate;
  final Future<List<ShippingImageUpload>> Function() onPickPhotos;

  @override
  State<_ShippingLabelFormDialog> createState() =>
      _ShippingLabelFormDialogState();
}

class _ShippingLabelFormDialogState extends State<_ShippingLabelFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _remarksController = TextEditingController();
  Map<int, String> _companies = {};
  List<_AddressOption> _addresses = [];
  final Set<int> _cargoIds = {};
  final Map<int, List<ShippingImageUpload>> _photos = {};
  int? _pickingCargoId;
  bool _submitting = false;
  String? _submitError;
  int? _companyId;
  int? _shippingCompanyId;
  int? _originAddressId;
  int? _destinationAddressId;
  String? _selectionError;
  bool _loading = false;
  String? _optionsError;

  @override
  void initState() {
    super.initState();
    if (widget.loadOptions != null) {
      _loadOptions();
      return;
    }
    _companies = {
      for (final label in widget.labels) label.companyId: label.companyName,
      for (final label in widget.labels)
        label.shippingCompanyId: label.shippingCompanyName,
    };
    final addressMap = <int, _AddressOption>{};
    for (final label in widget.labels) {
      for (final route in label.routes) {
        addressMap[route.addressId] = _AddressOption(
          id: route.addressId,
          label: route.addressLabel,
          callsign: route.callsign,
        );
      }
    }
    _addresses = addressMap.values.toList();
    _selectDefaults();
  }

  void _selectDefaults() {
    if (_companies.isNotEmpty) {
      _companyId = _companies.keys.first;
      _shippingCompanyId = _companies.keys.length > 1
          ? _companies.keys.elementAt(1)
          : _companies.keys.first;
    }
    if (_addresses.isNotEmpty) {
      _originAddressId = _addresses.first.id;
      _destinationAddressId = _addresses.length > 1
          ? _addresses[1].id
          : _addresses.first.id;
    }
  }

  Future<void> _loadOptions() async {
    setState(() {
      _loading = true;
      _optionsError = null;
    });
    try {
      final options = await widget.loadOptions!();
      if (!mounted) return;
      setState(() {
        _companies = options.companies;
        _addresses = [
          for (final address in options.addresses.entries)
            _AddressOption(
              id: address.key,
              label: address.value,
              callsign: null,
            ),
        ];
        _selectDefaults();
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _optionsError = error.toString();
      });
    }
  }

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  Future<void> _addPhotos(int cargoId) async {
    if (_pickingCargoId != null || _submitting) return;
    setState(() {
      _pickingCargoId = cargoId;
      _submitError = null;
    });
    try {
      final photos = await widget.onPickPhotos();
      if (!mounted) return;
      setState(() {
        (_photos[cargoId] ??= []).addAll(photos);
        _pickingCargoId = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _pickingCargoId = null;
        _submitError = 'Could not select photos: $error';
      });
    }
  }

  Future<void> _submit() async {
    if (_submitting || _pickingCargoId != null) return;
    final formIsValid = _formKey.currentState!.validate();
    setState(() {
      if (_cargoIds.isEmpty) {
        _selectionError = 'Select at least one cargo record.';
      } else if (_originAddressId == _destinationAddressId) {
        _selectionError = 'Origin and destination must be different.';
      } else {
        _selectionError = null;
      }
    });
    if (!formIsValid || _selectionError != null) return;
    final origin = _addresses.firstWhere(
      (address) => address.id == _originAddressId,
    );
    final destination = _addresses.firstWhere(
      (address) => address.id == _destinationAddressId,
    );
    final selectedCargos = widget.cargos
        .where((cargo) => _cargoIds.contains(cargo.id))
        .toList();
    final label = ShippingLabel(
      id: widget.nextId,
      companyId: _companyId!,
      companyName: _companies[_companyId]!,
      shippingCompanyId: _shippingCompanyId!,
      shippingCompanyName: _companies[_shippingCompanyId]!,
      createdAt: DateTime.now(),
      remarks: _remarksController.text.trim().isEmpty
          ? null
          : _remarksController.text.trim(),
      routes: [
        ShippingRoute(
          orderNo: 1,
          addressId: origin.id,
          addressLabel: origin.label,
          callsign: origin.callsign,
        ),
        ShippingRoute(
          orderNo: 2,
          addressId: destination.id,
          addressLabel: destination.label,
          callsign: destination.callsign,
        ),
      ],
      items: [
        for (final cargo in selectedCargos)
          ShippingListItem(
            id: 0,
            cargoId: cargo.id,
            cargoName: cargo.name,
            pendingImages: List.of(_photos[cargo.id] ?? []),
          ),
      ],
    );
    setState(() {
      _submitting = true;
      _submitError = null;
    });
    try {
      await widget.onCreate(label);
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _submitError = error.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Create shipping label'),
    content: SizedBox(
      width: 760,
      child: AbsorbPointer(
        absorbing: _submitting || _pickingCargoId != null,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: _loading
                ? const SizedBox(
                    height: 160,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : _optionsError != null
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Could not load companies and addresses.\n$_optionsError',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: _loadOptions,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Choose companies and addresses, then select the cargo for this shipment.',
                        style: TextStyle(
                          color: Color(0xFF60717F),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_companies.isEmpty)
                        const Text('No companies found for this tenant.'),
                      if (_addresses.length < 2)
                        const Text(
                          'At least two addresses are needed for a route.',
                        ),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _CompanyDropdown(
                            width: 330,
                            label: 'Company',
                            value: _companyId,
                            companies: _companies,
                            onChanged: (value) =>
                                setState(() => _companyId = value),
                          ),
                          _CompanyDropdown(
                            width: 330,
                            label: 'Shipping company',
                            value: _shippingCompanyId,
                            companies: _companies,
                            onChanged: (value) =>
                                setState(() => _shippingCompanyId = value),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const _DialogSectionTitle('Ordered shipping route'),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _AddressDropdown(
                            width: 330,
                            label: '1. Origin address',
                            value: _originAddressId,
                            addresses: _addresses,
                            onChanged: (value) =>
                                setState(() => _originAddressId = value),
                          ),
                          _AddressDropdown(
                            width: 330,
                            label: '2. Destination address',
                            value: _destinationAddressId,
                            addresses: _addresses,
                            onChanged: (value) =>
                                setState(() => _destinationAddressId = value),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const _DialogSectionTitle('Cargo list items'),
                      const Text(
                        'Select cargo, then optionally add photos for each item.',
                        style: TextStyle(
                          color: Color(0xFF60717F),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.cargos
                            .map(
                              (cargo) => FilterChip(
                                label: Text('CGO-${cargo.id} · ${cargo.name}'),
                                selected: _cargoIds.contains(cargo.id),
                                onSelected: (selected) => setState(() {
                                  if (selected) {
                                    _cargoIds.add(cargo.id);
                                  } else {
                                    _cargoIds.remove(cargo.id);
                                  }
                                  _selectionError = null;
                                }),
                              ),
                            )
                            .toList(),
                      ),
                      if (_selectionError != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _selectionError!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      for (final cargo in widget.cargos.where(
                        (cargo) => _cargoIds.contains(cargo.id),
                      ))
                        Card(
                          key: ValueKey('shipping-item-${cargo.id}'),
                          margin: const EdgeInsets.only(top: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: AbsorbPointer(
                              absorbing: _submitting || _pickingCargoId != null,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CGO-${cargo.id} · ${cargo.name}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ShippingPhotoEditor(
                                    images: _photos[cargo.id] ?? const [],
                                    loading: _pickingCargoId == cargo.id,
                                    onAdd: () => _addPhotos(cargo.id),
                                    onRemove: (index) => setState(
                                      () => _photos[cargo.id]!.removeAt(index),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (_submitError != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _submitError!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      if (_submitting) ...[
                        const SizedBox(height: 12),
                        const LinearProgressIndicator(),
                        const Text(
                          'Uploading photos and creating shipping label...',
                        ),
                      ],
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _remarksController,
                        minLines: 2,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Shipping label remarks (optional)',
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: _submitting || _pickingCargoId != null
            ? null
            : () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed:
            _loading ||
                _submitting ||
                _pickingCargoId != null ||
                _optionsError != null ||
                _companies.isEmpty ||
                _addresses.length < 2
            ? null
            : _submit,
        child: const Text('Create label'),
      ),
    ],
  );
}

class _CompanyDropdown extends StatelessWidget {
  const _CompanyDropdown({
    required this.width,
    required this.label,
    required this.value,
    required this.companies,
    required this.onChanged,
  });

  final double width;
  final String label;
  final int? value;
  final Map<int, String> companies;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: DropdownButtonFormField<int>(
      isExpanded: true,
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: companies.entries
          .map(
            (entry) => DropdownMenuItem(
              value: entry.key,
              child: Text(
                '${entry.value} (CMP-${entry.key})',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(),
      onChanged: companies.isEmpty ? null : onChanged,
      validator: (value) => value == null ? 'Select a company' : null,
    ),
  );
}

class _AddressDropdown extends StatelessWidget {
  const _AddressDropdown({
    required this.width,
    required this.label,
    required this.value,
    required this.addresses,
    required this.onChanged,
  });

  final double width;
  final String label;
  final int? value;
  final List<_AddressOption> addresses;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: DropdownButtonFormField<int>(
      isExpanded: true,
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: addresses
          .map(
            (address) => DropdownMenuItem(
              value: address.id,
              child: Tooltip(
                message: address.label,
                child: Text(
                  address.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          )
          .toList(),
      onChanged: addresses.isEmpty ? null : onChanged,
      validator: (value) => value == null ? 'Select an address' : null,
    ),
  );
}

class _AddressOption {
  const _AddressOption({
    required this.id,
    required this.label,
    required this.callsign,
  });

  final int id;
  final String label;
  final String? callsign;
}

class _DialogSectionTitle extends StatelessWidget {
  const _DialogSectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
  );
}

class _DetailLine extends StatelessWidget {
  const _DetailLine(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 145,
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF60717F),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(child: SelectableText(value)),
      ],
    ),
  );
}

class _EmptyDialogMessage extends StatelessWidget {
  const _EmptyDialogMessage({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFFF3F6F8),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Icon(icon, color: const Color(0xFF60717F)),
        const SizedBox(width: 10),
        Expanded(child: Text(message)),
      ],
    ),
  );
}

String? _requiredText(String? value) =>
    value == null || value.trim().isEmpty ? 'This field is required' : null;

String? _positiveNumber(String? value) {
  final number = double.tryParse(value?.trim() ?? '');
  if (number == null || number <= 0) return 'Enter a number greater than 0';
  return null;
}
