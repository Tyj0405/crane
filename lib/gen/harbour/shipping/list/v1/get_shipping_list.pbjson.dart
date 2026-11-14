// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/get_shipping_list.proto.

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

@$core.Deprecated('Use shippingListSummaryDescriptor instead')
const ShippingListSummary$json = {
  '1': 'ShippingListSummary',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.ShippingList',
      '10': 'info'
    },
    {
      '1': 'cargos',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.CargoReference',
      '10': 'cargos'
    },
    {'1': 'evidence_count', '3': 3, '4': 1, '5': 13, '10': 'evidenceCount'},
  ],
};

/// Descriptor for `ShippingListSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingListSummaryDescriptor = $convert.base64Decode(
    'ChNTaGlwcGluZ0xpc3RTdW1tYXJ5EjIKBGluZm8YASABKAsyHi5oYXJib3VyLnR5cGVzLnYxLl'
    'NoaXBwaW5nTGlzdFIEaW5mbxI4CgZjYXJnb3MYAiADKAsyIC5oYXJib3VyLnR5cGVzLnYxLkNh'
    'cmdvUmVmZXJlbmNlUgZjYXJnb3MSJQoOZXZpZGVuY2VfY291bnQYAyABKA1SDWV2aWRlbmNlQ2'
    '91bnQ=');

@$core.Deprecated('Use shippingListDetailsDescriptor instead')
const ShippingListDetails$json = {
  '1': 'ShippingListDetails',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.ShippingList',
      '10': 'info'
    },
    {
      '1': 'items',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ShippingListItem',
      '10': 'items'
    },
    {
      '1': 'movements',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.ShippingMovementDetails',
      '10': 'movements'
    },
  ],
};

/// Descriptor for `ShippingListDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingListDetailsDescriptor = $convert.base64Decode(
    'ChNTaGlwcGluZ0xpc3REZXRhaWxzEjIKBGluZm8YASABKAsyHi5oYXJib3VyLnR5cGVzLnYxLl'
    'NoaXBwaW5nTGlzdFIEaW5mbxI4CgVpdGVtcxgCIAMoCzIiLmhhcmJvdXIudHlwZXMudjEuU2hp'
    'cHBpbmdMaXN0SXRlbVIFaXRlbXMSUwoJbW92ZW1lbnRzGAMgAygLMjUuaGFyYm91ci5zaGlwcG'
    'luZy5tb3ZlbWVudC52MS5TaGlwcGluZ01vdmVtZW50RGV0YWlsc1IJbW92ZW1lbnRz');
