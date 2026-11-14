// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/container.proto.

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

@$core.Deprecated('Use cargoContainerDescriptor instead')
const CargoContainer$json = {
  '1': 'CargoContainer',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'cin', '3': 2, '4': 1, '5': 9, '10': 'cin'},
    {
      '1': 'size',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.ContainerStandardizedSize',
      '10': 'size'
    },
  ],
};

/// Descriptor for `CargoContainer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cargoContainerDescriptor = $convert.base64Decode(
    'Cg5DYXJnb0NvbnRhaW5lchIOCgJpZBgBIAEoA1ICaWQSEAoDY2luGAIgASgJUgNjaW4SPwoEc2'
    'l6ZRgDIAEoCzIrLmhhcmJvdXIudHlwZXMudjEuQ29udGFpbmVyU3RhbmRhcmRpemVkU2l6ZVIE'
    'c2l6ZQ==');

@$core.Deprecated('Use containerStandardizedSizeDescriptor instead')
const ContainerStandardizedSize$json = {
  '1': 'ContainerStandardizedSize',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'width_ft', '3': 2, '4': 1, '5': 5, '10': 'widthFt'},
    {'1': 'length_ft', '3': 3, '4': 1, '5': 5, '10': 'lengthFt'},
    {'1': 'height_ft', '3': 4, '4': 1, '5': 5, '10': 'heightFt'},
  ],
};

/// Descriptor for `ContainerStandardizedSize`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List containerStandardizedSizeDescriptor = $convert.base64Decode(
    'ChlDb250YWluZXJTdGFuZGFyZGl6ZWRTaXplEg4KAmlkGAEgASgDUgJpZBIZCgh3aWR0aF9mdB'
    'gCIAEoBVIHd2lkdGhGdBIbCglsZW5ndGhfZnQYAyABKAVSCGxlbmd0aEZ0EhsKCWhlaWdodF9m'
    'dBgEIAEoBVIIaGVpZ2h0RnQ=');
