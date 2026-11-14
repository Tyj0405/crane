// This is a generated file - do not edit.
//
// Generated from harbour/cargo/v1/create_cargo.proto.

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

@$core.Deprecated('Use createCargoDescriptor instead')
const CreateCargo$json = {
  '1': 'CreateCargo',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {'1': 'quantity', '3': 3, '4': 1, '5': 1, '10': 'quantity'},
    {
      '1': 'unit_of_measure_id',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'unitOfMeasureId'
    },
    {'1': 'unit_height_m', '3': 5, '4': 1, '5': 1, '10': 'unitHeightM'},
    {'1': 'unit_width_m', '3': 6, '4': 1, '5': 1, '10': 'unitWidthM'},
    {'1': 'unit_length_m', '3': 7, '4': 1, '5': 1, '10': 'unitLengthM'},
  ],
};

/// Descriptor for `CreateCargo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCargoDescriptor = $convert.base64Decode(
    'CgtDcmVhdGVDYXJnbxISCgRuYW1lGAEgASgJUgRuYW1lEiAKC2Rlc2NyaXB0aW9uGAIgASgJUg'
    'tkZXNjcmlwdGlvbhIaCghxdWFudGl0eRgDIAEoAVIIcXVhbnRpdHkSKwoSdW5pdF9vZl9tZWFz'
    'dXJlX2lkGAQgASgDUg91bml0T2ZNZWFzdXJlSWQSIgoNdW5pdF9oZWlnaHRfbRgFIAEoAVILdW'
    '5pdEhlaWdodE0SIAoMdW5pdF93aWR0aF9tGAYgASgBUgp1bml0V2lkdGhNEiIKDXVuaXRfbGVu'
    'Z3RoX20YByABKAFSC3VuaXRMZW5ndGhN');
