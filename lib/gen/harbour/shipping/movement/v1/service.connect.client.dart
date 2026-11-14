//
//  Generated code. Do not modify.
//  source: harbour/shipping/movement/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourshippingmovementv1service;
import "service.connect.spec.dart" as specs;

extension type ShippingMovementServiceClient (connect.Transport _transport) {
  Future<harbourshippingmovementv1service.ListShippingMovementsResponse> listShippingMovements(
    harbourshippingmovementv1service.ListShippingMovementsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingMovementService.listShippingMovements,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippingmovementv1service.ProgressShippingMovementResponse> progressShippingMovement(
    harbourshippingmovementv1service.ProgressShippingMovementRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingMovementService.progressShippingMovement,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippingmovementv1service.UpdateShippingMovementInfoResponse> updateShippingMovementInfo(
    harbourshippingmovementv1service.UpdateShippingMovementInfoRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingMovementService.updateShippingMovementInfo,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippingmovementv1service.RemoveShippingMovementResponse> removeShippingMovement(
    harbourshippingmovementv1service.RemoveShippingMovementRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingMovementService.removeShippingMovement,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippingmovementv1service.UpdateShippingMovementItemResponse> updateShippingMovementItem(
    harbourshippingmovementv1service.UpdateShippingMovementItemRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingMovementService.updateShippingMovementItem,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippingmovementv1service.RemoveShippingMovementItemResponse> removeShippingMovementItem(
    harbourshippingmovementv1service.RemoveShippingMovementItemRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingMovementService.removeShippingMovementItem,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippingmovementv1service.RemoveShippingMovementItemImageResponse> removeShippingMovementItemImage(
    harbourshippingmovementv1service.RemoveShippingMovementItemImageRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingMovementService.removeShippingMovementItemImage,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
