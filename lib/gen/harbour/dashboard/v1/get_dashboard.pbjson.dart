// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/get_dashboard.proto.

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

@$core.Deprecated('Use dashboardSummaryDescriptor instead')
const DashboardSummary$json = {
  '1': 'DashboardSummary',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Dashboard',
      '10': 'info'
    },
    {'1': 'is_my_preference', '3': 2, '4': 1, '5': 8, '10': 'isMyPreference'},
    {'1': 'is_port_default', '3': 3, '4': 1, '5': 8, '10': 'isPortDefault'},
  ],
};

/// Descriptor for `DashboardSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dashboardSummaryDescriptor = $convert.base64Decode(
    'ChBEYXNoYm9hcmRTdW1tYXJ5Ei8KBGluZm8YASABKAsyGy5oYXJib3VyLnR5cGVzLnYxLkRhc2'
    'hib2FyZFIEaW5mbxIoChBpc19teV9wcmVmZXJlbmNlGAIgASgIUg5pc015UHJlZmVyZW5jZRIm'
    'Cg9pc19wb3J0X2RlZmF1bHQYAyABKAhSDWlzUG9ydERlZmF1bHQ=');

@$core.Deprecated('Use dashboardDetailsDescriptor instead')
const DashboardDetails$json = {
  '1': 'DashboardDetails',
  '2': [
    {
      '1': 'dashboard',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Dashboard',
      '10': 'dashboard'
    },
    {
      '1': 'layouts',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.DashboardLayout',
      '10': 'layouts'
    },
    {'1': 'is_my_preference', '3': 3, '4': 1, '5': 8, '10': 'isMyPreference'},
    {'1': 'is_port_default', '3': 4, '4': 1, '5': 8, '10': 'isPortDefault'},
  ],
};

/// Descriptor for `DashboardDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dashboardDetailsDescriptor = $convert.base64Decode(
    'ChBEYXNoYm9hcmREZXRhaWxzEjkKCWRhc2hib2FyZBgBIAEoCzIbLmhhcmJvdXIudHlwZXMudj'
    'EuRGFzaGJvYXJkUglkYXNoYm9hcmQSOwoHbGF5b3V0cxgCIAMoCzIhLmhhcmJvdXIudHlwZXMu'
    'djEuRGFzaGJvYXJkTGF5b3V0UgdsYXlvdXRzEigKEGlzX215X3ByZWZlcmVuY2UYAyABKAhSDm'
    'lzTXlQcmVmZXJlbmNlEiYKD2lzX3BvcnRfZGVmYXVsdBgEIAEoCFINaXNQb3J0RGVmYXVsdA==');
