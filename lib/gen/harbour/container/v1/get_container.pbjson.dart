// This is a generated file - do not edit.
//
// Generated from harbour/container/v1/get_container.proto.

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

@$core.Deprecated('Use cargoContainerSummaryDescriptor instead')
const CargoContainerSummary$json = {
  '1': 'CargoContainerSummary',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.CargoContainer',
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
  ],
};

/// Descriptor for `CargoContainerSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cargoContainerSummaryDescriptor = $convert.base64Decode(
    'ChVDYXJnb0NvbnRhaW5lclN1bW1hcnkSNAoEaW5mbxgBIAEoCzIgLmhhcmJvdXIudHlwZXMudj'
    'EuQ2FyZ29Db250YWluZXJSBGluZm8SOAoGY2FyZ29zGAIgAygLMiAuaGFyYm91ci50eXBlcy52'
    'MS5DYXJnb1JlZmVyZW5jZVIGY2FyZ29z');

@$core.Deprecated('Use cargoContainerDetailsDescriptor instead')
const CargoContainerDetails$json = {
  '1': 'CargoContainerDetails',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.CargoContainer',
      '10': 'info'
    },
    {
      '1': 'cargos',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.cargo.v1.CargoDetails',
      '10': 'cargos'
    },
  ],
};

/// Descriptor for `CargoContainerDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cargoContainerDetailsDescriptor = $convert.base64Decode(
    'ChVDYXJnb0NvbnRhaW5lckRldGFpbHMSNAoEaW5mbxgBIAEoCzIgLmhhcmJvdXIudHlwZXMudj'
    'EuQ2FyZ29Db250YWluZXJSBGluZm8SNgoGY2FyZ29zGAIgAygLMh4uaGFyYm91ci5jYXJnby52'
    'MS5DYXJnb0RldGFpbHNSBmNhcmdvcw==');
