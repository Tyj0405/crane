import 'dart:convert';

import 'package:connectrpc/connect.dart' as connect;
import 'package:fixnum/fixnum.dart';
import 'package:protobuf/well_known_types/google/protobuf/field_mask.pb.dart';
import '../control/control_models.dart';
import 'harbour_api.dart'
    show CargoGateway, ContainerGateway, HarbourApiException;
import 'port_api.dart';
import '../gen/harbour/storage/v1/service.connect.client.dart';
import '../gen/harbour/storage/v1/service.pb.dart' as s;
import '../gen/harbour/warehouse/v1/service.connect.client.dart';
import '../gen/harbour/warehouse/v1/service.pb.dart' as w;
import '../gen/harbour/container_yard/v1/service.connect.client.dart';
import '../gen/harbour/container_yard/v1/service.pb.dart' as y;
import '../gen/harbour/liquid_tank/v1/service.connect.client.dart';
import '../gen/harbour/liquid_tank/v1/service.pb.dart' as l;
import '../gen/harbour/types/v1/pagination.pb.dart' as t;
import '../gen/harbour/types/v1/warehouse.pb.dart' as t;
import '../gen/harbour/types/v1/container_yard.pb.dart' as t;
import '../gen/harbour/types/v1/liquid_tank.pb.dart' as t;
import '../gen/harbour/types/v1/cargo.pb.dart' as t;
import '../gen/harbour/types/v1/container.pb.dart' as t;

abstract interface class StorageSource {
  StorageGateway get storage;
}

class StorageChoice {
  const StorageChoice(this.id, this.label);
  final int id;
  final String label;
}

class StorageDetails {
  const StorageDetails(this.record, {this.contents = const []});
  final InfrastructureRecord record;
  final List<StorageChoice> contents;
}

abstract interface class StorageGateway {
  Future<List<InfrastructureRecord>> listStorages();
  Future<List<StorageChoice>> listWharfs();
  Future<StorageDetails> getStorage(InfrastructureRecord record);
  Future<List<StorageChoice>> listContentsOptions(String type);
  Future<void> saveStorage(InfrastructureRecord record, {required bool create});
  Future<void> deleteStorage(InfrastructureRecord record);
  Future<void> updateContents(InfrastructureRecord record, Set<int> ids);
}

final class ConnectStorageGateway implements StorageGateway {
  ConnectStorageGateway(
    connect.Transport transport,
    this._ports,
    this._cargo,
    this._containers,
  ) : _storage = StorageServiceClient(transport),
      _warehouse = WarehouseServiceClient(transport),
      _yard = ContainerYardServiceClient(transport),
      _tank = LiquidTankServiceClient(transport);
  final StorageServiceClient _storage;
  final WarehouseServiceClient _warehouse;
  final ContainerYardServiceClient _yard;
  final LiquidTankServiceClient _tank;
  final PortGateway _ports;
  final CargoGateway _cargo;
  final ContainerGateway _containers;

