// This is a generated file - do not edit.
//
// Generated from harbour/cargo/v1/get_cargo.proto.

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

@$core.Deprecated('Use cargoSummaryDescriptor instead')
const CargoSummary$json = {
  '1': 'CargoSummary',
  '2': [
    {
      '1': 'cargo',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Cargo',
      '10': 'cargo'
    },
    {
      '1': 'companies',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.CompanyReference',
      '10': 'companies'
    },
    {
      '1': 'containers',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.CargoContainer',
      '10': 'containers'
    },
    {
      '1': 'latest_stage',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.CargoMovementStage',
      '10': 'latestStage'
    },
    {
      '1': 'latest_movement',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.ShippingMovementSummary',
      '9': 0,
      '10': 'latestMovement',
      '17': true
    },
  ],
  '8': [
    {'1': '_latest_movement'},
  ],
};

/// Descriptor for `CargoSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cargoSummaryDescriptor = $convert.base64Decode(
    'CgxDYXJnb1N1bW1hcnkSLQoFY2FyZ28YASABKAsyFy5oYXJib3VyLnR5cGVzLnYxLkNhcmdvUg'
    'VjYXJnbxJACgljb21wYW5pZXMYAiADKAsyIi5oYXJib3VyLnR5cGVzLnYxLkNvbXBhbnlSZWZl'
    'cmVuY2VSCWNvbXBhbmllcxJACgpjb250YWluZXJzGAMgAygLMiAuaGFyYm91ci50eXBlcy52MS'
    '5DYXJnb0NvbnRhaW5lclIKY29udGFpbmVycxJHCgxsYXRlc3Rfc3RhZ2UYBCABKA4yJC5oYXJi'
    'b3VyLnR5cGVzLnYxLkNhcmdvTW92ZW1lbnRTdGFnZVILbGF0ZXN0U3RhZ2USYwoPbGF0ZXN0X2'
    '1vdmVtZW50GAUgASgLMjUuaGFyYm91ci5zaGlwcGluZy5tb3ZlbWVudC52MS5TaGlwcGluZ01v'
    'dmVtZW50U3VtbWFyeUgAUg5sYXRlc3RNb3ZlbWVudIgBAUISChBfbGF0ZXN0X21vdmVtZW50');

@$core.Deprecated('Use cargoDetailsDescriptor instead')
const CargoDetails$json = {
  '1': 'CargoDetails',
  '2': [
    {
      '1': 'cargo',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Cargo',
      '10': 'cargo'
    },
    {
      '1': 'containers',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.CargoContainer',
      '10': 'containers'
    },
    {
      '1': 'shipping_list',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.list.v1.ShippingListSummary',
      '9': 0,
      '10': 'shippingList',
      '17': true
    },
    {
      '1': 'shipping_movements',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.ShippingMovementSummary',
      '10': 'shippingMovements'
    },
  ],
  '8': [
    {'1': '_shipping_list'},
  ],
};

/// Descriptor for `CargoDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cargoDetailsDescriptor = $convert.base64Decode(
    'CgxDYXJnb0RldGFpbHMSLQoFY2FyZ28YASABKAsyFy5oYXJib3VyLnR5cGVzLnYxLkNhcmdvUg'
    'VjYXJnbxJACgpjb250YWluZXJzGAIgAygLMiAuaGFyYm91ci50eXBlcy52MS5DYXJnb0NvbnRh'
    'aW5lclIKY29udGFpbmVycxJXCg1zaGlwcGluZ19saXN0GAMgASgLMi0uaGFyYm91ci5zaGlwcG'
    'luZy5saXN0LnYxLlNoaXBwaW5nTGlzdFN1bW1hcnlIAFIMc2hpcHBpbmdMaXN0iAEBEmQKEnNo'
    'aXBwaW5nX21vdmVtZW50cxgEIAMoCzI1LmhhcmJvdXIuc2hpcHBpbmcubW92ZW1lbnQudjEuU2'
    'hpcHBpbmdNb3ZlbWVudFN1bW1hcnlSEXNoaXBwaW5nTW92ZW1lbnRzQhAKDl9zaGlwcGluZ19s'
    'aXN0');
