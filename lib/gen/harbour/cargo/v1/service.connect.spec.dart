//
//  Generated code. Do not modify.
//  source: harbour/cargo/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourcargov1service;

abstract final class CargoService {
  /// Fully-qualified name of the CargoService service.
  static const name = 'harbour.cargo.v1.CargoService';

  static const listCargos = connect.Spec(
    '/$name/ListCargos',
    connect.StreamType.unary,
    harbourcargov1service.ListCargosRequest.new,
    harbourcargov1service.ListCargosResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  static const getCargo = connect.Spec(
    '/$name/GetCargo',
    connect.StreamType.unary,
    harbourcargov1service.GetCargoRequest.new,
    harbourcargov1service.GetCargoResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  static const createCargo = connect.Spec(
    '/$name/CreateCargo',
    connect.StreamType.unary,
    harbourcargov1service.CreateCargoRequest.new,
    harbourcargov1service.CreateCargoResponse.new,
  );

  static const updateCargo = connect.Spec(
    '/$name/UpdateCargo',
    connect.StreamType.unary,
    harbourcargov1service.UpdateCargoRequest.new,
    harbourcargov1service.UpdateCargoResponse.new,
  );

  static const listUnitOfMeasures = connect.Spec(
    '/$name/ListUnitOfMeasures',
    connect.StreamType.unary,
    harbourcargov1service.ListUnitOfMeasuresRequest.new,
    harbourcargov1service.ListUnitOfMeasuresResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );
}
