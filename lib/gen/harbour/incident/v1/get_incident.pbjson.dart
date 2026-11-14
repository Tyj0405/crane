// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/get_incident.proto.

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

@$core.Deprecated('Use incidentSummaryDescriptor instead')
const IncidentSummary$json = {
  '1': 'IncidentSummary',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Incident',
      '10': 'info'
    },
    {
      '1': 'latest_status',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.IncidentStatus',
      '10': 'latestStatus'
    },
    {'1': 'evidence_count', '3': 10, '4': 1, '5': 13, '10': 'evidenceCount'},
  ],
};

/// Descriptor for `IncidentSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List incidentSummaryDescriptor = $convert.base64Decode(
    'Cg9JbmNpZGVudFN1bW1hcnkSLgoEaW5mbxgBIAEoCzIaLmhhcmJvdXIudHlwZXMudjEuSW5jaW'
    'RlbnRSBGluZm8SRQoNbGF0ZXN0X3N0YXR1cxgJIAEoDjIgLmhhcmJvdXIudHlwZXMudjEuSW5j'
    'aWRlbnRTdGF0dXNSDGxhdGVzdFN0YXR1cxIlCg5ldmlkZW5jZV9jb3VudBgKIAEoDVINZXZpZG'
    'VuY2VDb3VudA==');

@$core.Deprecated('Use incidentDetailsDescriptor instead')
const IncidentDetails$json = {
  '1': 'IncidentDetails',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Incident',
      '10': 'info'
    },
    {
      '1': 'logs',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.IncidentLog',
      '10': 'logs'
    },
  ],
};

/// Descriptor for `IncidentDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List incidentDetailsDescriptor = $convert.base64Decode(
    'Cg9JbmNpZGVudERldGFpbHMSLgoEaW5mbxgBIAEoCzIaLmhhcmJvdXIudHlwZXMudjEuSW5jaW'
    'RlbnRSBGluZm8SMQoEbG9ncxgCIAMoCzIdLmhhcmJvdXIudHlwZXMudjEuSW5jaWRlbnRMb2dS'
    'BGxvZ3M=');
