// This is a generated file - do not edit.
//
// Generated from harbour/shipping/movement/v1/get_shipping_movement.proto.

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

@$core.Deprecated('Use shippingMovementSummaryDescriptor instead')
const ShippingMovementSummary$json = {
  '1': 'ShippingMovementSummary',
  '2': [
    {
      '1': 'shipping_movement',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.ShippingMovement',
      '10': 'shippingMovement'
    },
    {
      '1': 'items',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.CargoReference',
      '10': 'items'
    },
    {'1': 'evidence_count', '3': 3, '4': 1, '5': 13, '10': 'evidenceCount'},
  ],
};

/// Descriptor for `ShippingMovementSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingMovementSummaryDescriptor = $convert.base64Decode(
    'ChdTaGlwcGluZ01vdmVtZW50U3VtbWFyeRJPChFzaGlwcGluZ19tb3ZlbWVudBgBIAEoCzIiLm'
    'hhcmJvdXIudHlwZXMudjEuU2hpcHBpbmdNb3ZlbWVudFIQc2hpcHBpbmdNb3ZlbWVudBI2CgVp'
    'dGVtcxgCIAMoCzIgLmhhcmJvdXIudHlwZXMudjEuQ2FyZ29SZWZlcmVuY2VSBWl0ZW1zEiUKDm'
    'V2aWRlbmNlX2NvdW50GAMgASgNUg1ldmlkZW5jZUNvdW50');

@$core.Deprecated('Use shippingMovementDetailsDescriptor instead')
const ShippingMovementDetails$json = {
  '1': 'ShippingMovementDetails',
  '2': [
    {
      '1': 'shipping_movement',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.ShippingMovement',
      '10': 'shippingMovement'
    },
    {
      '1': 'items',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ShippingMovementItem',
      '10': 'items'
    },
  ],
};

/// Descriptor for `ShippingMovementDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shippingMovementDetailsDescriptor = $convert.base64Decode(
    'ChdTaGlwcGluZ01vdmVtZW50RGV0YWlscxJPChFzaGlwcGluZ19tb3ZlbWVudBgBIAEoCzIiLm'
    'hhcmJvdXIudHlwZXMudjEuU2hpcHBpbmdNb3ZlbWVudFIQc2hpcHBpbmdNb3ZlbWVudBI8CgVp'
    'dGVtcxgCIAMoCzImLmhhcmJvdXIudHlwZXMudjEuU2hpcHBpbmdNb3ZlbWVudEl0ZW1SBWl0ZW'
    '1z');
