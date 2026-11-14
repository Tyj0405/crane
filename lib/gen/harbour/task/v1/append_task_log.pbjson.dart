// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/append_task_log.proto.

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

@$core.Deprecated('Use appendTaskLogDescriptor instead')
const AppendTaskLog$json = {
  '1': 'AppendTaskLog',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '8': {},
      '10': 'status'
    },
    {'1': 'description', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'description'},
    {
      '1': 'remarks',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `AppendTaskLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendTaskLogDescriptor = $convert.base64Decode(
    'Cg1BcHBlbmRUYXNrTG9nEkAKBnN0YXR1cxgBIAEoDjIcLmhhcmJvdXIudHlwZXMudjEuVGFza1'
    'N0YXR1c0IKukgHggEEEAEgAFIGc3RhdHVzEj8KC2Rlc2NyaXB0aW9uGAIgASgJQh26SBpyGBAB'
    'MhQoP3MpLipbXls6c3BhY2U6XV0uKlILZGVzY3JpcHRpb24SHQoHcmVtYXJrcxgDIAEoCUgAUg'
    'dyZW1hcmtziAEBQgoKCF9yZW1hcmtz');
