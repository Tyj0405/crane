// This is a generated file - do not edit.
//
// Generated from harbour/shipping/movement/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $10;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class ShippingMovementServiceBase extends $pb.GeneratedService {
  $async.Future<$10.ListShippingMovementsResponse> listShippingMovements(
      $pb.ServerContext ctx, $10.ListShippingMovementsRequest request);
  $async.Future<$10.ProgressShippingMovementResponse> progressShippingMovement(
      $pb.ServerContext ctx, $10.ProgressShippingMovementRequest request);
  $async.Future<$10.UpdateShippingMovementInfoResponse>
      updateShippingMovementInfo(
          $pb.ServerContext ctx, $10.UpdateShippingMovementInfoRequest request);
  $async.Future<$10.RemoveShippingMovementResponse> removeShippingMovement(
      $pb.ServerContext ctx, $10.RemoveShippingMovementRequest request);
  $async.Future<$10.UpdateShippingMovementItemResponse>
      updateShippingMovementItem(
          $pb.ServerContext ctx, $10.UpdateShippingMovementItemRequest request);
  $async.Future<$10.RemoveShippingMovementItemResponse>
      removeShippingMovementItem(
          $pb.ServerContext ctx, $10.RemoveShippingMovementItemRequest request);
  $async.Future<$10.RemoveShippingMovementItemImageResponse>
      removeShippingMovementItemImage($pb.ServerContext ctx,
          $10.RemoveShippingMovementItemImageRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListShippingMovements':
        return $10.ListShippingMovementsRequest();
      case 'ProgressShippingMovement':
        return $10.ProgressShippingMovementRequest();
      case 'UpdateShippingMovementInfo':
        return $10.UpdateShippingMovementInfoRequest();
      case 'RemoveShippingMovement':
        return $10.RemoveShippingMovementRequest();
      case 'UpdateShippingMovementItem':
        return $10.UpdateShippingMovementItemRequest();
      case 'RemoveShippingMovementItem':
        return $10.RemoveShippingMovementItemRequest();
      case 'RemoveShippingMovementItemImage':
        return $10.RemoveShippingMovementItemImageRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListShippingMovements':
        return listShippingMovements(
            ctx, request as $10.ListShippingMovementsRequest);
      case 'ProgressShippingMovement':
        return progressShippingMovement(
            ctx, request as $10.ProgressShippingMovementRequest);
      case 'UpdateShippingMovementInfo':
        return updateShippingMovementInfo(
            ctx, request as $10.UpdateShippingMovementInfoRequest);
      case 'RemoveShippingMovement':
        return removeShippingMovement(
            ctx, request as $10.RemoveShippingMovementRequest);
      case 'UpdateShippingMovementItem':
        return updateShippingMovementItem(
            ctx, request as $10.UpdateShippingMovementItemRequest);
      case 'RemoveShippingMovementItem':
        return removeShippingMovementItem(
            ctx, request as $10.RemoveShippingMovementItemRequest);
      case 'RemoveShippingMovementItemImage':
        return removeShippingMovementItemImage(
            ctx, request as $10.RemoveShippingMovementItemImageRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json =>
      ShippingMovementServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => ShippingMovementServiceBase$messageJson;
}
