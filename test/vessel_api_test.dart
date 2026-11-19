import 'package:connectrpc/connect.dart' as connect;
import 'package:crane/api/harbour_api.dart';
import 'package:crane/control/control_models.dart';
import 'package:crane/gen/harbour/vessel/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/vessel/v1/service.pb.dart' as vessel;
import 'package:crane/gen/harbour/types/v1/vessel.pb.dart' as types;
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('optional coordinate retains presence and uses the new JSON name', () {
    final navigation = types.VesselNavigation();
    expect(navigation.hasCoordinate(), false);
    expect(navigation.toProto3Json(), isNot(contains('coordinate')));
    navigation.coordinate = [1, 2];
    expect(navigation.toProto3Json(), contains('coordinate'));
    expect(
      types.VesselNavigation.fromBuffer(navigation.writeToBuffer()).coordinate,
      [1, 2],
    );
  });
  test(
    'vessel forms omit coordinate and do not overwrite existing coordinates',
    () async {
      final transport = _Transport();
      final api = ConnectVesselGateway(VesselServiceClient(transport));
      final record = VesselRecord(
        id: 4,
        name: 'Demo',
        type: 'Container',
        imo: '',
        mmsi: '',
        callsign: 'DEMO',
        dwt: 100,
        ownerCompany: '',
        status: VesselNavigationStatus.underway,
        locationLabel: '',
        updatedAt: DateTime(2026),
      );
      await api.createVessel(record);
      expect(transport.created!.info.hasNavigation(), true);
      expect(transport.created!.info.navigation.hasCoordinate(), false);
      await api.updateVessel(record);
      expect(transport.updated!.info.navigation.hasCoordinate(), false);
      expect(
        transport.updated!.updateMask.paths,
        isNot(contains('navigation.coordinate')),
      );
      expect(
        transport.updated!.updateMask.paths,
        isNot(contains('navigation.geometry')),
      );
    },
  );
}

class _Transport implements connect.Transport {
  vessel.CreateVesselRequest? created;
  vessel.UpdateVesselRequest? updated;
  @override
  Future<connect.UnaryResponse<I, O>> unary<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    I input, [
    connect.CallOptions? options,
  ]) async {
    final Object response;
    if (input is vessel.CreateVesselRequest) {
      created = input;
      response = vessel.CreateVesselResponse(createdId: Int64(4));
    } else if (input is vessel.UpdateVesselRequest) {
      updated = input;
      response = vessel.UpdateVesselResponse();
    } else {
      throw StateError('Unexpected request');
    }
    return connect.UnaryResponse(
      spec,
      connect.Headers(),
      response as O,
      connect.Headers(),
    );
  }

  @override
  Future<connect.StreamResponse<I, O>>
  stream<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    Stream<I> input, [
    connect.CallOptions? options,
  ]) => throw UnimplementedError();
}
