// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/get_task.proto.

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

@$core.Deprecated('Use taskSummaryDescriptor instead')
const TaskSummary$json = {
  '1': 'TaskSummary',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Task',
      '10': 'info'
    },
    {
      '1': 'latest_status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '10': 'latestStatus'
    },
  ],
};

/// Descriptor for `TaskSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskSummaryDescriptor = $convert.base64Decode(
    'CgtUYXNrU3VtbWFyeRIqCgRpbmZvGAEgASgLMhYuaGFyYm91ci50eXBlcy52MS5UYXNrUgRpbm'
    'ZvEkEKDWxhdGVzdF9zdGF0dXMYAiABKA4yHC5oYXJib3VyLnR5cGVzLnYxLlRhc2tTdGF0dXNS'
    'DGxhdGVzdFN0YXR1cw==');

@$core.Deprecated('Use taskDetailsDescriptor instead')
const TaskDetails$json = {
  '1': 'TaskDetails',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Task',
      '10': 'info'
    },
    {
      '1': 'logs',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.TaskLog',
      '10': 'logs'
    },
  ],
};

/// Descriptor for `TaskDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskDetailsDescriptor = $convert.base64Decode(
    'CgtUYXNrRGV0YWlscxIqCgRpbmZvGAEgASgLMhYuaGFyYm91ci50eXBlcy52MS5UYXNrUgRpbm'
    'ZvEi0KBGxvZ3MYAiADKAsyGS5oYXJib3VyLnR5cGVzLnYxLlRhc2tMb2dSBGxvZ3M=');
