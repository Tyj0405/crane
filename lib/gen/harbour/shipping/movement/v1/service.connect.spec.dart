//
//  Generated code. Do not modify.
//  source: harbour/shipping/movement/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourshippingmovementv1service;

abstract final class ShippingMovementService {
  /// Fully-qualified name of the ShippingMovementService service.
  static const name = 'harbour.shipping.movement.v1.ShippingMovementService';

  static const listShippingMovements = connect.Spec(
    '/$name/ListShippingMovements',
    connect.StreamType.unary,
    harbourshippingmovementv1service.ListShippingMovementsRequest.new,
    harbourshippingmovementv1service.ListShippingMovementsResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  static const progressShippingMovement = connect.Spec(
    '/$name/ProgressShippingMovement',
    connect.StreamType.unary,
    harbourshippingmovementv1service.ProgressShippingMovementRequest.new,
    harbourshippingmovementv1service.ProgressShippingMovementResponse.new,
  );

  static const updateShippingMovementInfo = connect.Spec(
    '/$name/UpdateShippingMovementInfo',
    connect.StreamType.unary,
    harbourshippingmovementv1service.UpdateShippingMovementInfoRequest.new,
    harbourshippingmovementv1service.UpdateShippingMovementInfoResponse.new,
  );

  static const removeShippingMovement = connect.Spec(
    '/$name/RemoveShippingMovement',
    connect.StreamType.unary,
    harbourshippingmovementv1service.RemoveShippingMovementRequest.new,
    harbourshippingmovementv1service.RemoveShippingMovementResponse.new,
  );

  static const updateShippingMovementItem = connect.Spec(
    '/$name/UpdateShippingMovementItem',
    connect.StreamType.unary,
    harbourshippingmovementv1service.UpdateShippingMovementItemRequest.new,
    harbourshippingmovementv1service.UpdateShippingMovementItemResponse.new,
  );

  static const removeShippingMovementItem = connect.Spec(
    '/$name/RemoveShippingMovementItem',
    connect.StreamType.unary,
    harbourshippingmovementv1service.RemoveShippingMovementItemRequest.new,
    harbourshippingmovementv1service.RemoveShippingMovementItemResponse.new,
  );

  static const removeShippingMovementItemImage = connect.Spec(
    '/$name/RemoveShippingMovementItemImage',
    connect.StreamType.unary,
    harbourshippingmovementv1service.RemoveShippingMovementItemImageRequest.new,
    harbourshippingmovementv1service.RemoveShippingMovementItemImageResponse.new,
  );
}
