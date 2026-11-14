// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/append_incident_log.proto.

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

@$core.Deprecated('Use appendIncidentLogDescriptor instead')
const AppendIncidentLog$json = {
  '1': 'AppendIncidentLog',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.IncidentStatus',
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
    {
      '1': 'images',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceAttachment',
      '10': 'images'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `AppendIncidentLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendIncidentLogDescriptor = $convert.base64Decode(
    'ChFBcHBlbmRJbmNpZGVudExvZxJECgZzdGF0dXMYASABKA4yIC5oYXJib3VyLnR5cGVzLnYxLk'
    'luY2lkZW50U3RhdHVzQgq6SAeCAQQQASAAUgZzdGF0dXMSPwoLZGVzY3JpcHRpb24YAiABKAlC'
    'HbpIGnIYEAEyFCg/cykuKlteWzpzcGFjZTpdXS4qUgtkZXNjcmlwdGlvbhIdCgdyZW1hcmtzGA'
    'MgASgJSABSB3JlbWFya3OIAQESQQoGaW1hZ2VzGAQgAygLMikuaGFyYm91ci50eXBlcy52MS5J'
    'bWFnZUV2aWRlbmNlQXR0YWNobWVudFIGaW1hZ2VzQgoKCF9yZW1hcmtz');
