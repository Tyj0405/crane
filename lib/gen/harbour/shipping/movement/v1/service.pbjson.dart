// This is a generated file - do not edit.
//
// Generated from harbour/shipping/movement/v1/service.proto.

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
    as $7;

import '../../../types/v1/cargo.pbjson.dart' as $8;
import '../../../types/v1/file.pbjson.dart' as $9;
import '../../../types/v1/pagination.pbjson.dart' as $0;
import '../../../types/v1/shipping.pbjson.dart' as $5;
import '../../../types/v1/vessel.pbjson.dart' as $6;
import '../../common/v1/update_shipping_item.pbjson.dart' as $4;
import 'get_shipping_movement.pbjson.dart' as $1;
import 'process_shipping_movement.pbjson.dart' as $2;
import 'update_shipping_movement_info.pbjson.dart' as $3;

@$core.Deprecated('Use listShippingMovementsRequestDescriptor instead')
const ListShippingMovementsRequest$json = {
  '1': 'ListShippingMovementsRequest',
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
    {'1': 'vessel_id', '3': 6, '4': 3, '5': 3, '10': 'vesselId'},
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

/// Descriptor for `ListShippingMovementsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listShippingMovementsRequestDescriptor = $convert.base64Decode(
    'ChxMaXN0U2hpcHBpbmdNb3ZlbWVudHNSZXF1ZXN0Eg4KAmlkGAEgAygDUgJpZBIXCgdwb3J0X2'
    'lkGAIgAygDUgZwb3J0SWQSHQoKY29tcGFueV9pZBgDIAMoA1IJY29tcGFueUlkEi4KE3NoaXBw'
    'aW5nX2NvbXBhbnlfaWQYBCADKANSEXNoaXBwaW5nQ29tcGFueUlkEhkKCGNhcmdvX2lkGAUgAy'
    'gDUgdjYXJnb0lkEhsKCXZlc3NlbF9pZBgGIAMoA1IIdmVzc2VsSWQSQwoKcGFnaW5hdGlvbhgH'
    'IAEoCzIjLmhhcmJvdXIudHlwZXMudjEuUGFnaW5hdGlvblJlcXVlc3RSCnBhZ2luYXRpb24=');

@$core.Deprecated('Use listShippingMovementsResponseDescriptor instead')
const ListShippingMovementsResponse$json = {
  '1': 'ListShippingMovementsResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.ShippingMovementSummary',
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

/// Descriptor for `ListShippingMovementsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listShippingMovementsResponseDescriptor = $convert.base64Decode(
    'Ch1MaXN0U2hpcHBpbmdNb3ZlbWVudHNSZXNwb25zZRJPCgdyZXN1bHRzGAEgAygLMjUuaGFyYm'
    '91ci5zaGlwcGluZy5tb3ZlbWVudC52MS5TaGlwcGluZ01vdmVtZW50U3VtbWFyeVIHcmVzdWx0'
    'cxJECgpwYWdpbmF0aW9uGAIgASgLMiQuaGFyYm91ci50eXBlcy52MS5QYWdpbmF0aW9uUmVzcG'
    '9uc2VSCnBhZ2luYXRpb24=');

