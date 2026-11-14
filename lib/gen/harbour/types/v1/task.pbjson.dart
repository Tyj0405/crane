// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/task.proto.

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

@$core.Deprecated('Use taskStatusDescriptor instead')
const TaskStatus$json = {
  '1': 'TaskStatus',
  '2': [
    {'1': 'TASK_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'TASK_STATUS_PENDING', '2': 1},
    {'1': 'TASK_STATUS_ONGOING', '2': 2},
    {'1': 'TASK_STATUS_COMPLETED', '2': 3},
    {'1': 'TASK_STATUS_INCOMPLETE', '2': 4},
  ],
};

/// Descriptor for `TaskStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List taskStatusDescriptor = $convert.base64Decode(
    'CgpUYXNrU3RhdHVzEhsKF1RBU0tfU1RBVFVTX1VOU1BFQ0lGSUVEEAASFwoTVEFTS19TVEFUVV'
    'NfUEVORElORxABEhcKE1RBU0tfU1RBVFVTX09OR09JTkcQAhIZChVUQVNLX1NUQVRVU19DT01Q'
    'TEVURUQQAxIaChZUQVNLX1NUQVRVU19JTkNPTVBMRVRFEAQ=');

@$core.Deprecated('Use taskDescriptor instead')
const Task$json = {
  '1': 'Task',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'assigned_user',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UserReference',
      '10': 'assignedUser'
    },
    {
      '1': 'port',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '10': 'port'
    },
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 5, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'start_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startAt'
    },
    {
      '1': 'end_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endAt'
    },
    {
      '1': 'created_by',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UserReference',
      '10': 'createdBy'
    },
    {
      '1': 'created_at',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
  ],
};

/// Descriptor for `Task`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskDescriptor = $convert.base64Decode(
    'CgRUYXNrEg4KAmlkGAEgASgDUgJpZBJECg1hc3NpZ25lZF91c2VyGAIgASgLMh8uaGFyYm91ci'
    '50eXBlcy52MS5Vc2VyUmVmZXJlbmNlUgxhc3NpZ25lZFVzZXISNwoEcG9ydBgDIAEoCzIjLmhh'
    'cmJvdXIudHlwZXMudjEuTG9jYXRpb25SZWZlcmVuY2VSBHBvcnQSEgoEbmFtZRgEIAEoCVIEbm'
    'FtZRIgCgtkZXNjcmlwdGlvbhgFIAEoCVILZGVzY3JpcHRpb24SNQoIc3RhcnRfYXQYBiABKAsy'
    'Gi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgdzdGFydEF0EjEKBmVuZF9hdBgHIAEoCzIaLm'
    'dvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBWVuZEF0Ej4KCmNyZWF0ZWRfYnkYCCABKAsyHy5o'
    'YXJib3VyLnR5cGVzLnYxLlVzZXJSZWZlcmVuY2VSCWNyZWF0ZWRCeRI5CgpjcmVhdGVkX2F0GA'
    'kgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJY3JlYXRlZEF0');

@$core.Deprecated('Use taskLogDescriptor instead')
const TaskLog$json = {
  '1': 'TaskLog',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '10': 'status'
    },
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'remarks',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'created_at',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
    {
      '1': 'created_by',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UserReference',
      '10': 'createdBy'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `TaskLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskLogDescriptor = $convert.base64Decode(
    'CgdUYXNrTG9nEg4KAmlkGAEgASgDUgJpZBI0CgZzdGF0dXMYAiABKA4yHC5oYXJib3VyLnR5cG'
    'VzLnYxLlRhc2tTdGF0dXNSBnN0YXR1cxIgCgtkZXNjcmlwdGlvbhgDIAEoCVILZGVzY3JpcHRp'
    'b24SHQoHcmVtYXJrcxgEIAEoCUgAUgdyZW1hcmtziAEBEjkKCmNyZWF0ZWRfYXQYBSABKAsyGi'
    '5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgljcmVhdGVkQXQSPgoKY3JlYXRlZF9ieRgGIAEo'
    'CzIfLmhhcmJvdXIudHlwZXMudjEuVXNlclJlZmVyZW5jZVIJY3JlYXRlZEJ5QgoKCF9yZW1hcm'
    'tz');
