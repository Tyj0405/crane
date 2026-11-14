// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import 'package:protobuf/well_known_types/google/protobuf/timestamp.pbjson.dart'
    as $8;

import '../../../types/v1/address.pbjson.dart' as $9;
import '../../../types/v1/cargo.pbjson.dart' as $10;
import '../../../types/v1/company.pbjson.dart' as $7;
import '../../../types/v1/file.pbjson.dart' as $11;
import '../../../types/v1/location.pbjson.dart' as $6;
import '../../../types/v1/pagination.pbjson.dart' as $0;
import '../../../types/v1/shipping.pbjson.dart' as $5;
import '../../../types/v1/vessel.pbjson.dart' as $13;
import '../../common/v1/update_shipping_item.pbjson.dart' as $4;
import '../../movement/v1/get_shipping_movement.pbjson.dart' as $12;
import 'create_shipping_list.pbjson.dart' as $2;
import 'get_shipping_list.pbjson.dart' as $1;
import 'update_shipping_list_info.pbjson.dart' as $3;

@$core.Deprecated('Use listShippingListsRequestDescriptor instead')
const ListShippingListsRequest$json = {
  '1': 'ListShippingListsRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 3, '5': 3, '10': 'id'},
    {'1': 'port_id', '3': 2, '4': 3, '5': 3, '10': 'portId'},
    {'1': 'company_id', '3': 3, '4': 3, '5': 3, '10': 'companyId'},
    {
      '1': 'shipping_company_id',
      '3': 4,
      '4': 3,
      '5': 3,
      '10': 'shippingCompanyId'
    },
    {'1': 'cargo_id', '3': 5, '4': 3, '5': 3, '10': 'cargoId'},
    {
      '1': 'pagination',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationRequest',
      '10': 'pagination'
    },
  ],
};

/// Descriptor for `ListShippingListsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listShippingListsRequestDescriptor = $convert.base64Decode(
    'ChhMaXN0U2hpcHBpbmdMaXN0c1JlcXVlc3QSDgoCaWQYASADKANSAmlkEhcKB3BvcnRfaWQYAi'
    'ADKANSBnBvcnRJZBIdCgpjb21wYW55X2lkGAMgAygDUgljb21wYW55SWQSLgoTc2hpcHBpbmdf'
    'Y29tcGFueV9pZBgEIAMoA1IRc2hpcHBpbmdDb21wYW55SWQSGQoIY2FyZ29faWQYBSADKANSB2'
    'NhcmdvSWQSQwoKcGFnaW5hdGlvbhgHIAEoCzIjLmhhcmJvdXIudHlwZXMudjEuUGFnaW5hdGlv'
    'blJlcXVlc3RSCnBhZ2luYXRpb24=');

@$core.Deprecated('Use listShippingListsResponseDescriptor instead')
const ListShippingListsResponse$json = {
  '1': 'ListShippingListsResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.list.v1.ShippingListSummary',
      '10': 'results'
    },
    {
      '1': 'pagination',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationResponse',
      '10': 'pagination'
    },
  ],
};

/// Descriptor for `ListShippingListsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listShippingListsResponseDescriptor = $convert.base64Decode(
    'ChlMaXN0U2hpcHBpbmdMaXN0c1Jlc3BvbnNlEkcKB3Jlc3VsdHMYASADKAsyLS5oYXJib3VyLn'
    'NoaXBwaW5nLmxpc3QudjEuU2hpcHBpbmdMaXN0U3VtbWFyeVIHcmVzdWx0cxJECgpwYWdpbmF0'
    'aW9uGAIgASgLMiQuaGFyYm91ci50eXBlcy52MS5QYWdpbmF0aW9uUmVzcG9uc2VSCnBhZ2luYX'
    'Rpb24=');

@$core.Deprecated('Use getShippingListRequestDescriptor instead')
const GetShippingListRequest$json = {
  '1': 'GetShippingListRequest',
  '2': [
    {'1': 'shipping_list_id', '3': 1, '4': 1, '5': 3, '10': 'shippingListId'},
  ],
};

/// Descriptor for `GetShippingListRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getShippingListRequestDescriptor =
    $convert.base64Decode(
        'ChZHZXRTaGlwcGluZ0xpc3RSZXF1ZXN0EigKEHNoaXBwaW5nX2xpc3RfaWQYASABKANSDnNoaX'
        'BwaW5nTGlzdElk');

