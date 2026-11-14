// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/update_task.proto.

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

@$core.Deprecated('Use updateTaskDescriptor instead')
const UpdateTask$json = {
  '1': 'UpdateTask',
  '2': [
    {
      '1': 'assigned_user_id',
      '3': 1,
      '4': 1,
      '5': 3,
      '8': {},
      '9': 1,
      '10': 'assignedUserId',
      '17': true
    },
    {
      '1': 'port_id',
      '3': 2,
      '4': 1,
      '5': 3,
      '8': {},
      '9': 2,
      '10': 'portId',
      '17': true
    },
    {
      '1': 'name',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 3,
      '10': 'name',
      '17': true
    },
    {
      '1': 'description',
      '3': 4,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 4,
      '10': 'description',
      '17': true
    },
    {
      '1': 'start_at',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '8': {},
      '9': 0,
      '10': 'startAt'
    },
    {
      '1': 'clear_start_at',
      '3': 7,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'clearStartAt'
    },
    {
      '1': 'end_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '8': {},
      '10': 'endAt'
    },
  ],
  '8': [
    {'1': 'start_at_update'},
    {'1': '_assigned_user_id'},
    {'1': '_port_id'},
    {'1': '_name'},
    {'1': '_description'},
  ],
};

/// Descriptor for `UpdateTask`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTaskDescriptor = $convert.base64Decode(
    'CgpVcGRhdGVUYXNrEjYKEGFzc2lnbmVkX3VzZXJfaWQYASABKANCB7pIBCICIABIAVIOYXNzaW'
    'duZWRVc2VySWSIAQESJQoHcG9ydF9pZBgCIAEoA0IHukgEIgIgAEgCUgZwb3J0SWSIAQESNgoE'
    'bmFtZRgDIAEoCUIdukgachgQATIUKD9zKS4qW15bOnNwYWNlOl1dLipIA1IEbmFtZYgBARJECg'
    'tkZXNjcmlwdGlvbhgEIAEoCUIdukgachgQATIUKD9zKS4qW15bOnNwYWNlOl1dLipIBFILZGVz'
    'Y3JpcHRpb26IAQESPwoIc3RhcnRfYXQYBSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW'
    '1wQga6SAOyAQBIAFIHc3RhcnRBdBImCg5jbGVhcl9zdGFydF9hdBgHIAEoCEgAUgxjbGVhclN0'
    'YXJ0QXQSOQoGZW5kX2F0GAYgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcEIGukgDsg'
    'EAUgVlbmRBdEIRCg9zdGFydF9hdF91cGRhdGVCEwoRX2Fzc2lnbmVkX3VzZXJfaWRCCgoIX3Bv'
    'cnRfaWRCBwoFX25hbWVCDgoMX2Rlc2NyaXB0aW9u');
