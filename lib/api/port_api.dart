import 'package:latlong2/latlong.dart';
import 'dart:convert';

import 'package:connectrpc/connect.dart' as connect;
import 'package:fixnum/fixnum.dart';
import 'package:protobuf/well_known_types/google/protobuf/field_mask.pb.dart';
import '../control/control_models.dart';
import 'harbour_api.dart' show HarbourApiException;
import '../gen/harbour/types/v1/pagination.pb.dart' as t;
import '../gen/harbour/port/v1/service.connect.client.dart';
import '../gen/harbour/port/v1/service.pb.dart' as port;
import '../gen/harbour/types/v1/port.pb.dart' as t;
import '../gen/harbour/terminal/v1/service.connect.client.dart';
import '../gen/harbour/terminal/v1/service.pb.dart' as terminal;
import '../gen/harbour/types/v1/terminal.pb.dart' as t;
import '../gen/harbour/wharf/v1/service.connect.client.dart';
import '../gen/harbour/wharf/v1/service.pb.dart' as wharf;
import '../gen/harbour/types/v1/wharf.pb.dart' as t;
import '../gen/harbour/berth/v1/service.connect.client.dart';
import '../gen/harbour/berth/v1/service.pb.dart' as berth;
import '../gen/harbour/types/v1/berth.pb.dart' as t;
import '../gen/harbour/anchorage/v1/service.connect.client.dart';
import '../gen/harbour/anchorage/v1/service.pb.dart' as anchorage;
import '../gen/harbour/types/v1/anchorage.pb.dart' as t;
import '../gen/harbour/channel/v1/service.connect.client.dart';
import '../gen/harbour/channel/v1/service.pb.dart' as channel;
import '../gen/harbour/types/v1/channel.pb.dart' as t;
import '../gen/harbour/types/v1/warehouse.pb.dart' as t;
import '../gen/harbour/types/v1/container_yard.pb.dart' as t;
import '../gen/harbour/types/v1/liquid_tank.pb.dart' as t;

abstract interface class PortSource {
  PortGateway get ports;
}

abstract interface class PortGateway {
  Future<List<InfrastructureRecord>> loadPorts();
  Future<void> saveFacility(
    InfrastructureRecord record, {
    required bool create,
  });
  Future<void> deleteFacility(InfrastructureRecord record);
}

abstract interface class PortBoundsSource {
  Future<List<LatLng>> getBounds({List<int> portIds = const []});
}

final class ConnectPortGateway implements PortGateway, PortBoundsSource {
  ConnectPortGateway(connect.Transport transport)
    : _port = PortServiceClient(transport),
      _terminal = TerminalServiceClient(transport),
      _wharf = WharfServiceClient(transport),
      _berth = BerthServiceClient(transport),
      _anchorage = AnchorageServiceClient(transport),
      _channel = ChannelServiceClient(transport);
  final PortServiceClient _port;
  final TerminalServiceClient _terminal;
  final WharfServiceClient _wharf;
  final BerthServiceClient _berth;
  final AnchorageServiceClient _anchorage;
  final ChannelServiceClient _channel;