@$core.Deprecated('Use getShippingListResponseDescriptor instead')
const GetShippingListResponse$json = {
  '1': 'GetShippingListResponse',
  '2': [
    {
      '1': 'shipping_list',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.list.v1.ShippingListDetails',
      '10': 'shippingList'
    },
  ],
};

/// Descriptor for `GetShippingListResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getShippingListResponseDescriptor = $convert.base64Decode(
    'ChdHZXRTaGlwcGluZ0xpc3RSZXNwb25zZRJSCg1zaGlwcGluZ19saXN0GAEgASgLMi0uaGFyYm'
    '91ci5zaGlwcGluZy5saXN0LnYxLlNoaXBwaW5nTGlzdERldGFpbHNSDHNoaXBwaW5nTGlzdA==');

@$core.Deprecated('Use createShippingListRequestDescriptor instead')
const CreateShippingListRequest$json = {
  '1': 'CreateShippingListRequest',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.list.v1.CreateShippingListInfo',
      '10': 'info'
    },
  ],
};

/// Descriptor for `CreateShippingListRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createShippingListRequestDescriptor =
    $convert.base64Decode(
        'ChlDcmVhdGVTaGlwcGluZ0xpc3RSZXF1ZXN0EkQKBGluZm8YASABKAsyMC5oYXJib3VyLnNoaX'
        'BwaW5nLmxpc3QudjEuQ3JlYXRlU2hpcHBpbmdMaXN0SW5mb1IEaW5mbw==');

@$core.Deprecated('Use createShippingListResponseDescriptor instead')
const CreateShippingListResponse$json = {
  '1': 'CreateShippingListResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `CreateShippingListResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createShippingListResponseDescriptor =
    $convert.base64Decode(
        'ChpDcmVhdGVTaGlwcGluZ0xpc3RSZXNwb25zZRIdCgpjcmVhdGVkX2lkGAEgASgDUgljcmVhdG'
        'VkSWQ=');

@$core.Deprecated('Use updateShippingListInfoRequestDescriptor instead')
const UpdateShippingListInfoRequest$json = {
  '1': 'UpdateShippingListInfoRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.list.v1.UpdateShippingListInfo',
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateShippingListInfoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingListInfoRequestDescriptor =
    $convert.base64Decode(
        'Ch1VcGRhdGVTaGlwcGluZ0xpc3RJbmZvUmVxdWVzdBIOCgJpZBgBIAEoA1ICaWQSRAoEaW5mbx'
        'gCIAEoCzIwLmhhcmJvdXIuc2hpcHBpbmcubGlzdC52MS5VcGRhdGVTaGlwcGluZ0xpc3RJbmZv'
        'UgRpbmZv');

@$core.Deprecated('Use updateShippingListInfoResponseDescriptor instead')
const UpdateShippingListInfoResponse$json = {
  '1': 'UpdateShippingListInfoResponse',
};

/// Descriptor for `UpdateShippingListInfoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingListInfoResponseDescriptor =
    $convert.base64Decode('Ch5VcGRhdGVTaGlwcGluZ0xpc3RJbmZvUmVzcG9uc2U=');

@$core.Deprecated('Use deleteShippingListRequestDescriptor instead')
const DeleteShippingListRequest$json = {
  '1': 'DeleteShippingListRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
  ],
};

/// Descriptor for `DeleteShippingListRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteShippingListRequestDescriptor =
    $convert.base64Decode(
        'ChlEZWxldGVTaGlwcGluZ0xpc3RSZXF1ZXN0Eg4KAmlkGAEgASgDUgJpZA==');

@$core.Deprecated('Use deleteShippingListResponseDescriptor instead')
const DeleteShippingListResponse$json = {
  '1': 'DeleteShippingListResponse',
};

/// Descriptor for `DeleteShippingListResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteShippingListResponseDescriptor =
    $convert.base64Decode('ChpEZWxldGVTaGlwcGluZ0xpc3RSZXNwb25zZQ==');

@$core.Deprecated('Use updateShippingListItemRequestDescriptor instead')
const UpdateShippingListItemRequest$json = {
  '1': 'UpdateShippingListItemRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'item',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.common.v1.UpdateShippingItem',
      '10': 'item'
    },
  ],
};

