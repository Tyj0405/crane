// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/create_dashboard.proto.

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

@$core.Deprecated('Use createDashboardDescriptor instead')
const CreateDashboard$json = {
  '1': 'CreateDashboard',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'port_id', '3': 2, '4': 1, '5': 3, '10': 'portId'},
    {
      '1': 'layouts',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.harbour.dashboard.v1.DashboardLayoutInput',
      '10': 'layouts'
    },
  ],
};

/// Descriptor for `CreateDashboard`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDashboardDescriptor = $convert.base64Decode(
    'Cg9DcmVhdGVEYXNoYm9hcmQSEgoEbmFtZRgBIAEoCVIEbmFtZRIXCgdwb3J0X2lkGAIgASgDUg'
    'Zwb3J0SWQSRAoHbGF5b3V0cxgDIAMoCzIqLmhhcmJvdXIuZGFzaGJvYXJkLnYxLkRhc2hib2Fy'
    'ZExheW91dElucHV0UgdsYXlvdXRz');

@$core.Deprecated('Use dashboardLayoutInputDescriptor instead')
const DashboardLayoutInput$json = {
  '1': 'DashboardLayoutInput',
  '2': [
    {'1': 'component_id', '3': 1, '4': 1, '5': 3, '10': 'componentId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'position', '3': 3, '4': 1, '5': 13, '10': 'position'},
    {
      '1': 'data',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Struct',
      '10': 'data'
    },
  ],
};

/// Descriptor for `DashboardLayoutInput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dashboardLayoutInputDescriptor = $convert.base64Decode(
    'ChREYXNoYm9hcmRMYXlvdXRJbnB1dBIhCgxjb21wb25lbnRfaWQYASABKANSC2NvbXBvbmVudE'
    'lkEhQKBXRpdGxlGAIgASgJUgV0aXRsZRIaCghwb3NpdGlvbhgDIAEoDVIIcG9zaXRpb24SKwoE'
    'ZGF0YRgEIAEoCzIXLmdvb2dsZS5wcm90b2J1Zi5TdHJ1Y3RSBGRhdGE=');
