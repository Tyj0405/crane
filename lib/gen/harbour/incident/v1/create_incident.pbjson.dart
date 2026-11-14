// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/create_incident.proto.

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

@$core.Deprecated('Use createIncidentDescriptor instead')
const CreateIncident$json = {
  '1': 'CreateIncident',
  '2': [
    {'1': 'description', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'description'},
    {'1': 'port_id', '3': 2, '4': 1, '5': 3, '8': {}, '10': 'portId'},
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
      '1': 'images',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceAttachment',
      '10': 'images'
    },
  ],
  '8': [
    {'1': 'specific_location_id'},
  ],
};

/// Descriptor for `CreateIncident`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createIncidentDescriptor = $convert.base64Decode(
    'Cg5DcmVhdGVJbmNpZGVudBI/CgtkZXNjcmlwdGlvbhgBIAEoCUIdukgachgQATIUKD9zKS4qW1'
    '5bOnNwYWNlOl1dLipSC2Rlc2NyaXB0aW9uEiAKB3BvcnRfaWQYAiABKANCB7pIBCICIABSBnBv'
    'cnRJZBIkCghiZXJ0aF9pZBgDIAEoA0IHukgEIgIgAEgAUgdiZXJ0aElkEiQKCHdoYXJmX2lkGA'
    'QgASgDQge6SAQiAiAASABSB3doYXJmSWQSKgoLdGVybWluYWxfaWQYBSABKANCB7pIBCICIABI'
    'AFIKdGVybWluYWxJZBJBCgZpbWFnZXMYBiADKAsyKS5oYXJib3VyLnR5cGVzLnYxLkltYWdlRX'
    'ZpZGVuY2VBdHRhY2htZW50UgZpbWFnZXNCFgoUc3BlY2lmaWNfbG9jYXRpb25faWQ=');

@$core.Deprecated('Use incidentImageInputDescriptor instead')
const IncidentImageInput$json = {
  '1': 'IncidentImageInput',
  '2': [
    {'1': 'file_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'fileId'},
    {
      '1': 'remarks',
      '3': 2,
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

/// Descriptor for `IncidentImageInput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List incidentImageInputDescriptor = $convert.base64Decode(
    'ChJJbmNpZGVudEltYWdlSW5wdXQSIAoHZmlsZV9pZBgBIAEoA0IHukgEIgIgAFIGZmlsZUlkEh'
    '0KB3JlbWFya3MYAiABKAlIAFIHcmVtYXJrc4gBAUIKCghfcmVtYXJrcw==');