/// Descriptor for `UpdateShippingListItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingListItemRequestDescriptor =
    $convert.base64Decode(
        'Ch1VcGRhdGVTaGlwcGluZ0xpc3RJdGVtUmVxdWVzdBIOCgJpZBgBIAEoA1ICaWQSQgoEaXRlbR'
        'gCIAEoCzIuLmhhcmJvdXIuc2hpcHBpbmcuY29tbW9uLnYxLlVwZGF0ZVNoaXBwaW5nSXRlbVIE'
        'aXRlbQ==');

@$core.Deprecated('Use updateShippingListItemResponseDescriptor instead')
const UpdateShippingListItemResponse$json = {
  '1': 'UpdateShippingListItemResponse',
};

/// Descriptor for `UpdateShippingListItemResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingListItemResponseDescriptor =
    $convert.base64Decode('Ch5VcGRhdGVTaGlwcGluZ0xpc3RJdGVtUmVzcG9uc2U=');

@$core.Deprecated('Use removeShippingListItemRequestDescriptor instead')
const RemoveShippingListItemRequest$json = {
  '1': 'RemoveShippingListItemRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
  ],
};

/// Descriptor for `RemoveShippingListItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingListItemRequestDescriptor =
    $convert.base64Decode(
        'Ch1SZW1vdmVTaGlwcGluZ0xpc3RJdGVtUmVxdWVzdBIOCgJpZBgBIAEoA1ICaWQ=');

@$core.Deprecated('Use removeShippingListItemResponseDescriptor instead')
const RemoveShippingListItemResponse$json = {
  '1': 'RemoveShippingListItemResponse',
};

/// Descriptor for `RemoveShippingListItemResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingListItemResponseDescriptor =
    $convert.base64Decode('Ch5SZW1vdmVTaGlwcGluZ0xpc3RJdGVtUmVzcG9uc2U=');

@$core.Deprecated('Use removeShippingListItemImageRequestDescriptor instead')
const RemoveShippingListItemImageRequest$json = {
  '1': 'RemoveShippingListItemImageRequest',
  '2': [
    {'1': 'item_id', '3': 1, '4': 1, '5': 3, '10': 'itemId'},
    {'1': 'file_id', '3': 2, '4': 1, '5': 3, '10': 'fileId'},
  ],
};

/// Descriptor for `RemoveShippingListItemImageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingListItemImageRequestDescriptor =
    $convert.base64Decode(
        'CiJSZW1vdmVTaGlwcGluZ0xpc3RJdGVtSW1hZ2VSZXF1ZXN0EhcKB2l0ZW1faWQYASABKANSBm'
        'l0ZW1JZBIXCgdmaWxlX2lkGAIgASgDUgZmaWxlSWQ=');

@$core.Deprecated('Use removeShippingListItemImageResponseDescriptor instead')
const RemoveShippingListItemImageResponse$json = {
  '1': 'RemoveShippingListItemImageResponse',
};

/// Descriptor for `RemoveShippingListItemImageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingListItemImageResponseDescriptor =
    $convert
        .base64Decode('CiNSZW1vdmVTaGlwcGluZ0xpc3RJdGVtSW1hZ2VSZXNwb25zZQ==');

