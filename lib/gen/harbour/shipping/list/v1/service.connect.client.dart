//
//  Generated code. Do not modify.
//  source: harbour/shipping/list/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourshippinglistv1service;
import "service.connect.spec.dart" as specs;

extension type ShippingListServiceClient (connect.Transport _transport) {
  Future<harbourshippinglistv1service.ListShippingListsResponse> listShippingLists(
    harbourshippinglistv1service.ListShippingListsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.listShippingLists,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippinglistv1service.GetShippingListResponse> getShippingList(
    harbourshippinglistv1service.GetShippingListRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.getShippingList,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippinglistv1service.CreateShippingListResponse> createShippingList(
    harbourshippinglistv1service.CreateShippingListRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.createShippingList,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippinglistv1service.UpdateShippingListInfoResponse> updateShippingListInfo(
    harbourshippinglistv1service.UpdateShippingListInfoRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.updateShippingListInfo,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippinglistv1service.DeleteShippingListResponse> deleteShippingList(
    harbourshippinglistv1service.DeleteShippingListRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.deleteShippingList,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippinglistv1service.UpdateShippingListItemResponse> updateShippingListItem(
    harbourshippinglistv1service.UpdateShippingListItemRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.updateShippingListItem,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippinglistv1service.RemoveShippingListItemResponse> removeShippingListItem(
    harbourshippinglistv1service.RemoveShippingListItemRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.removeShippingListItem,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourshippinglistv1service.RemoveShippingListItemImageResponse> removeShippingListItemImage(
    harbourshippinglistv1service.RemoveShippingListItemImageRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.ShippingListService.removeShippingListItemImage,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
