// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/cargo.proto.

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

@$core.Deprecated('Use cargoMovementStageDescriptor instead')
const CargoMovementStage$json = {
  '1': 'CargoMovementStage',
  '2': [
    {'1': 'CARGO_MOVEMENT_STAGE_UNSPECIFIED', '2': 0},
    {'1': 'CARGO_MOVEMENT_STAGE_REGISTERED', '2': 1},
    {'1': 'CARGO_MOVEMENT_STAGE_ONLOADING', '2': 2},
    {'1': 'CARGO_MOVEMENT_STAGE_UNLOADING', '2': 3},
  ],
};

/// Descriptor for `CargoMovementStage`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List cargoMovementStageDescriptor = $convert.base64Decode(
    'ChJDYXJnb01vdmVtZW50U3RhZ2USJAogQ0FSR09fTU9WRU1FTlRfU1RBR0VfVU5TUEVDSUZJRU'
    'QQABIjCh9DQVJHT19NT1ZFTUVOVF9TVEFHRV9SRUdJU1RFUkVEEAESIgoeQ0FSR09fTU9WRU1F'
    'TlRfU1RBR0VfT05MT0FESU5HEAISIgoeQ0FSR09fTU9WRU1FTlRfU1RBR0VfVU5MT0FESU5HEA'
    'M=');

@$core.Deprecated('Use unitOfMeasureDescriptor instead')
const UnitOfMeasure$json = {
  '1': 'UnitOfMeasure',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'abbreviation', '3': 2, '4': 1, '5': 9, '10': 'abbreviation'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `UnitOfMeasure`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unitOfMeasureDescriptor = $convert.base64Decode(
    'Cg1Vbml0T2ZNZWFzdXJlEg4KAmlkGAEgASgDUgJpZBIiCgxhYmJyZXZpYXRpb24YAiABKAlSDG'
    'FiYnJldmlhdGlvbhIgCgtkZXNjcmlwdGlvbhgDIAEoCVILZGVzY3JpcHRpb24=');

@$core.Deprecated('Use cargoDescriptor instead')
const Cargo$json = {
  '1': 'Cargo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'quantity', '3': 4, '4': 1, '5': 1, '10': 'quantity'},
    {
      '1': 'unit_of_measure',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UnitOfMeasure',
      '10': 'unitOfMeasure'
    },
    {'1': 'unit_height_m', '3': 6, '4': 1, '5': 1, '10': 'unitHeightM'},
    {'1': 'unit_width_m', '3': 7, '4': 1, '5': 1, '10': 'unitWidthM'},
    {'1': 'unit_length_m', '3': 8, '4': 1, '5': 1, '10': 'unitLengthM'},
  ],
};

/// Descriptor for `Cargo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cargoDescriptor = $convert.base64Decode(
    'CgVDYXJnbxIOCgJpZBgBIAEoA1ICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZRIgCgtkZXNjcmlwdG'
    'lvbhgDIAEoCVILZGVzY3JpcHRpb24SGgoIcXVhbnRpdHkYBCABKAFSCHF1YW50aXR5EkcKD3Vu'
    'aXRfb2ZfbWVhc3VyZRgFIAEoCzIfLmhhcmJvdXIudHlwZXMudjEuVW5pdE9mTWVhc3VyZVINdW'
    '5pdE9mTWVhc3VyZRIiCg11bml0X2hlaWdodF9tGAYgASgBUgt1bml0SGVpZ2h0TRIgCgx1bml0'
    'X3dpZHRoX20YByABKAFSCnVuaXRXaWR0aE0SIgoNdW5pdF9sZW5ndGhfbRgIIAEoAVILdW5pdE'
    'xlbmd0aE0=');

@$core.Deprecated('Use cargoReferenceDescriptor instead')
const CargoReference$json = {
  '1': 'CargoReference',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `CargoReference`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cargoReferenceDescriptor = $convert.base64Decode(
    'Cg5DYXJnb1JlZmVyZW5jZRIOCgJpZBgBIAEoA1ICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZQ==');