  @override
  Future<List<InfrastructureRecord>> listStorages() async {
    try {
      final records = <InfrastructureRecord>[];
      for (var page = 1; ; page++) {
        final response = await _storage.listStorages(
          s.ListStoragesRequest(
            filter: s.ListStorageFilter(),
            pagination: t.PaginationRequest(page: page, pageSize: 100),
            readMask: FieldMask(paths: ['wharf']),
          ),
        );
        for (final item in response.results) {
          if (item.hasDeletedAt()) continue;
          final type = switch (item.type) {
            s.StorageType.STORAGE_TYPE_WAREHOUSE => 'Warehouse',
            s.StorageType.STORAGE_TYPE_CONTAINER_YARD => 'Container Yard',
            s.StorageType.STORAGE_TYPE_LIQUID_TANK => 'Liquid Tank',
            _ => throw const HarbourApiException(
              'Unknown storage type returned by the server.',
            ),
          };
          // The list API uses usage for tank capacity, not occupied volume.
          records.add(
            InfrastructureRecord(
              id: item.id.toInt(),
              type: type,
              name: item.name,
              identification: '',
              area: item.area.isNotEmpty
                  ? jsonDecode(utf8.decode(item.area))
                  : null,
              locationLabel: item.wharf.name.isEmpty
                  ? 'Unavailable'
                  : item.wharf.name,
              parentId: item.hasWharf() ? item.wharf.id.toInt() : null,
              parentType: 'Wharf',
              currentUsage: type == 'Liquid Tank' ? 0 : item.usage.toInt(),
              usageLimit: type == 'Liquid Tank' ? item.usage.toInt() : 0,
            ),
          );
        }
        if (page >= response.pagination.totalPage) break;
      }
      return records;
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<List<StorageChoice>> listWharfs() async {
    final records = await _ports.loadPorts();
    final byId = {for (final r in records) '${r.type}:${r.id}': r};
    return records.where((r) => r.type == 'Wharf').map((r) {
      final terminal = byId['Terminal:${r.parentId}'];
      final port = byId['Port:${terminal?.parentId}'];
      return StorageChoice(
        r.id,
        '${port?.name ?? 'Port'} / ${terminal?.name ?? 'Terminal'} / ${r.name} (#${r.id})',
      );
    }).toList();
  }

  InfrastructureRecord _detail(
    InfrastructureRecord source,
    String name,
    int wharfId, {
    List<int> area = const [],
    int count = 0,
    int capacity = 0,
  }) => InfrastructureRecord(
    id: source.id,
    type: source.type,
    name: name,
    identification: '',
    area: area.isEmpty
        ? null
        : Map<String, Object?>.from(jsonDecode(utf8.decode(area)) as Map),
    locationLabel: source.locationLabel,
    currentUsage: count,
    usageLimit: capacity,
    parentId: wharfId,
    parentType: 'Wharf',
  );

  @override
  Future<StorageDetails> getStorage(InfrastructureRecord record) async {
    try {
      final id = Int64(record.id);
      switch (record.type) {
        case 'Warehouse':
          final info = (await _warehouse.getWarehouse(
            w.GetWarehouseRequest(
              id: id,
              readMask: t.WarehouseReadMask(cargos: t.CargoReadMask()),
            ),
          )).info;
          return StorageDetails(
            _detail(
              record,
              info.name,
              info.wharfId.toInt(),
              area: info.area,
              count: info.cargos.length,
            ),
            contents: info.cargos
                .map(
                  (c) => StorageChoice(c.id.toInt(), '${c.name} (CGO-${c.id})'),
                )
                .toList(),
          );
        case 'Container Yard':
          final info = (await _yard.getContainerYard(
            y.GetContainerYardRequest(
              id: id,
              readMask: t.ContainerYardReadMask(
                containers: t.ContainerReadMask(),
              ),
            ),
          )).info;
          return StorageDetails(
            _detail(
              record,
              info.name,
              info.wharfId.toInt(),
              area: info.area,
              count: info.containers.length,
            ),
            contents: info.containers
                .map((c) => StorageChoice(c.id.toInt(), '${c.cin} (#${c.id})'))
                .toList(),
          );
        case 'Liquid Tank':
          final info = (await _tank.getLiquidTank(
            l.GetLiquidTankRequest(id: id),
          )).info;
          return StorageDetails(
            _detail(
              record,
              info.name,
              info.wharfId.toInt(),
              area: info.area,
              capacity: info.maximumVolumeL,
            ),
          );
        default:
          throw ArgumentError('Unsupported storage type: ${record.type}');
      }
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<List<StorageChoice>> listContentsOptions(String type) async {
    if (type == 'Warehouse') {
      return (await _cargo.listCargos()).cargos
          .map((c) => StorageChoice(c.id, '${c.name} (CGO-${c.id})'))
          .toList();
    }
    if (type == 'Container Yard') {
      return (await _containers.listContainers())
          .map((c) => StorageChoice(c.id, '${c.cin} (#${c.id})'))
          .toList();
    }
    throw ArgumentError('Storage does not have cargo or container links.');
  }

  @override
  Future<void> saveStorage(
    InfrastructureRecord record, {
    required bool create,
  }) async {
    try {
      final id = Int64(record.id), wharf = Int64(record.parentId ?? 0);
      switch (record.type) {
        case 'Warehouse':
          if (create) {
            await _warehouse.createWarehouse(
              w.CreateWarehouseRequest(
                info: t.WarehouseCreate(
                  name: record.name,
                  wharfId: wharf,
                  area: record.areaByteString,
                ),
              ),
            );
          } else {
            await _warehouse.updateWarehouse(
              w.UpdateWarehouseRequest(
                info: t.Warehouse(
                  id: id,
                  name: record.name,
                  wharfId: wharf,
                  area: record.areaByteString,
                ),
                updateMask: FieldMask(
                  paths: ['name', if (record.area != null) 'area'],
                ),
              ),
            );
          }
          break;
        case 'Container Yard':
          if (create) {
            await _yard.createContainerYard(
              y.CreateContainerYardRequest(
                info: t.ContainerYardCreate(
                  name: record.name,
                  wharfId: wharf,
                  area: record.areaByteString,
                ),
              ),
            );
          } else {
            await _yard.updateContainerYard(
              y.UpdateContainerYardRequest(
                info: t.ContainerYard(
                  id: id,
                  name: record.name,
                  wharfId: wharf,
                  area: record.areaByteString,
                ),
                updateMask: FieldMask(
                  paths: ['name', if (record.area != null) 'area'],
                ),
              ),
            );
          }
          break;
        case 'Liquid Tank':
          if (create) {
            await _tank.createLiquidTank(
              l.CreateLiquidTankRequest(
                info: t.LiquidTankCreate(
                  name: record.name,
                  wharfId: wharf,
                  area: record.areaByteString,
                  maximumVolumeL: record.usageLimit,
                ),
              ),
            );
          } else {
            await _tank.updateLiquidTank(
              l.UpdateLiquidTankRequest(
                info: t.LiquidTank(
                  id: id,
                  name: record.name,
                  wharfId: wharf,
                  area: record.areaByteString,
                  maximumVolumeL: record.usageLimit,
                ),
                updateMask: FieldMask(
                  paths: [
                    'name',
                    'maximum_volume_l',
                    if (record.area != null) 'area',
                  ],
                ),
              ),
            );
          }
          break;
        default:
          throw ArgumentError('Unsupported storage type: ${record.type}');
      }
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> deleteStorage(InfrastructureRecord record) async {
    try {
      final id = Int64(record.id);
      switch (record.type) {
        case 'Warehouse':
          await _warehouse.deleteWarehouse(w.DeleteWarehouseRequest(id: id));
          break;
        case 'Container Yard':
          await _yard.deleteContainerYard(y.DeleteContainerYardRequest(id: id));
          break;
        case 'Liquid Tank':
          await _tank.deleteLiquidTank(l.DeleteLiquidTankRequest(id: id));
          break;
        default:
          throw ArgumentError('Unsupported storage type: ${record.type}');
      }
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> updateContents(InfrastructureRecord record, Set<int> ids) async {
    try {
      if (record.type == 'Warehouse') {
        await _warehouse.updateWarehouseCargos(
          w.UpdateWarehouseCargosRequest(
            warehouseId: Int64(record.id),
            cargoIds: ids.map(Int64.new),
          ),
        );
      } else if (record.type == 'Container Yard') {
        await _yard.updateContainerYardContainers(
          y.UpdateContainerYardContainersRequest(
            containerYardId: Int64(record.id),
            containerIds: ids.map(Int64.new),
          ),
        );
      } else {
        throw ArgumentError('Storage does not have cargo or container links.');
      }
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }
}
