// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/update_incident.proto.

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

@$core.Deprecated('Use updateIncidentDescriptor instead')
const UpdateIncident$json = {
  '1': 'UpdateIncident',
  '2': [
    {
      '1': 'description',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 1,
      '10': 'description',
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
    {'1': 'berth_id', '3': 3, '4': 1, '5': 3, '8': {}, '9': 0, '10': 'berthId'},
    {'1': 'wharf_id', '3': 4, '4': 1, '5': 3, '8': {}, '9': 0, '10': 'wharfId'},
    {
      '1': 'terminal_id',
      '3': 5,
      '4': 1,
      '5': 3,
      '8': {},
      '9': 0,
      '10': 'terminalId'
    },
    {
      '1': 'clear_specific_location',
      '3': 6,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'clearSpecificLocation'
    },
  ],
  '8': [
    {'1': 'specific_location_update'},
    {'1': '_description'},
    {'1': '_port_id'},
  ],
};

/// Descriptor for `UpdateIncident`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateIncidentDescriptor = $convert.base64Decode(
    'Cg5VcGRhdGVJbmNpZGVudBJECgtkZXNjcmlwdGlvbhgBIAEoCUIdukgachgQATIUKD9zKS4qW1'
    '5bOnNwYWNlOl1dLipIAVILZGVzY3JpcHRpb26IAQESJQoHcG9ydF9pZBgCIAEoA0IHukgEIgIg'
    'AEgCUgZwb3J0SWSIAQESJAoIYmVydGhfaWQYAyABKANCB7pIBCICIABIAFIHYmVydGhJZBIkCg'
    'h3aGFyZl9pZBgEIAEoA0IHukgEIgIgAEgAUgd3aGFyZklkEioKC3Rlcm1pbmFsX2lkGAUgASgD'
    'Qge6SAQiAiAASABSCnRlcm1pbmFsSWQSOAoXY2xlYXJfc3BlY2lmaWNfbG9jYXRpb24YBiABKA'
    'hIAFIVY2xlYXJTcGVjaWZpY0xvY2F0aW9uQhoKGHNwZWNpZmljX2xvY2F0aW9uX3VwZGF0ZUIO'
    'CgxfZGVzY3JpcHRpb25CCgoIX3BvcnRfaWQ=');
