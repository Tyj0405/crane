// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/shipping.proto.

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

@$core.Deprecated('Use shippingMovementTypeDescriptor instead')
const ShippingMovementType$json = {
  '1': 'ShippingMovementType',
  '2': [
    {'1': 'SHIPPING_MOVEMENT_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'SHIPPING_MOVEMENT_TYPE_ONLOADING', '2': 1},
    {'1': 'SHIPPING_MOVEMENT_TYPE_UNLOADING', '2': 2},
  ],
};

/// Descriptor for `ShippingMovementType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List shippingMovementTypeDescriptor = $convert.base64Decode(
    'ChRTaGlwcGluZ01vdmVtZW50VHlwZRImCiJTSElQUElOR19NT1ZFTUVOVF9UWVBFX1VOU1BFQ0'
    'lGSUVEEAASJAogU0hJUFBJTkdfTU9WRU1FTlRfVFlQRV9PTkxPQURJTkcQARIkCiBTSElQUElO'
    'R19NT1ZFTUVOVF9UWVBFX1VOTE9BRElORxAC');

@$core.Deprecated('Use shippingRouteDescriptor instead')
const ShippingRoute$json = {
  '1': 'ShippingRoute',
  '2': [
    {'1': 'order_no', '3': 1, '4': 1, '5': 5, '10': 'orderNo'},
    {
      '1': 'address',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.AddressReference',
      '10': 'address'
    },
    {
      '1': 'callsign',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'callsign',
      '17': true
    },
  ],
  '8': [
    {'1': '_callsign'},
  ],
};

/// Descriptor for `ShippingRoute`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingRouteDescriptor = $convert.base64Decode(
    'Cg1TaGlwcGluZ1JvdXRlEhkKCG9yZGVyX25vGAEgASgFUgdvcmRlck5vEjwKB2FkZHJlc3MYAi'
    'ABKAsyIi5oYXJib3VyLnR5cGVzLnYxLkFkZHJlc3NSZWZlcmVuY2VSB2FkZHJlc3MSHwoIY2Fs'
    'bHNpZ24YAyABKAlIAFIIY2FsbHNpZ26IAQFCCwoJX2NhbGxzaWdu');

@$core.Deprecated('Use shippingListDescriptor instead')
const ShippingList$json = {
  '1': 'ShippingList',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'port',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '10': 'port'
    },
    {
      '1': 'company',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.CompanyReference',
      '10': 'company'
    },
    {
      '1': 'shipping_company',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.CompanyReference',
      '10': 'shippingCompany'
    },
    {
      '1': 'remarks',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'created_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
    {
      '1': 'routes',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ShippingRoute',
      '10': 'routes'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `ShippingList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingListDescriptor = $convert.base64Decode(
    'CgxTaGlwcGluZ0xpc3QSDgoCaWQYASABKANSAmlkEjcKBHBvcnQYAiABKAsyIy5oYXJib3VyLn'
    'R5cGVzLnYxLkxvY2F0aW9uUmVmZXJlbmNlUgRwb3J0EjwKB2NvbXBhbnkYAyABKAsyIi5oYXJi'
    'b3VyLnR5cGVzLnYxLkNvbXBhbnlSZWZlcmVuY2VSB2NvbXBhbnkSTQoQc2hpcHBpbmdfY29tcG'
    'FueRgEIAEoCzIiLmhhcmJvdXIudHlwZXMudjEuQ29tcGFueVJlZmVyZW5jZVIPc2hpcHBpbmdD'
    'b21wYW55Eh0KB3JlbWFya3MYBSABKAlIAFIHcmVtYXJrc4gBARI5CgpjcmVhdGVkX2F0GAYgAS'
    'gLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJY3JlYXRlZEF0EjcKBnJvdXRlcxgHIAMo'
    'CzIfLmhhcmJvdXIudHlwZXMudjEuU2hpcHBpbmdSb3V0ZVIGcm91dGVzQgoKCF9yZW1hcmtz');

@$core.Deprecated('Use shippingListItemDescriptor instead')
const ShippingListItem$json = {
  '1': 'ShippingListItem',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'cargo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.CargoReference',
      '10': 'cargo'
    },
    {
      '1': 'remarks',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'images',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceReference',
      '10': 'images'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `ShippingListItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingListItemDescriptor = $convert.base64Decode(
    'ChBTaGlwcGluZ0xpc3RJdGVtEg4KAmlkGAEgASgDUgJpZBI2CgVjYXJnbxgCIAEoCzIgLmhhcm'
    'JvdXIudHlwZXMudjEuQ2FyZ29SZWZlcmVuY2VSBWNhcmdvEh0KB3JlbWFya3MYAyABKAlIAFIH'
    'cmVtYXJrc4gBARJACgZpbWFnZXMYBCADKAsyKC5oYXJib3VyLnR5cGVzLnYxLkltYWdlRXZpZG'
    'VuY2VSZWZlcmVuY2VSBmltYWdlc0IKCghfcmVtYXJrcw==');

@$core.Deprecated('Use shippingMovementDescriptor instead')
const ShippingMovement$json = {
  '1': 'ShippingMovement',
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
    {'1': 'shipping_label_id', '3': 3, '4': 1, '5': 3, '10': 'shippingLabelId'},
    {
      '1': 'vessel',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.VesselReference',
      '10': 'vessel'
    },
    {
      '1': 'remarks',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'created_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `ShippingMovement`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingMovementDescriptor = $convert.base64Decode(
    'ChBTaGlwcGluZ01vdmVtZW50Eg4KAmlkGAEgASgDUgJpZBJLCg1tb3ZlbWVudF90eXBlGAIgAS'
    'gOMiYuaGFyYm91ci50eXBlcy52MS5TaGlwcGluZ01vdmVtZW50VHlwZVIMbW92ZW1lbnRUeXBl'
    'EioKEXNoaXBwaW5nX2xhYmVsX2lkGAMgASgDUg9zaGlwcGluZ0xhYmVsSWQSOQoGdmVzc2VsGA'
    'QgASgLMiEuaGFyYm91ci50eXBlcy52MS5WZXNzZWxSZWZlcmVuY2VSBnZlc3NlbBIdCgdyZW1h'
    'cmtzGAUgASgJSABSB3JlbWFya3OIAQESOQoKY3JlYXRlZF9hdBgGIAEoCzIaLmdvb2dsZS5wcm'
    '90b2J1Zi5UaW1lc3RhbXBSCWNyZWF0ZWRBdEIKCghfcmVtYXJrcw==');

@$core.Deprecated('Use shippingMovementItemDescriptor instead')
const ShippingMovementItem$json = {
  '1': 'ShippingMovementItem',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'cargo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.CargoReference',
      '10': 'cargo'
    },
    {
      '1': 'remarks',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'images',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceReference',
      '10': 'images'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `ShippingMovementItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingMovementItemDescriptor = $convert.base64Decode(
    'ChRTaGlwcGluZ01vdmVtZW50SXRlbRIOCgJpZBgBIAEoA1ICaWQSNgoFY2FyZ28YAiABKAsyIC'
    '5oYXJib3VyLnR5cGVzLnYxLkNhcmdvUmVmZXJlbmNlUgVjYXJnbxIdCgdyZW1hcmtzGAMgASgJ'
    'SABSB3JlbWFya3OIAQESQAoGaW1hZ2VzGAQgAygLMiguaGFyYm91ci50eXBlcy52MS5JbWFnZU'
    'V2aWRlbmNlUmVmZXJlbmNlUgZpbWFnZXNCCgoIX3JlbWFya3M=');