@$core.Deprecated('Use progressShippingMovementRequestDescriptor instead')
const ProgressShippingMovementRequest$json = {
  '1': 'ProgressShippingMovementRequest',
  '2': [
    {'1': 'shipping_list_id', '3': 1, '4': 1, '5': 3, '10': 'shippingListId'},
    {
      '1': 'movement_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.ShippingMovementType',
      '10': 'movementType'
    },
    {'1': 'vessel_id', '3': 3, '4': 1, '5': 3, '10': 'vesselId'},
    {
      '1': 'remarks',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'items',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.AttachedShippingMovementItem',
      '10': 'items'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `ProgressShippingMovementRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List progressShippingMovementRequestDescriptor = $convert.base64Decode(
    'Ch9Qcm9ncmVzc1NoaXBwaW5nTW92ZW1lbnRSZXF1ZXN0EigKEHNoaXBwaW5nX2xpc3RfaWQYAS'
    'ABKANSDnNoaXBwaW5nTGlzdElkEksKDW1vdmVtZW50X3R5cGUYAiABKA4yJi5oYXJib3VyLnR5'
    'cGVzLnYxLlNoaXBwaW5nTW92ZW1lbnRUeXBlUgxtb3ZlbWVudFR5cGUSGwoJdmVzc2VsX2lkGA'
    'MgASgDUgh2ZXNzZWxJZBIdCgdyZW1hcmtzGAQgASgJSABSB3JlbWFya3OIAQESUAoFaXRlbXMY'
    'BSADKAsyOi5oYXJib3VyLnNoaXBwaW5nLm1vdmVtZW50LnYxLkF0dGFjaGVkU2hpcHBpbmdNb3'
    'ZlbWVudEl0ZW1SBWl0ZW1zQgoKCF9yZW1hcmtz');

@$core.Deprecated('Use progressShippingMovementResponseDescriptor instead')
const ProgressShippingMovementResponse$json = {
  '1': 'ProgressShippingMovementResponse',
};

/// Descriptor for `ProgressShippingMovementResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List progressShippingMovementResponseDescriptor =
    $convert.base64Decode('CiBQcm9ncmVzc1NoaXBwaW5nTW92ZW1lbnRSZXNwb25zZQ==');

@$core.Deprecated('Use updateShippingMovementInfoRequestDescriptor instead')
const UpdateShippingMovementInfoRequest$json = {
  '1': 'UpdateShippingMovementInfoRequest',
  '2': [
    {'1': 'shipping_list_id', '3': 1, '4': 1, '5': 3, '10': 'shippingListId'},
    {
      '1': 'movement_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.ShippingMovementType',
      '10': 'movementType'
    },
    {
      '1': 'info',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.UpdateShippingMovementInfo',
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateShippingMovementInfoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingMovementInfoRequestDescriptor = $convert.base64Decode(
    'CiFVcGRhdGVTaGlwcGluZ01vdmVtZW50SW5mb1JlcXVlc3QSKAoQc2hpcHBpbmdfbGlzdF9pZB'
    'gBIAEoA1IOc2hpcHBpbmdMaXN0SWQSSwoNbW92ZW1lbnRfdHlwZRgCIAEoDjImLmhhcmJvdXIu'
    'dHlwZXMudjEuU2hpcHBpbmdNb3ZlbWVudFR5cGVSDG1vdmVtZW50VHlwZRJMCgRpbmZvGAMgAS'
    'gLMjguaGFyYm91ci5zaGlwcGluZy5tb3ZlbWVudC52MS5VcGRhdGVTaGlwcGluZ01vdmVtZW50'
    'SW5mb1IEaW5mbw==');

@$core.Deprecated('Use updateShippingMovementInfoResponseDescriptor instead')
const UpdateShippingMovementInfoResponse$json = {
  '1': 'UpdateShippingMovementInfoResponse',
};

/// Descriptor for `UpdateShippingMovementInfoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingMovementInfoResponseDescriptor =
    $convert.base64Decode('CiJVcGRhdGVTaGlwcGluZ01vdmVtZW50SW5mb1Jlc3BvbnNl');

@$core.Deprecated('Use removeShippingMovementRequestDescriptor instead')
const RemoveShippingMovementRequest$json = {
  '1': 'RemoveShippingMovementRequest',
  '2': [
    {'1': 'shipping_list_id', '3': 1, '4': 1, '5': 3, '10': 'shippingListId'},
    {
      '1': 'movement_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.ShippingMovementType',
      '10': 'movementType'
    },
  ],
};

/// Descriptor for `RemoveShippingMovementRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingMovementRequestDescriptor =
    $convert.base64Decode(
        'Ch1SZW1vdmVTaGlwcGluZ01vdmVtZW50UmVxdWVzdBIoChBzaGlwcGluZ19saXN0X2lkGAEgAS'
        'gDUg5zaGlwcGluZ0xpc3RJZBJLCg1tb3ZlbWVudF90eXBlGAIgASgOMiYuaGFyYm91ci50eXBl'
        'cy52MS5TaGlwcGluZ01vdmVtZW50VHlwZVIMbW92ZW1lbnRUeXBl');

@$core.Deprecated('Use removeShippingMovementResponseDescriptor instead')
const RemoveShippingMovementResponse$json = {
  '1': 'RemoveShippingMovementResponse',
};

/// Descriptor for `RemoveShippingMovementResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingMovementResponseDescriptor =
    $convert.base64Decode('Ch5SZW1vdmVTaGlwcGluZ01vdmVtZW50UmVzcG9uc2U=');

@$core.Deprecated('Use updateShippingMovementItemRequestDescriptor instead')
const UpdateShippingMovementItemRequest$json = {
  '1': 'UpdateShippingMovementItemRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'movement_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.ShippingMovementType',
      '10': 'movementType'
    },
    {
      '1': 'item',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.common.v1.UpdateShippingItem',
      '10': 'item'
    },
  ],
};

/// Descriptor for `UpdateShippingMovementItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingMovementItemRequestDescriptor =
    $convert.base64Decode(
        'CiFVcGRhdGVTaGlwcGluZ01vdmVtZW50SXRlbVJlcXVlc3QSDgoCaWQYASABKANSAmlkEksKDW'
        '1vdmVtZW50X3R5cGUYAiABKA4yJi5oYXJib3VyLnR5cGVzLnYxLlNoaXBwaW5nTW92ZW1lbnRU'
        'eXBlUgxtb3ZlbWVudFR5cGUSQgoEaXRlbRgDIAEoCzIuLmhhcmJvdXIuc2hpcHBpbmcuY29tbW'
        '9uLnYxLlVwZGF0ZVNoaXBwaW5nSXRlbVIEaXRlbQ==');

@$core.Deprecated('Use updateShippingMovementItemResponseDescriptor instead')
const UpdateShippingMovementItemResponse$json = {
  '1': 'UpdateShippingMovementItemResponse',
};

/// Descriptor for `UpdateShippingMovementItemResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingMovementItemResponseDescriptor =
    $convert.base64Decode('CiJVcGRhdGVTaGlwcGluZ01vdmVtZW50SXRlbVJlc3BvbnNl');

@$core.Deprecated('Use removeShippingMovementItemRequestDescriptor instead')
const RemoveShippingMovementItemRequest$json = {
  '1': 'RemoveShippingMovementItemRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'movement_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.ShippingMovementType',
      '10': 'movementType'
    },
  ],
};

/// Descriptor for `RemoveShippingMovementItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingMovementItemRequestDescriptor =
    $convert.base64Decode(
        'CiFSZW1vdmVTaGlwcGluZ01vdmVtZW50SXRlbVJlcXVlc3QSDgoCaWQYASABKANSAmlkEksKDW'
        '1vdmVtZW50X3R5cGUYAiABKA4yJi5oYXJib3VyLnR5cGVzLnYxLlNoaXBwaW5nTW92ZW1lbnRU'
        'eXBlUgxtb3ZlbWVudFR5cGU=');

@$core.Deprecated('Use removeShippingMovementItemResponseDescriptor instead')
const RemoveShippingMovementItemResponse$json = {
  '1': 'RemoveShippingMovementItemResponse',
};

/// Descriptor for `RemoveShippingMovementItemResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingMovementItemResponseDescriptor =
    $convert.base64Decode('CiJSZW1vdmVTaGlwcGluZ01vdmVtZW50SXRlbVJlc3BvbnNl');

@$core
    .Deprecated('Use removeShippingMovementItemImageRequestDescriptor instead')
const RemoveShippingMovementItemImageRequest$json = {
  '1': 'RemoveShippingMovementItemImageRequest',
  '2': [
    {'1': 'item_id', '3': 1, '4': 1, '5': 3, '10': 'itemId'},
    {'1': 'file_id', '3': 2, '4': 1, '5': 3, '10': 'fileId'},
    {
      '1': 'movement_type',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.ShippingMovementType',
      '10': 'movementType'
    },
  ],
};

/// Descriptor for `RemoveShippingMovementItemImageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingMovementItemImageRequestDescriptor =
    $convert.base64Decode(
        'CiZSZW1vdmVTaGlwcGluZ01vdmVtZW50SXRlbUltYWdlUmVxdWVzdBIXCgdpdGVtX2lkGAEgAS'
        'gDUgZpdGVtSWQSFwoHZmlsZV9pZBgCIAEoA1IGZmlsZUlkEksKDW1vdmVtZW50X3R5cGUYAyAB'
        'KA4yJi5oYXJib3VyLnR5cGVzLnYxLlNoaXBwaW5nTW92ZW1lbnRUeXBlUgxtb3ZlbWVudFR5cG'
        'U=');

@$core
    .Deprecated('Use removeShippingMovementItemImageResponseDescriptor instead')
const RemoveShippingMovementItemImageResponse$json = {
  '1': 'RemoveShippingMovementItemImageResponse',
};

/// Descriptor for `RemoveShippingMovementItemImageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeShippingMovementItemImageResponseDescriptor =
    $convert.base64Decode(
        'CidSZW1vdmVTaGlwcGluZ01vdmVtZW50SXRlbUltYWdlUmVzcG9uc2U=');

const $core.Map<$core.String, $core.dynamic> ShippingMovementServiceBase$json =
    {
  '1': 'ShippingMovementService',
  '2': [
    {
      '1': 'ListShippingMovements',
      '2': '.harbour.shipping.movement.v1.ListShippingMovementsRequest',
      '3': '.harbour.shipping.movement.v1.ListShippingMovementsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'ProgressShippingMovement',
      '2': '.harbour.shipping.movement.v1.ProgressShippingMovementRequest',
      '3': '.harbour.shipping.movement.v1.ProgressShippingMovementResponse',
      '4': {}
    },
    {
      '1': 'UpdateShippingMovementInfo',
      '2': '.harbour.shipping.movement.v1.UpdateShippingMovementInfoRequest',
      '3': '.harbour.shipping.movement.v1.UpdateShippingMovementInfoResponse',
      '4': {}
    },
    {
      '1': 'RemoveShippingMovement',
      '2': '.harbour.shipping.movement.v1.RemoveShippingMovementRequest',
      '3': '.harbour.shipping.movement.v1.RemoveShippingMovementResponse',
      '4': {}
    },
    {
      '1': 'UpdateShippingMovementItem',
      '2': '.harbour.shipping.movement.v1.UpdateShippingMovementItemRequest',
      '3': '.harbour.shipping.movement.v1.UpdateShippingMovementItemResponse',
      '4': {}
    },
    {
      '1': 'RemoveShippingMovementItem',
      '2': '.harbour.shipping.movement.v1.RemoveShippingMovementItemRequest',
      '3': '.harbour.shipping.movement.v1.RemoveShippingMovementItemResponse',
      '4': {}
    },
    {
      '1': 'RemoveShippingMovementItemImage',
      '2':
          '.harbour.shipping.movement.v1.RemoveShippingMovementItemImageRequest',
      '3':
          '.harbour.shipping.movement.v1.RemoveShippingMovementItemImageResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use shippingMovementServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    ShippingMovementServiceBase$messageJson = {
  '.harbour.shipping.movement.v1.ListShippingMovementsRequest':
      ListShippingMovementsRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.shipping.movement.v1.ListShippingMovementsResponse':
      ListShippingMovementsResponse$json,
  '.harbour.shipping.movement.v1.ShippingMovementSummary':
      $1.ShippingMovementSummary$json,
  '.harbour.types.v1.ShippingMovement': $5.ShippingMovement$json,
  '.harbour.types.v1.VesselReference': $6.VesselReference$json,
  '.google.protobuf.Timestamp': $7.Timestamp$json,
  '.harbour.types.v1.CargoReference': $8.CargoReference$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.shipping.movement.v1.ProgressShippingMovementRequest':
      ProgressShippingMovementRequest$json,
  '.harbour.shipping.movement.v1.AttachedShippingMovementItem':
      $2.AttachedShippingMovementItem$json,
  '.harbour.types.v1.ImageEvidenceAttachment': $9.ImageEvidenceAttachment$json,
  '.harbour.shipping.movement.v1.ProgressShippingMovementResponse':
      ProgressShippingMovementResponse$json,
  '.harbour.shipping.movement.v1.UpdateShippingMovementInfoRequest':
      UpdateShippingMovementInfoRequest$json,
  '.harbour.shipping.movement.v1.UpdateShippingMovementInfo':
      $3.UpdateShippingMovementInfo$json,
  '.harbour.shipping.movement.v1.UpdateShippingMovementInfoResponse':
      UpdateShippingMovementInfoResponse$json,
  '.harbour.shipping.movement.v1.RemoveShippingMovementRequest':
      RemoveShippingMovementRequest$json,
  '.harbour.shipping.movement.v1.RemoveShippingMovementResponse':
      RemoveShippingMovementResponse$json,
  '.harbour.shipping.movement.v1.UpdateShippingMovementItemRequest':
      UpdateShippingMovementItemRequest$json,
  '.harbour.shipping.common.v1.UpdateShippingItem': $4.UpdateShippingItem$json,
  '.harbour.shipping.movement.v1.UpdateShippingMovementItemResponse':
      UpdateShippingMovementItemResponse$json,
  '.harbour.shipping.movement.v1.RemoveShippingMovementItemRequest':
      RemoveShippingMovementItemRequest$json,
  '.harbour.shipping.movement.v1.RemoveShippingMovementItemResponse':
      RemoveShippingMovementItemResponse$json,
  '.harbour.shipping.movement.v1.RemoveShippingMovementItemImageRequest':
      RemoveShippingMovementItemImageRequest$json,
  '.harbour.shipping.movement.v1.RemoveShippingMovementItemImageResponse':
      RemoveShippingMovementItemImageResponse$json,
};

/// Descriptor for `ShippingMovementService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List shippingMovementServiceDescriptor = $convert.base64Decode(
    'ChdTaGlwcGluZ01vdmVtZW50U2VydmljZRKVAQoVTGlzdFNoaXBwaW5nTW92ZW1lbnRzEjouaG'
    'FyYm91ci5zaGlwcGluZy5tb3ZlbWVudC52MS5MaXN0U2hpcHBpbmdNb3ZlbWVudHNSZXF1ZXN0'
    'GjsuaGFyYm91ci5zaGlwcGluZy5tb3ZlbWVudC52MS5MaXN0U2hpcHBpbmdNb3ZlbWVudHNSZX'
    'Nwb25zZSIDkAIBEpsBChhQcm9ncmVzc1NoaXBwaW5nTW92ZW1lbnQSPS5oYXJib3VyLnNoaXBw'
    'aW5nLm1vdmVtZW50LnYxLlByb2dyZXNzU2hpcHBpbmdNb3ZlbWVudFJlcXVlc3QaPi5oYXJib3'
    'VyLnNoaXBwaW5nLm1vdmVtZW50LnYxLlByb2dyZXNzU2hpcHBpbmdNb3ZlbWVudFJlc3BvbnNl'
    'IgASoQEKGlVwZGF0ZVNoaXBwaW5nTW92ZW1lbnRJbmZvEj8uaGFyYm91ci5zaGlwcGluZy5tb3'
    'ZlbWVudC52MS5VcGRhdGVTaGlwcGluZ01vdmVtZW50SW5mb1JlcXVlc3QaQC5oYXJib3VyLnNo'
    'aXBwaW5nLm1vdmVtZW50LnYxLlVwZGF0ZVNoaXBwaW5nTW92ZW1lbnRJbmZvUmVzcG9uc2UiAB'
    'KVAQoWUmVtb3ZlU2hpcHBpbmdNb3ZlbWVudBI7LmhhcmJvdXIuc2hpcHBpbmcubW92ZW1lbnQu'
    'djEuUmVtb3ZlU2hpcHBpbmdNb3ZlbWVudFJlcXVlc3QaPC5oYXJib3VyLnNoaXBwaW5nLm1vdm'
    'VtZW50LnYxLlJlbW92ZVNoaXBwaW5nTW92ZW1lbnRSZXNwb25zZSIAEqEBChpVcGRhdGVTaGlw'
    'cGluZ01vdmVtZW50SXRlbRI/LmhhcmJvdXIuc2hpcHBpbmcubW92ZW1lbnQudjEuVXBkYXRlU2'
    'hpcHBpbmdNb3ZlbWVudEl0ZW1SZXF1ZXN0GkAuaGFyYm91ci5zaGlwcGluZy5tb3ZlbWVudC52'
    'MS5VcGRhdGVTaGlwcGluZ01vdmVtZW50SXRlbVJlc3BvbnNlIgASoQEKGlJlbW92ZVNoaXBwaW'
    '5nTW92ZW1lbnRJdGVtEj8uaGFyYm91ci5zaGlwcGluZy5tb3ZlbWVudC52MS5SZW1vdmVTaGlw'
    'cGluZ01vdmVtZW50SXRlbVJlcXVlc3QaQC5oYXJib3VyLnNoaXBwaW5nLm1vdmVtZW50LnYxLl'
    'JlbW92ZVNoaXBwaW5nTW92ZW1lbnRJdGVtUmVzcG9uc2UiABKwAQofUmVtb3ZlU2hpcHBpbmdN'
    'b3ZlbWVudEl0ZW1JbWFnZRJELmhhcmJvdXIuc2hpcHBpbmcubW92ZW1lbnQudjEuUmVtb3ZlU2'
    'hpcHBpbmdNb3ZlbWVudEl0ZW1JbWFnZVJlcXVlc3QaRS5oYXJib3VyLnNoaXBwaW5nLm1vdmVt'
    'ZW50LnYxLlJlbW92ZVNoaXBwaW5nTW92ZW1lbnRJdGVtSW1hZ2VSZXNwb25zZSIA');