  @override
  Future<List<LatLng>> getBounds({List<int> portIds = const []}) async {
    try {
      final result = await _port.getPortsBoundingBox(
        port.GetPortsBoundingBoxRequest(
          portIds: portIds.toSet().map(Int64.new),
        ),
      );
      if (!result.hasPolygon() || result.polygon.isEmpty) return [];
      final decoded = jsonDecode(utf8.decode(result.polygon));
      if (decoded == null) return [];
      final rings = decoded['coordinates'] as List;
      if (rings.isEmpty) return [];
      return (rings.first as List)
          .map(
            (point) => LatLng(
              (point[1] as num).toDouble(),
              (point[0] as num).toDouble(),
            ),
          )
          .toList();
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<List<InfrastructureRecord>> loadPorts() async {
    try {
      final records = <InfrastructureRecord>[];
      // Request the hierarchy in each page, rather than querying each facility.
      for (var page = 1; ; page++) {
        final response = await _port.listPorts(
          port.ListPortsRequest(
            filter: port.ListPortFilter(),
            pagination: t.PaginationRequest(page: page, pageSize: 100),
            readMask: t.PortReadMask(
              anchorages: t.AnchorageReadMask(),
              channels: t.ChannelReadMask(),
              terminals: t.TerminalReadMask(
                wharf: t.WharfReadMask(
                  berths: t.BerthReadMask(),
                  warehouses: t.WarehouseReadMask(),
                  containerYards: t.ContainerYardReadMask(),
                  liquidTanks: t.LiquidTankReadMask(),
                ),
              ),
            ),
          ),
        );
        for (final p in response.results) {
          if (p.hasDeletedAt()) continue;
          records.add(
            _record(
              p.id,
              'Port',
              p.name,
              p.callsign,
              p.area.isNotEmpty ? jsonDecode(utf8.decode(p.area)) : null,
            ),
          );
          for (final a in p.anchorages) {
            if (a.hasDeleted()) continue;
            records.add(
              _record(
                a.id,
                'Anchorage',
                a.name,
                a.identification,
                a.area.isNotEmpty ? jsonDecode(utf8.decode(a.area)) : null,
                parentId: p.id,
                parentType: 'Port',
                parentName: p.name,
                maximumLength: a.hasMaximumLengthM() ? a.maximumLengthM : null,
                maximumDraft: a.hasMaximumDraftDepthM()
                    ? a.maximumDraftDepthM
                    : null,
              ),
            );
          }
          for (final c in p.channels) {
            if (c.hasDeletedAt()) continue;
            records.add(
              _record(
                c.id,
                'Channel',
                c.name,
                c.identification,
                c.area.isNotEmpty ? jsonDecode(utf8.decode(c.area)) : null,
                parentId: p.id,
                parentType: 'Port',
                parentName: p.name,
                maximumLength: c.hasMaximumLengthM() ? c.maximumLengthM : null,
                maximumDraft: c.hasMaximumDraftDepthM()
                    ? c.maximumDraftDepthM
                    : null,
              ),
            );
          }
          for (final terminal in p.terminals) {
            if (terminal.hasDeletedAt()) continue;
            final kind = terminal.type == t.TerminalType.TERMINAL_TYPE_PASSENGER
                ? 'Passenger'
                : 'Cargo';
            records.add(
              _record(
                terminal.id,
                'Terminal',
                terminal.name,
                kind,
                terminal.area.isNotEmpty
                    ? jsonDecode(utf8.decode(terminal.area))
                    : null,
                parentId: p.id,
                parentType: 'Port',
                parentName: p.name,
                terminalType: kind,
              ),
            );
            for (final w in terminal.wharfs) {
              if (w.hasDeletedAt()) continue;
              records.add(
                _record(
                  w.id,
                  'Wharf',
                  w.name,
                  w.identification,
                  w.area.isNotEmpty ? jsonDecode(utf8.decode(w.area)) : null,
                  parentId: terminal.id,
                  parentType: 'Terminal',
                  parentName: terminal.name,
                ),
              );
              for (final b in w.berths) {
                if (b.hasDeletedAt()) continue;
                records.add(
                  _record(
                    b.id,
                    'Berth',
                    b.name,
                    b.identification,
                    b.area.isNotEmpty ? jsonDecode(utf8.decode(b.area)) : null,
                    parentId: w.id,
                    parentType: 'Wharf',
                    parentName: w.name,
                    maximumDwt: b.maximumDwt,
                  ),
                );
              }
              // Include linked storage for the child-removal guard. Storage editing stays on its own page.
              for (final s in w.warehouses) {
                if (!s.hasDeletedAt()) {
                  records.add(
                    _record(
                      s.id,
                      'Warehouse',
                      s.name,
                      '',
                      s.area.isNotEmpty
                          ? jsonDecode(utf8.decode(s.area))
                          : null,
                      parentId: w.id,
                      parentType: 'Wharf',
                      parentName: w.name,
                    ),
                  );
                }
              }
              for (final s in w.containerYards) {
                if (!s.hasDeletedAt()) {
                  records.add(
                    _record(
                      s.id,
                      'Container Yard',
                      s.name,
                      '',
                      s.area.isNotEmpty
                          ? jsonDecode(utf8.decode(s.area))
                          : null,
                      parentId: w.id,
                      parentType: 'Wharf',
                      parentName: w.name,
                    ),
                  );
                }
              }
              for (final s in w.liquidTanks) {
                if (!s.hasDeletedAt()) {
                  records.add(
                    _record(
                      s.id,
                      'Liquid Tank',
                      s.name,
                      '',
                      s.area.isNotEmpty
                          ? jsonDecode(utf8.decode(s.area))
                          : null,
                      parentId: w.id,
                      parentType: 'Wharf',
                      parentName: w.name,
                    ),
                  );
                }
              }
            }
          }
        }
        if (page >= response.pagination.totalPage) break;
      }
      records.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
      return records;
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  InfrastructureRecord _record(
    Int64 id,
    String type,
    String name,
    String identification,
    Map<String, Object?>? area, {
    Int64? parentId,
    String? parentType,
    String parentName = '—',
    String? terminalType,
    int? maximumDwt,
    int? maximumLength,
    int? maximumDraft,
  }) => InfrastructureRecord(
    id: id.toInt(),
    type: type,
    name: name,
    identification: identification,
    locationLabel: parentName,
    currentUsage: 0,
    usageLimit: 0,
    area: area,
    parentId: parentId?.toInt(),
    parentType: parentType,
    terminalType: terminalType,
    maximumDwt: maximumDwt,
    maximumLength: maximumLength,
    maximumDraft: maximumDraft,
  );

  @override
  Future<void> saveFacility(
    InfrastructureRecord record, {
    required bool create,
  }) async {
    try {
      final id = Int64(record.id);
      final parent = Int64(record.parentId ?? 0);
      switch (record.type) {
        case 'Port':
          if (create) {
            await _port.createPort(
              port.CreatePortRequest(
                info: t.PortCreate(
                  name: record.name,
                  callsign: record.identification,
                  area: record.areaByteString,
                ),
              ),
            );
          } else {
            await _port.updatePort(
              port.UpdatePortRequest(
                info: t.Port(
                  id: id,
                  name: record.name,
                  callsign: record.identification,
                  area: record.areaByteString,
                ),
                updateMask: FieldMask(
                  paths: ['name', 'callsign', if (record.area != null) 'area'],
                ),
              ),
            );
          }
          break;
        case 'Terminal':
          if (create) {
            await _terminal.createTerminal(
              terminal.CreateTerminalRequest(
                info: t.TerminalCreate(
                  name: record.name,
                  type: record.terminalType == 'Passenger'
                      ? t.TerminalType.TERMINAL_TYPE_PASSENGER
                      : t.TerminalType.TERMINAL_TYPE_CARGO,
                  area: record.areaByteString,
                  portId: parent,
                ),
              ),
            );
          } else {
            await _terminal.updateTerminal(
              terminal.UpdateTerminalRequest(
                info: t.Terminal(
                  id: id,
                  name: record.name,
                  type: record.terminalType == 'Passenger'
                      ? t.TerminalType.TERMINAL_TYPE_PASSENGER
                      : t.TerminalType.TERMINAL_TYPE_CARGO,
                  area: record.areaByteString,
                  portId: parent,
                ),
                updateMask: FieldMask(
                  paths: ['name', 'type', if (record.area != null) 'area'],
                ),
              ),
            );
          }
          break;
        case 'Wharf':
          if (create) {
            await _wharf.createWharf(
              wharf.CreateWharfRequest(
                info: t.WharfCreate(
                  name: record.name,
                  identification: record.identification,
                  area: record.areaByteString,
                  terminalId: parent,
                ),
              ),
            );
          } else {
            await _wharf.updateWharf(
              wharf.UpdateWharfRequest(
                info: t.Wharf(
                  id: id,
                  name: record.name,
                  identification: record.identification,
                  area: record.areaByteString,
                  terminalId: parent,
                ),
                updateMask: FieldMask(
                  paths: [
                    'name',
                    'identification',
                    if (record.area != null) 'area',
                  ],
                ),
              ),
            );
          }
          break;
        case 'Berth':
          if (create) {
            await _berth.createBerth(
              berth.CreateBerthRequest(
                info: t.BerthCreate(
                  name: record.name,
                  identification: record.identification,
                  maximumDwt: record.maximumDwt,
                  area: record.areaByteString,
                  wharfId: parent,
                ),
              ),
            );
          } else {
            await _berth.updateBerth(
              berth.UpdateBerthRequest(
                info: t.Berth(
                  id: id,
                  name: record.name,
                  identification: record.identification,
                  maximumDwt: record.maximumDwt,
                  area: record.areaByteString,
                  wharfId: parent,
                ),
                updateMask: FieldMask(
                  paths: [
                    'name',
                    'identification',
                    'maximum_dwt',
                    if (record.area != null) 'area',
                  ],
                ),
              ),
            );
          }
          break;
        case 'Anchorage':
          if (create) {
            await _anchorage.createAnchorage(
              anchorage.CreateAnchorageRequest(
                info: t.AnchorageCreate(
                  name: record.name,
                  identification: record.identification,
                  maximumLengthM: record.maximumLength,
                  maximumDraftDepthM: record.maximumDraft,
                  area: record.areaByteString,
                  portId: parent,
                ),
              ),
            );
          } else {
            await _anchorage.updateAnchorage(
              anchorage.UpdateAnchorageRequest(
                info: t.Anchorage(
                  id: id,
                  name: record.name,
                  identification: record.identification,
                  maximumLengthM: record.maximumLength,
                  maximumDraftDepthM: record.maximumDraft,
                  area: record.areaByteString,
                  portId: parent,
                ),
                updateMask: FieldMask(
                  paths: [
                    'name',
                    'identification',
                    'maximum_length_m',
                    'maximum_draft_depth_m',
                    if (record.area != null) 'area',
                  ],
                ),
              ),
            );
          }
          break;
        case 'Channel':
          if (create) {
            await _channel.createChannel(
              channel.CreateChannelRequest(
                info: t.ChannelCreate(
                  name: record.name,
                  identification: record.identification,
                  maximumLengthM: record.maximumLength,
                  maximumDraftDepthM: record.maximumDraft,
                  area: record.areaByteString,
                  portId: parent,
                ),
              ),
            );
          } else {
            await _channel.updateChannel(
              channel.UpdateChannelRequest(
                info: t.Channel(
                  id: id,
                  name: record.name,
                  identification: record.identification,
                  maximumLengthM: record.maximumLength,
                  maximumDraftDepthM: record.maximumDraft,
                  area: record.areaByteString,
                  portId: parent,
                ),
                updateMask: FieldMask(
                  paths: [
                    'name',
                    'identification',
                    'maximum_length_m',
                    'maximum_draft_depth_m',
                    if (record.area != null) 'area',
                  ],
                ),
              ),
            );
          }
          break;
        default:
          throw ArgumentError('Unsupported facility type: ${record.type}');
      }
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> deleteFacility(InfrastructureRecord record) async {
    try {
      final id = Int64(record.id);
      switch (record.type) {
        case 'Port':
          await _port.deletePort(port.DeletePortRequest(id: id));
          break;
        case 'Terminal':
          await _terminal.deleteTerminal(
            terminal.DeleteTerminalRequest(id: id),
          );
          break;
        case 'Wharf':
          await _wharf.deleteWharf(wharf.DeleteWharfRequest(id: id));
          break;
        case 'Berth':
          await _berth.deleteBerth(berth.DeleteBerthRequest(id: id));
          break;
        case 'Anchorage':
          await _anchorage.deleteAnchorage(
            anchorage.DeleteAnchorageRequest(id: id),
          );
          break;
        case 'Channel':
          await _channel.deleteChannel(channel.DeleteChannelRequest(id: id));
          break;
        default:
          throw ArgumentError('Unsupported facility type: ${record.type}');
      }
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }
}
