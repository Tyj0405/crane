// This is a generated file - do not edit.
//
// Generated from harbour/shipping/common/v1/update_shipping_item.proto.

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

@$core.Deprecated('Use updateShippingItemDescriptor instead')
const UpdateShippingItem$json = {
  '1': 'UpdateShippingItem',
  '2': [
    {
      '1': 'cargo_id',
      '3': 1,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'cargoId',
      '17': true
    },
    {
      '1': 'remarks',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'images',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceAttachment',
      '10': 'images'
    },
  ],
  '8': [
    {'1': '_cargo_id'},
    {'1': '_remarks'},
  ],
};

/// Descriptor for `UpdateShippingItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingItemDescriptor = $convert.base64Decode(
    'ChJVcGRhdGVTaGlwcGluZ0l0ZW0SHgoIY2FyZ29faWQYASABKANIAFIHY2FyZ29JZIgBARIdCg'
    'dyZW1hcmtzGAIgASgJSAFSB3JlbWFya3OIAQESQQoGaW1hZ2VzGAMgAygLMikuaGFyYm91ci50'
    'eXBlcy52MS5JbWFnZUV2aWRlbmNlQXR0YWNobWVudFIGaW1hZ2VzQgsKCV9jYXJnb19pZEIKCg'
    'hfcmVtYXJrcw==');
