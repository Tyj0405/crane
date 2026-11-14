// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/update_task_log.proto.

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

@$core.Deprecated('Use updateTaskLogDescriptor instead')
const UpdateTaskLog$json = {
  '1': 'UpdateTaskLog',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '8': {},
      '9': 0,
      '10': 'status',
      '17': true
    },
    {
      '1': 'description',
      '3': 2,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 1,
      '10': 'description',
      '17': true
    },
    {
      '1': 'remarks',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'remarks',
      '17': true
    },
  ],
  '8': [
    {'1': '_status'},
    {'1': '_description'},
    {'1': '_remarks'},
  ],
};

/// Descriptor for `UpdateTaskLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTaskLogDescriptor = $convert.base64Decode(
    'Cg1VcGRhdGVUYXNrTG9nEkUKBnN0YXR1cxgBIAEoDjIcLmhhcmJvdXIudHlwZXMudjEuVGFza1'
    'N0YXR1c0IKukgHggEEEAEgAEgAUgZzdGF0dXOIAQESRAoLZGVzY3JpcHRpb24YAiABKAlCHbpI'
    'GnIYEAEyFCg/cykuKlteWzpzcGFjZTpdXS4qSAFSC2Rlc2NyaXB0aW9uiAEBEh0KB3JlbWFya3'
    'MYAyABKAlIAlIHcmVtYXJrc4gBAUIJCgdfc3RhdHVzQg4KDF9kZXNjcmlwdGlvbkIKCghfcmVt'
    'YXJrcw==');