const $core.Map<$core.String, $core.dynamic> ShippingListServiceBase$json = {
  '1': 'ShippingListService',
  '2': [
    {
      '1': 'ListShippingLists',
      '2': '.harbour.shipping.list.v1.ListShippingListsRequest',
      '3': '.harbour.shipping.list.v1.ListShippingListsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetShippingList',
      '2': '.harbour.shipping.list.v1.GetShippingListRequest',
      '3': '.harbour.shipping.list.v1.GetShippingListResponse',
      '4': {'34': 1},
    },
    {
      '1': 'CreateShippingList',
      '2': '.harbour.shipping.list.v1.CreateShippingListRequest',
      '3': '.harbour.shipping.list.v1.CreateShippingListResponse',
      '4': {}
    },
    {
      '1': 'UpdateShippingListInfo',
      '2': '.harbour.shipping.list.v1.UpdateShippingListInfoRequest',
      '3': '.harbour.shipping.list.v1.UpdateShippingListInfoResponse',
      '4': {}
    },
    {
      '1': 'DeleteShippingList',
      '2': '.harbour.shipping.list.v1.DeleteShippingListRequest',
      '3': '.harbour.shipping.list.v1.DeleteShippingListResponse',
      '4': {}
    },
    {
      '1': 'UpdateShippingListItem',
      '2': '.harbour.shipping.list.v1.UpdateShippingListItemRequest',
      '3': '.harbour.shipping.list.v1.UpdateShippingListItemResponse',
      '4': {}
    },
    {
      '1': 'RemoveShippingListItem',
      '2': '.harbour.shipping.list.v1.RemoveShippingListItemRequest',
      '3': '.harbour.shipping.list.v1.RemoveShippingListItemResponse',
      '4': {}
    },
    {
      '1': 'RemoveShippingListItemImage',
      '2': '.harbour.shipping.list.v1.RemoveShippingListItemImageRequest',
      '3': '.harbour.shipping.list.v1.RemoveShippingListItemImageResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use shippingListServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    ShippingListServiceBase$messageJson = {
  '.harbour.shipping.list.v1.ListShippingListsRequest':
      ListShippingListsRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.shipping.list.v1.ListShippingListsResponse':
      ListShippingListsResponse$json,
  '.harbour.shipping.list.v1.ShippingListSummary': $1.ShippingListSummary$json,
  '.harbour.types.v1.ShippingList': $5.ShippingList$json,
  '.harbour.types.v1.LocationReference': $6.LocationReference$json,
  '.harbour.types.v1.CompanyReference': $7.CompanyReference$json,
  '.google.protobuf.Timestamp': $8.Timestamp$json,
  '.harbour.types.v1.ShippingRoute': $5.ShippingRoute$json,
  '.harbour.types.v1.AddressReference': $9.AddressReference$json,
  '.harbour.types.v1.CargoReference': $10.CargoReference$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.shipping.list.v1.GetShippingListRequest':
      GetShippingListRequest$json,
  '.harbour.shipping.list.v1.GetShippingListResponse':
      GetShippingListResponse$json,
  '.harbour.shipping.list.v1.ShippingListDetails': $1.ShippingListDetails$json,
  '.harbour.types.v1.ShippingListItem': $5.ShippingListItem$json,
  '.harbour.types.v1.ImageEvidenceReference': $11.ImageEvidenceReference$json,
  '.harbour.types.v1.FileReference': $11.FileReference$json,
  '.harbour.shipping.movement.v1.ShippingMovementDetails':
      $12.ShippingMovementDetails$json,
  '.harbour.types.v1.ShippingMovement': $5.ShippingMovement$json,
  '.harbour.types.v1.VesselReference': $13.VesselReference$json,
  '.harbour.types.v1.ShippingMovementItem': $5.ShippingMovementItem$json,
  '.harbour.shipping.list.v1.CreateShippingListRequest':
      CreateShippingListRequest$json,
  '.harbour.shipping.list.v1.CreateShippingListInfo':
      $2.CreateShippingListInfo$json,
  '.harbour.shipping.list.v1.AttachedShippingRoute':
      $2.AttachedShippingRoute$json,
  '.harbour.shipping.list.v1.AttachedShippingListItem':
      $2.AttachedShippingListItem$json,
  '.harbour.types.v1.ImageEvidenceAttachment': $11.ImageEvidenceAttachment$json,
  '.harbour.shipping.list.v1.CreateShippingListResponse':
      CreateShippingListResponse$json,
  '.harbour.shipping.list.v1.UpdateShippingListInfoRequest':
      UpdateShippingListInfoRequest$json,
  '.harbour.shipping.list.v1.UpdateShippingListInfo':
      $3.UpdateShippingListInfo$json,
  '.harbour.shipping.list.v1.UpdateShippingListInfoResponse':
      UpdateShippingListInfoResponse$json,
  '.harbour.shipping.list.v1.DeleteShippingListRequest':
      DeleteShippingListRequest$json,
  '.harbour.shipping.list.v1.DeleteShippingListResponse':
      DeleteShippingListResponse$json,
  '.harbour.shipping.list.v1.UpdateShippingListItemRequest':
      UpdateShippingListItemRequest$json,
  '.harbour.shipping.common.v1.UpdateShippingItem': $4.UpdateShippingItem$json,
  '.harbour.shipping.list.v1.UpdateShippingListItemResponse':
      UpdateShippingListItemResponse$json,
  '.harbour.shipping.list.v1.RemoveShippingListItemRequest':
      RemoveShippingListItemRequest$json,
  '.harbour.shipping.list.v1.RemoveShippingListItemResponse':
      RemoveShippingListItemResponse$json,
  '.harbour.shipping.list.v1.RemoveShippingListItemImageRequest':
      RemoveShippingListItemImageRequest$json,
  '.harbour.shipping.list.v1.RemoveShippingListItemImageResponse':
      RemoveShippingListItemImageResponse$json,
};

/// Descriptor for `ShippingListService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List shippingListServiceDescriptor = $convert.base64Decode(
    'ChNTaGlwcGluZ0xpc3RTZXJ2aWNlEoEBChFMaXN0U2hpcHBpbmdMaXN0cxIyLmhhcmJvdXIuc2'
    'hpcHBpbmcubGlzdC52MS5MaXN0U2hpcHBpbmdMaXN0c1JlcXVlc3QaMy5oYXJib3VyLnNoaXBw'
    'aW5nLmxpc3QudjEuTGlzdFNoaXBwaW5nTGlzdHNSZXNwb25zZSIDkAIBEnsKD0dldFNoaXBwaW'
    '5nTGlzdBIwLmhhcmJvdXIuc2hpcHBpbmcubGlzdC52MS5HZXRTaGlwcGluZ0xpc3RSZXF1ZXN0'
    'GjEuaGFyYm91ci5zaGlwcGluZy5saXN0LnYxLkdldFNoaXBwaW5nTGlzdFJlc3BvbnNlIgOQAg'
    'ESgQEKEkNyZWF0ZVNoaXBwaW5nTGlzdBIzLmhhcmJvdXIuc2hpcHBpbmcubGlzdC52MS5DcmVh'
    'dGVTaGlwcGluZ0xpc3RSZXF1ZXN0GjQuaGFyYm91ci5zaGlwcGluZy5saXN0LnYxLkNyZWF0ZV'
    'NoaXBwaW5nTGlzdFJlc3BvbnNlIgASjQEKFlVwZGF0ZVNoaXBwaW5nTGlzdEluZm8SNy5oYXJi'
    'b3VyLnNoaXBwaW5nLmxpc3QudjEuVXBkYXRlU2hpcHBpbmdMaXN0SW5mb1JlcXVlc3QaOC5oYX'
    'Jib3VyLnNoaXBwaW5nLmxpc3QudjEuVXBkYXRlU2hpcHBpbmdMaXN0SW5mb1Jlc3BvbnNlIgAS'
    'gQEKEkRlbGV0ZVNoaXBwaW5nTGlzdBIzLmhhcmJvdXIuc2hpcHBpbmcubGlzdC52MS5EZWxldG'
    'VTaGlwcGluZ0xpc3RSZXF1ZXN0GjQuaGFyYm91ci5zaGlwcGluZy5saXN0LnYxLkRlbGV0ZVNo'
    'aXBwaW5nTGlzdFJlc3BvbnNlIgASjQEKFlVwZGF0ZVNoaXBwaW5nTGlzdEl0ZW0SNy5oYXJib3'
    'VyLnNoaXBwaW5nLmxpc3QudjEuVXBkYXRlU2hpcHBpbmdMaXN0SXRlbVJlcXVlc3QaOC5oYXJi'
    'b3VyLnNoaXBwaW5nLmxpc3QudjEuVXBkYXRlU2hpcHBpbmdMaXN0SXRlbVJlc3BvbnNlIgASjQ'
    'EKFlJlbW92ZVNoaXBwaW5nTGlzdEl0ZW0SNy5oYXJib3VyLnNoaXBwaW5nLmxpc3QudjEuUmVt'
    'b3ZlU2hpcHBpbmdMaXN0SXRlbVJlcXVlc3QaOC5oYXJib3VyLnNoaXBwaW5nLmxpc3QudjEuUm'
    'Vtb3ZlU2hpcHBpbmdMaXN0SXRlbVJlc3BvbnNlIgASnAEKG1JlbW92ZVNoaXBwaW5nTGlzdEl0'
    'ZW1JbWFnZRI8LmhhcmJvdXIuc2hpcHBpbmcubGlzdC52MS5SZW1vdmVTaGlwcGluZ0xpc3RJdG'
    'VtSW1hZ2VSZXF1ZXN0Gj0uaGFyYm91ci5zaGlwcGluZy5saXN0LnYxLlJlbW92ZVNoaXBwaW5n'
    'TGlzdEl0ZW1JbWFnZVJlc3BvbnNlIgA=');
