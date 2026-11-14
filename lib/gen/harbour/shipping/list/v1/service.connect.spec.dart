//
//  Generated code. Do not modify.
//  source: harbour/shipping/list/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourshippinglistv1service;

abstract final class ShippingListService {
  /// Fully-qualified name of the ShippingListService service.
  static const name = 'harbour.shipping.list.v1.ShippingListService';

  static const listShippingLists = connect.Spec(
    '/$name/ListShippingLists',
    connect.StreamType.unary,
    harbourshippinglistv1service.ListShippingListsRequest.new,
    harbourshippinglistv1service.ListShippingListsResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  static const getShippingList = connect.Spec(
    '/$name/GetShippingList',
    connect.StreamType.unary,
    harbourshippinglistv1service.GetShippingListRequest.new,
    harbourshippinglistv1service.GetShippingListResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  static const createShippingList = connect.Spec(
    '/$name/CreateShippingList',
    connect.StreamType.unary,
    harbourshippinglistv1service.CreateShippingListRequest.new,
    harbourshippinglistv1service.CreateShippingListResponse.new,
  );

  static const updateShippingListInfo = connect.Spec(
    '/$name/UpdateShippingListInfo',
    connect.StreamType.unary,
    harbourshippinglistv1service.UpdateShippingListInfoRequest.new,
    harbourshippinglistv1service.UpdateShippingListInfoResponse.new,
  );

  static const deleteShippingList = connect.Spec(
    '/$name/DeleteShippingList',
    connect.StreamType.unary,
    harbourshippinglistv1service.DeleteShippingListRequest.new,
    harbourshippinglistv1service.DeleteShippingListResponse.new,
  );

  static const updateShippingListItem = connect.Spec(
    '/$name/UpdateShippingListItem',
    connect.StreamType.unary,
    harbourshippinglistv1service.UpdateShippingListItemRequest.new,
    harbourshippinglistv1service.UpdateShippingListItemResponse.new,
  );

  static const removeShippingListItem = connect.Spec(
    '/$name/RemoveShippingListItem',
    connect.StreamType.unary,
    harbourshippinglistv1service.RemoveShippingListItemRequest.new,
    harbourshippinglistv1service.RemoveShippingListItemResponse.new,
  );

  static const removeShippingListItemImage = connect.Spec(
    '/$name/RemoveShippingListItemImage',
    connect.StreamType.unary,
    harbourshippinglistv1service.RemoveShippingListItemImageRequest.new,
    harbourshippinglistv1service.RemoveShippingListItemImageResponse.new,
  );
}
