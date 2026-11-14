// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/update_incident_log.proto.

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

@$core.Deprecated('Use updateIncidentLogDescriptor instead')
const UpdateIncidentLog$json = {
  '1': 'UpdateIncidentLog',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.IncidentStatus',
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
    {
      '1': 'image_replacement',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.incident.v1.IncidentLogImageReplacement',
      '10': 'imageReplacement'
    },
  ],
  '8': [
    {'1': '_status'},
    {'1': '_description'},
    {'1': '_remarks'},
  ],
};

/// Descriptor for `UpdateIncidentLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateIncidentLogDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVJbmNpZGVudExvZxJJCgZzdGF0dXMYASABKA4yIC5oYXJib3VyLnR5cGVzLnYxLk'
    'luY2lkZW50U3RhdHVzQgq6SAeCAQQQASAASABSBnN0YXR1c4gBARJECgtkZXNjcmlwdGlvbhgC'
    'IAEoCUIdukgachgQATIUKD9zKS4qW15bOnNwYWNlOl1dLipIAVILZGVzY3JpcHRpb26IAQESHQ'
    'oHcmVtYXJrcxgDIAEoCUgCUgdyZW1hcmtziAEBEl0KEWltYWdlX3JlcGxhY2VtZW50GAQgASgL'
    'MjAuaGFyYm91ci5pbmNpZGVudC52MS5JbmNpZGVudExvZ0ltYWdlUmVwbGFjZW1lbnRSEGltYW'
    'dlUmVwbGFjZW1lbnRCCQoHX3N0YXR1c0IOCgxfZGVzY3JpcHRpb25CCgoIX3JlbWFya3M=');

@$core.Deprecated('Use incidentLogImageReplacementDescriptor instead')
const IncidentLogImageReplacement$json = {
  '1': 'IncidentLogImageReplacement',
  '2': [
    {
      '1': 'items',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceAttachment',
      '10': 'items'
    },
  ],
};

/// Descriptor for `IncidentLogImageReplacement`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List incidentLogImageReplacementDescriptor =
    $convert.base64Decode(
        'ChtJbmNpZGVudExvZ0ltYWdlUmVwbGFjZW1lbnQSPwoFaXRlbXMYASADKAsyKS5oYXJib3VyLn'
        'R5cGVzLnYxLkltYWdlRXZpZGVuY2VBdHRhY2htZW50UgVpdGVtcw==');
