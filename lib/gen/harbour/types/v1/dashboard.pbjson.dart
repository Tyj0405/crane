// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/dashboard.proto.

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

@$core.Deprecated('Use dashboardDescriptor instead')
const Dashboard$json = {
  '1': 'Dashboard',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'port',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '10': 'port'
    },
    {
      '1': 'created_by',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UserReference',
      '10': 'createdBy'
    },
  ],
};

/// Descriptor for `Dashboard`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dashboardDescriptor = $convert.base64Decode(
    'CglEYXNoYm9hcmQSDgoCaWQYASABKANSAmlkEhIKBG5hbWUYAiABKAlSBG5hbWUSNwoEcG9ydB'
    'gDIAEoCzIjLmhhcmJvdXIudHlwZXMudjEuTG9jYXRpb25SZWZlcmVuY2VSBHBvcnQSPgoKY3Jl'
    'YXRlZF9ieRgEIAEoCzIfLmhhcmJvdXIudHlwZXMudjEuVXNlclJlZmVyZW5jZVIJY3JlYXRlZE'
    'J5');

@$core.Deprecated('Use dashboardLayoutDescriptor instead')
const DashboardLayout$json = {
  '1': 'DashboardLayout',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'component', '3': 2, '4': 1, '5': 9, '10': 'component'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'position', '3': 4, '4': 1, '5': 13, '10': 'position'},
    {
      '1': 'data',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Struct',
      '10': 'data'
    },
  ],
};

/// Descriptor for `DashboardLayout`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dashboardLayoutDescriptor = $convert.base64Decode(
    'Cg9EYXNoYm9hcmRMYXlvdXQSDgoCaWQYASABKANSAmlkEhwKCWNvbXBvbmVudBgCIAEoCVIJY2'
    '9tcG9uZW50EhQKBXRpdGxlGAMgASgJUgV0aXRsZRIaCghwb3NpdGlvbhgEIAEoDVIIcG9zaXRp'
    'b24SKwoEZGF0YRgFIAEoCzIXLmdvb2dsZS5wcm90b2J1Zi5TdHJ1Y3RSBGRhdGE=');
