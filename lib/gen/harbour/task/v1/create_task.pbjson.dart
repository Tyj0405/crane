// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/create_task.proto.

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

@$core.Deprecated('Use createTaskDescriptor instead')
const CreateTask$json = {
  '1': 'CreateTask',
  '2': [
    {
      '1': 'assigned_user_id',
      '3': 1,
      '4': 1,
      '5': 3,
      '8': {},
      '10': 'assignedUserId'
    },
    {'1': 'port_id', '3': 2, '4': 1, '5': 3, '8': {}, '10': 'portId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '8': {}, '10': 'name'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'description'},
    {
      '1': 'start_at',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '8': {},
      '10': 'startAt'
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
  '7': {},
};

/// Descriptor for `CreateTask`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTaskDescriptor = $convert.base64Decode(
    'CgpDcmVhdGVUYXNrEjEKEGFzc2lnbmVkX3VzZXJfaWQYASABKANCB7pIBCICIABSDmFzc2lnbm'
    'VkVXNlcklkEiAKB3BvcnRfaWQYAiABKANCB7pIBCICIABSBnBvcnRJZBIxCgRuYW1lGAMgASgJ'
    'Qh26SBpyGBABMhQoP3MpLipbXls6c3BhY2U6XV0uKlIEbmFtZRI/CgtkZXNjcmlwdGlvbhgEIA'
    'EoCUIdukgachgQATIUKD9zKS4qW15bOnNwYWNlOl1dLipSC2Rlc2NyaXB0aW9uEj0KCHN0YXJ0'
    'X2F0GAUgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcEIGukgDsgEAUgdzdGFydEF0Ej'
    'wKBmVuZF9hdBgGIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBCCbpIBsgBAbIBAFIF'
    'ZW5kQXQ6jAG6SIgBGoUBCht0YXNrLmNyZWF0ZS5lbmRfYWZ0ZXJfc3RhcnQSHWVuZF9hdCBtdX'
    'N0IGJlIGFmdGVyIHN0YXJ0X2F0GkchaGFzKHRoaXMuc3RhcnRfYXQpIHx8ICFoYXModGhpcy5l'
    'bmRfYXQpIHx8IHRoaXMuZW5kX2F0ID4gdGhpcy5zdGFydF9hdA==');
