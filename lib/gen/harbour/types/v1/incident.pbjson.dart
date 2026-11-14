// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/incident.proto.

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

@$core.Deprecated('Use incidentStatusDescriptor instead')
const IncidentStatus$json = {
  '1': 'IncidentStatus',
  '2': [
    {'1': 'INCIDENT_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'INCIDENT_STATUS_OPEN', '2': 1},
    {'1': 'INCIDENT_STATUS_INVESTIGATING', '2': 2},
    {'1': 'INCIDENT_STATUS_RESOLVING', '2': 3},
    {'1': 'INCIDENT_STATUS_RESOLVED', '2': 4},
    {'1': 'INCIDENT_STATUS_NOT_PLANNED', '2': 5},
  ],
};

/// Descriptor for `IncidentStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List incidentStatusDescriptor = $convert.base64Decode(
    'Cg5JbmNpZGVudFN0YXR1cxIfChtJTkNJREVOVF9TVEFUVVNfVU5TUEVDSUZJRUQQABIYChRJTk'
    'NJREVOVF9TVEFUVVNfT1BFThABEiEKHUlOQ0lERU5UX1NUQVRVU19JTlZFU1RJR0FUSU5HEAIS'
    'HQoZSU5DSURFTlRfU1RBVFVTX1JFU09MVklORxADEhwKGElOQ0lERU5UX1NUQVRVU19SRVNPTF'
    'ZFRBAEEh8KG0lOQ0lERU5UX1NUQVRVU19OT1RfUExBTk5FRBAF');

@$core.Deprecated('Use incidentDescriptor instead')
const Incident$json = {
  '1': 'Incident',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'port',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '10': 'port'
    },
    {
      '1': 'berth',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '9': 0,
      '10': 'berth'
    },
    {
      '1': 'wharf',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '9': 0,
      '10': 'wharf'
    },
    {
      '1': 'terminal',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '9': 0,
      '10': 'terminal'
    },
    {
      '1': 'created_by',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UserReference',
      '10': 'createdBy'
    },
    {
      '1': 'created_at',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
  ],
  '8': [
    {'1': 'specific_location'},
  ],
};

/// Descriptor for `Incident`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List incidentDescriptor = $convert.base64Decode(
    'CghJbmNpZGVudBIOCgJpZBgBIAEoA1ICaWQSIAoLZGVzY3JpcHRpb24YAiABKAlSC2Rlc2NyaX'
    'B0aW9uEjcKBHBvcnQYAyABKAsyIy5oYXJib3VyLnR5cGVzLnYxLkxvY2F0aW9uUmVmZXJlbmNl'
    'UgRwb3J0EjsKBWJlcnRoGAQgASgLMiMuaGFyYm91ci50eXBlcy52MS5Mb2NhdGlvblJlZmVyZW'
    '5jZUgAUgViZXJ0aBI7CgV3aGFyZhgFIAEoCzIjLmhhcmJvdXIudHlwZXMudjEuTG9jYXRpb25S'
    'ZWZlcmVuY2VIAFIFd2hhcmYSQQoIdGVybWluYWwYBiABKAsyIy5oYXJib3VyLnR5cGVzLnYxLk'
    'xvY2F0aW9uUmVmZXJlbmNlSABSCHRlcm1pbmFsEj4KCmNyZWF0ZWRfYnkYByABKAsyHy5oYXJi'
    'b3VyLnR5cGVzLnYxLlVzZXJSZWZlcmVuY2VSCWNyZWF0ZWRCeRI5CgpjcmVhdGVkX2F0GAggAS'
    'gLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJY3JlYXRlZEF0QhMKEXNwZWNpZmljX2xv'
    'Y2F0aW9u');

@$core.Deprecated('Use incidentLogDescriptor instead')
const IncidentLog$json = {
  '1': 'IncidentLog',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.IncidentStatus',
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
      '1': 'images',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceReference',
      '10': 'images'
    },
    {
      '1': 'created_by',
      '3': 7,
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

/// Descriptor for `IncidentLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List incidentLogDescriptor = $convert.base64Decode(
    'CgtJbmNpZGVudExvZxIOCgJpZBgBIAEoA1ICaWQSOAoGc3RhdHVzGAIgASgOMiAuaGFyYm91ci'
    '50eXBlcy52MS5JbmNpZGVudFN0YXR1c1IGc3RhdHVzEiAKC2Rlc2NyaXB0aW9uGAMgASgJUgtk'
    'ZXNjcmlwdGlvbhIdCgdyZW1hcmtzGAQgASgJSABSB3JlbWFya3OIAQESOQoKY3JlYXRlZF9hdB'
    'gFIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCWNyZWF0ZWRBdBJACgZpbWFnZXMY'
    'BiADKAsyKC5oYXJib3VyLnR5cGVzLnYxLkltYWdlRXZpZGVuY2VSZWZlcmVuY2VSBmltYWdlcx'
    'I+CgpjcmVhdGVkX2J5GAcgASgLMh8uaGFyYm91ci50eXBlcy52MS5Vc2VyUmVmZXJlbmNlUglj'
    'cmVhdGVkQnlCCgoIX3JlbWFya3M=');
