// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $14;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class ShippingListServiceBase extends $pb.GeneratedService {
  $async.Future<$14.ListShippingListsResponse> listShippingLists(
      $pb.ServerContext ctx, $14.ListShippingListsRequest request);
  $async.Future<$14.GetShippingListResponse> getShippingList(
      $pb.ServerContext ctx, $14.GetShippingListRequest request);
  $async.Future<$14.CreateShippingListResponse> createShippingList(
      $pb.ServerContext ctx, $14.CreateShippingListRequest request);
  $async.Future<$14.UpdateShippingListInfoResponse> updateShippingListInfo(
      $pb.ServerContext ctx, $14.UpdateShippingListInfoRequest request);
  $async.Future<$14.DeleteShippingListResponse> deleteShippingList(
      $pb.ServerContext ctx, $14.DeleteShippingListRequest request);
  $async.Future<$14.UpdateShippingListItemResponse> updateShippingListItem(
      $pb.ServerContext ctx, $14.UpdateShippingListItemRequest request);
  $async.Future<$14.RemoveShippingListItemResponse> removeShippingListItem(
      $pb.ServerContext ctx, $14.RemoveShippingListItemRequest request);
  $async.Future<$14.RemoveShippingListItemImageResponse>
      removeShippingListItemImage($pb.ServerContext ctx,
          $14.RemoveShippingListItemImageRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListShippingLists':
        return $14.ListShippingListsRequest();
      case 'GetShippingList':
        return $14.GetShippingListRequest();
      case 'CreateShippingList':
        return $14.CreateShippingListRequest();
      case 'UpdateShippingListInfo':
        return $14.UpdateShippingListInfoRequest();
      case 'DeleteShippingList':
        return $14.DeleteShippingListRequest();
      case 'UpdateShippingListItem':
        return $14.UpdateShippingListItemRequest();
      case 'RemoveShippingListItem':
        return $14.RemoveShippingListItemRequest();
      case 'RemoveShippingListItemImage':
        return $14.RemoveShippingListItemImageRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListShippingLists':
        return listShippingLists(ctx, request as $14.ListShippingListsRequest);
      case 'GetShippingList':
        return getShippingList(ctx, request as $14.GetShippingListRequest);
      case 'CreateShippingList':
        return createShippingList(
            ctx, request as $14.CreateShippingListRequest);
      case 'UpdateShippingListInfo':
        return updateShippingListInfo(
            ctx, request as $14.UpdateShippingListInfoRequest);
      case 'DeleteShippingList':
        return deleteShippingList(
            ctx, request as $14.DeleteShippingListRequest);
      case 'UpdateShippingListItem':
        return updateShippingListItem(
            ctx, request as $14.UpdateShippingListItemRequest);
      case 'RemoveShippingListItem':
        return removeShippingListItem(
            ctx, request as $14.RemoveShippingListItemRequest);
      case 'RemoveShippingListItemImage':
        return removeShippingListItemImage(
            ctx, request as $14.RemoveShippingListItemImageRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json =>
      ShippingListServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => ShippingListServiceBase$messageJson;
}
