// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/update_dashboard.proto.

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

@$core.Deprecated('Use updateDashboardDescriptor instead')
const UpdateDashboard$json = {
  '1': 'UpdateDashboard',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'name', '17': true},
    {
      '1': 'port_id',
      '3': 2,
      '4': 1,
      '5': 3,
      '9': 1,
      '10': 'portId',
      '17': true
    },
    {
      '1': 'layouts',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.harbour.dashboard.v1.DashboardLayoutInput',
      '10': 'layouts'
    },
  ],
  '8': [
    {'1': '_name'},
    {'1': '_port_id'},
  ],
};

/// Descriptor for `UpdateDashboard`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDashboardDescriptor = $convert.base64Decode(
    'Cg9VcGRhdGVEYXNoYm9hcmQSFwoEbmFtZRgBIAEoCUgAUgRuYW1liAEBEhwKB3BvcnRfaWQYAi'
    'ABKANIAVIGcG9ydElkiAEBEkQKB2xheW91dHMYAyADKAsyKi5oYXJib3VyLmRhc2hib2FyZC52'
    'MS5EYXNoYm9hcmRMYXlvdXRJbnB1dFIHbGF5b3V0c0IHCgVfbmFtZUIKCghfcG9ydF9pZA==');
