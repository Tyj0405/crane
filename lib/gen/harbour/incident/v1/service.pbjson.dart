// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/service.proto.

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

import 'package:protobuf/well_known_types/google/protobuf/timestamp.pbjson.dart'
    as $9;

import '../../types/v1/file.pbjson.dart' as $10;
import '../../types/v1/incident.pbjson.dart' as $6;
import '../../types/v1/location.pbjson.dart' as $7;
import '../../types/v1/pagination.pbjson.dart' as $0;
import '../../types/v1/user.pbjson.dart' as $8;
import 'append_incident_log.pbjson.dart' as $4;
import 'create_incident.pbjson.dart' as $2;
import 'get_incident.pbjson.dart' as $1;
import 'update_incident.pbjson.dart' as $3;
import 'update_incident_log.pbjson.dart' as $5;

@$core.Deprecated('Use listIncidentsRequestDescriptor instead')
const ListIncidentsRequest$json = {
  '1': 'ListIncidentsRequest',
  '2': [
    {
      '1': 'query',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 0,
      '10': 'query',
      '17': true
    },
    {'1': 'port_id', '3': 2, '4': 3, '5': 3, '8': {}, '10': 'portId'},
    {
      '1': 'latest_status',
      '3': 3,
      '4': 3,
      '5': 14,
      '6': '.harbour.types.v1.IncidentStatus',
      '8': {},
      '10': 'latestStatus'
    },
    {
      '1': 'created_by_user_id',
      '3': 4,
      '4': 3,
      '5': 3,
      '8': {},
      '10': 'createdByUserId'
    },
    {
      '1': 'pagination',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationRequest',
      '10': 'pagination'
    },
  ],
  '8': [
    {'1': '_query'},
  ],
};

/// Descriptor for `ListIncidentsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listIncidentsRequestDescriptor = $convert.base64Decode(
    'ChRMaXN0SW5jaWRlbnRzUmVxdWVzdBIjCgVxdWVyeRgBIAEoCUIIukgFcgMYyAFIAFIFcXVlcn'
    'mIAQESJQoHcG9ydF9pZBgCIAMoA0IMukgJkgEGIgQiAiAAUgZwb3J0SWQSVgoNbGF0ZXN0X3N0'
    'YXR1cxgDIAMoDjIgLmhhcmJvdXIudHlwZXMudjEuSW5jaWRlbnRTdGF0dXNCD7pIDJIBCSIHgg'
    'EEEAEgAFIMbGF0ZXN0U3RhdHVzEjkKEmNyZWF0ZWRfYnlfdXNlcl9pZBgEIAMoA0IMukgJkgEG'
    'IgQiAiAAUg9jcmVhdGVkQnlVc2VySWQSQwoKcGFnaW5hdGlvbhgFIAEoCzIjLmhhcmJvdXIudH'
    'lwZXMudjEuUGFnaW5hdGlvblJlcXVlc3RSCnBhZ2luYXRpb25CCAoGX3F1ZXJ5');

@$core.Deprecated('Use listIncidentsResponseDescriptor instead')
const ListIncidentsResponse$json = {
  '1': 'ListIncidentsResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.incident.v1.IncidentSummary',
      '10': 'results'
    },
    {
      '1': 'pagination',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationResponse',
      '10': 'pagination'
    },
  ],
};

/// Descriptor for `ListIncidentsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listIncidentsResponseDescriptor = $convert.base64Decode(
    'ChVMaXN0SW5jaWRlbnRzUmVzcG9uc2USPgoHcmVzdWx0cxgBIAMoCzIkLmhhcmJvdXIuaW5jaW'
    'RlbnQudjEuSW5jaWRlbnRTdW1tYXJ5UgdyZXN1bHRzEkQKCnBhZ2luYXRpb24YAiABKAsyJC5o'
    'YXJib3VyLnR5cGVzLnYxLlBhZ2luYXRpb25SZXNwb25zZVIKcGFnaW5hdGlvbg==');

@$core.Deprecated('Use getIncidentRequestDescriptor instead')
const GetIncidentRequest$json = {
  '1': 'GetIncidentRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'id'},
  ],
};

/// Descriptor for `GetIncidentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getIncidentRequestDescriptor =
    $convert.base64Decode(
        'ChJHZXRJbmNpZGVudFJlcXVlc3QSFwoCaWQYASABKANCB7pIBCICIABSAmlk');

@$core.Deprecated('Use getIncidentResponseDescriptor instead')
const GetIncidentResponse$json = {
  '1': 'GetIncidentResponse',
  '2': [
    {
      '1': 'details',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.incident.v1.IncidentDetails',
      '10': 'details'
    },
  ],
};

/// Descriptor for `GetIncidentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getIncidentResponseDescriptor = $convert.base64Decode(
    'ChNHZXRJbmNpZGVudFJlc3BvbnNlEj4KB2RldGFpbHMYASABKAsyJC5oYXJib3VyLmluY2lkZW'
    '50LnYxLkluY2lkZW50RGV0YWlsc1IHZGV0YWlscw==');

@$core.Deprecated('Use createIncidentRequestDescriptor instead')
const CreateIncidentRequest$json = {
  '1': 'CreateIncidentRequest',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.incident.v1.CreateIncident',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `CreateIncidentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createIncidentRequestDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVJbmNpZGVudFJlcXVlc3QSPwoEaW5mbxgBIAEoCzIjLmhhcmJvdXIuaW5jaWRlbn'
    'QudjEuQ3JlYXRlSW5jaWRlbnRCBrpIA8gBAVIEaW5mbw==');

@$core.Deprecated('Use createIncidentResponseDescriptor instead')
const CreateIncidentResponse$json = {
  '1': 'CreateIncidentResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `CreateIncidentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createIncidentResponseDescriptor =
    $convert.base64Decode(
        'ChZDcmVhdGVJbmNpZGVudFJlc3BvbnNlEh0KCmNyZWF0ZWRfaWQYASABKANSCWNyZWF0ZWRJZA'
        '==');

@$core.Deprecated('Use updateIncidentRequestDescriptor instead')
const UpdateIncidentRequest$json = {
  '1': 'UpdateIncidentRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'id'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.incident.v1.UpdateIncident',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateIncidentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateIncidentRequestDescriptor = $convert.base64Decode(
    'ChVVcGRhdGVJbmNpZGVudFJlcXVlc3QSFwoCaWQYASABKANCB7pIBCICIABSAmlkEj8KBGluZm'
    '8YAiABKAsyIy5oYXJib3VyLmluY2lkZW50LnYxLlVwZGF0ZUluY2lkZW50Qga6SAPIAQFSBGlu'
    'Zm8=');

@$core.Deprecated('Use updateIncidentResponseDescriptor instead')
const UpdateIncidentResponse$json = {
  '1': 'UpdateIncidentResponse',
};

/// Descriptor for `UpdateIncidentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateIncidentResponseDescriptor =
    $convert.base64Decode('ChZVcGRhdGVJbmNpZGVudFJlc3BvbnNl');

@$core.Deprecated('Use deleteIncidentRequestDescriptor instead')
const DeleteIncidentRequest$json = {
  '1': 'DeleteIncidentRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'id'},
  ],
};

/// Descriptor for `DeleteIncidentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteIncidentRequestDescriptor =
    $convert.base64Decode(
        'ChVEZWxldGVJbmNpZGVudFJlcXVlc3QSFwoCaWQYASABKANCB7pIBCICIABSAmlk');

@$core.Deprecated('Use deleteIncidentResponseDescriptor instead')
const DeleteIncidentResponse$json = {
  '1': 'DeleteIncidentResponse',
};

/// Descriptor for `DeleteIncidentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteIncidentResponseDescriptor =
    $convert.base64Decode('ChZEZWxldGVJbmNpZGVudFJlc3BvbnNl');

@$core.Deprecated('Use appendIncidentLogRequestDescriptor instead')
const AppendIncidentLogRequest$json = {
  '1': 'AppendIncidentLogRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'id'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.incident.v1.AppendIncidentLog',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `AppendIncidentLogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendIncidentLogRequestDescriptor = $convert.base64Decode(
    'ChhBcHBlbmRJbmNpZGVudExvZ1JlcXVlc3QSFwoCaWQYASABKANCB7pIBCICIABSAmlkEkIKBG'
    'luZm8YAiABKAsyJi5oYXJib3VyLmluY2lkZW50LnYxLkFwcGVuZEluY2lkZW50TG9nQga6SAPI'
    'AQFSBGluZm8=');

@$core.Deprecated('Use appendIncidentLogResponseDescriptor instead')
const AppendIncidentLogResponse$json = {
  '1': 'AppendIncidentLogResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `AppendIncidentLogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendIncidentLogResponseDescriptor =
    $convert.base64Decode(
        'ChlBcHBlbmRJbmNpZGVudExvZ1Jlc3BvbnNlEh0KCmNyZWF0ZWRfaWQYASABKANSCWNyZWF0ZW'
        'RJZA==');

@$core.Deprecated('Use updateIncidentLogRequestDescriptor instead')
const UpdateIncidentLogRequest$json = {
  '1': 'UpdateIncidentLogRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'id'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.incident.v1.UpdateIncidentLog',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateIncidentLogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateIncidentLogRequestDescriptor = $convert.base64Decode(
    'ChhVcGRhdGVJbmNpZGVudExvZ1JlcXVlc3QSFwoCaWQYASABKANCB7pIBCICIABSAmlkEkIKBG'
    'luZm8YAiABKAsyJi5oYXJib3VyLmluY2lkZW50LnYxLlVwZGF0ZUluY2lkZW50TG9nQga6SAPI'
    'AQFSBGluZm8=');

@$core.Deprecated('Use updateIncidentLogResponseDescriptor instead')
const UpdateIncidentLogResponse$json = {
  '1': 'UpdateIncidentLogResponse',
};

/// Descriptor for `UpdateIncidentLogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateIncidentLogResponseDescriptor =
    $convert.base64Decode('ChlVcGRhdGVJbmNpZGVudExvZ1Jlc3BvbnNl');

@$core.Deprecated('Use removeIncidentLogRequestDescriptor instead')
const RemoveIncidentLogRequest$json = {
  '1': 'RemoveIncidentLogRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'id'},
  ],
};

/// Descriptor for `RemoveIncidentLogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeIncidentLogRequestDescriptor =
    $convert.base64Decode(
        'ChhSZW1vdmVJbmNpZGVudExvZ1JlcXVlc3QSFwoCaWQYASABKANCB7pIBCICIABSAmlk');

@$core.Deprecated('Use removeIncidentLogResponseDescriptor instead')
const RemoveIncidentLogResponse$json = {
  '1': 'RemoveIncidentLogResponse',
};

/// Descriptor for `RemoveIncidentLogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeIncidentLogResponseDescriptor =
    $convert.base64Decode('ChlSZW1vdmVJbmNpZGVudExvZ1Jlc3BvbnNl');

const $core.Map<$core.String, $core.dynamic> IncidentServiceBase$json = {
  '1': 'IncidentService',
  '2': [
    {
      '1': 'ListIncidents',
      '2': '.harbour.incident.v1.ListIncidentsRequest',
      '3': '.harbour.incident.v1.ListIncidentsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetIncident',
      '2': '.harbour.incident.v1.GetIncidentRequest',
      '3': '.harbour.incident.v1.GetIncidentResponse',
      '4': {'34': 1},
    },
    {
      '1': 'CreateIncident',
      '2': '.harbour.incident.v1.CreateIncidentRequest',
      '3': '.harbour.incident.v1.CreateIncidentResponse',
      '4': {}
    },
    {
      '1': 'UpdateIncident',
      '2': '.harbour.incident.v1.UpdateIncidentRequest',
      '3': '.harbour.incident.v1.UpdateIncidentResponse',
      '4': {}
    },
    {
      '1': 'DeleteIncident',
      '2': '.harbour.incident.v1.DeleteIncidentRequest',
      '3': '.harbour.incident.v1.DeleteIncidentResponse',
      '4': {}
    },
    {
      '1': 'AppendIncidentLog',
      '2': '.harbour.incident.v1.AppendIncidentLogRequest',
      '3': '.harbour.incident.v1.AppendIncidentLogResponse',
      '4': {}
    },
    {
      '1': 'UpdateIncidentLog',
      '2': '.harbour.incident.v1.UpdateIncidentLogRequest',
      '3': '.harbour.incident.v1.UpdateIncidentLogResponse',
      '4': {}
    },
    {
      '1': 'RemoveIncidentLog',
      '2': '.harbour.incident.v1.RemoveIncidentLogRequest',
      '3': '.harbour.incident.v1.RemoveIncidentLogResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use incidentServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    IncidentServiceBase$messageJson = {
  '.harbour.incident.v1.ListIncidentsRequest': ListIncidentsRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.incident.v1.ListIncidentsResponse': ListIncidentsResponse$json,
  '.harbour.incident.v1.IncidentSummary': $1.IncidentSummary$json,
  '.harbour.types.v1.Incident': $6.Incident$json,
  '.harbour.types.v1.LocationReference': $7.LocationReference$json,
  '.harbour.types.v1.UserReference': $8.UserReference$json,
  '.google.protobuf.Timestamp': $9.Timestamp$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.incident.v1.GetIncidentRequest': GetIncidentRequest$json,
  '.harbour.incident.v1.GetIncidentResponse': GetIncidentResponse$json,
  '.harbour.incident.v1.IncidentDetails': $1.IncidentDetails$json,
  '.harbour.types.v1.IncidentLog': $6.IncidentLog$json,
  '.harbour.types.v1.ImageEvidenceReference': $10.ImageEvidenceReference$json,
  '.harbour.types.v1.FileReference': $10.FileReference$json,
  '.harbour.incident.v1.CreateIncidentRequest': CreateIncidentRequest$json,
  '.harbour.incident.v1.CreateIncident': $2.CreateIncident$json,
  '.harbour.types.v1.ImageEvidenceAttachment': $10.ImageEvidenceAttachment$json,
  '.harbour.incident.v1.CreateIncidentResponse': CreateIncidentResponse$json,
  '.harbour.incident.v1.UpdateIncidentRequest': UpdateIncidentRequest$json,
  '.harbour.incident.v1.UpdateIncident': $3.UpdateIncident$json,
  '.harbour.incident.v1.UpdateIncidentResponse': UpdateIncidentResponse$json,
  '.harbour.incident.v1.DeleteIncidentRequest': DeleteIncidentRequest$json,
  '.harbour.incident.v1.DeleteIncidentResponse': DeleteIncidentResponse$json,
  '.harbour.incident.v1.AppendIncidentLogRequest':
      AppendIncidentLogRequest$json,
  '.harbour.incident.v1.AppendIncidentLog': $4.AppendIncidentLog$json,
  '.harbour.incident.v1.AppendIncidentLogResponse':
      AppendIncidentLogResponse$json,
  '.harbour.incident.v1.UpdateIncidentLogRequest':
      UpdateIncidentLogRequest$json,
  '.harbour.incident.v1.UpdateIncidentLog': $5.UpdateIncidentLog$json,
  '.harbour.incident.v1.IncidentLogImageReplacement':
      $5.IncidentLogImageReplacement$json,
  '.harbour.incident.v1.UpdateIncidentLogResponse':
      UpdateIncidentLogResponse$json,
  '.harbour.incident.v1.RemoveIncidentLogRequest':
      RemoveIncidentLogRequest$json,
  '.harbour.incident.v1.RemoveIncidentLogResponse':
      RemoveIncidentLogResponse$json,
};

/// Descriptor for `IncidentService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List incidentServiceDescriptor = $convert.base64Decode(
    'Cg9JbmNpZGVudFNlcnZpY2USawoNTGlzdEluY2lkZW50cxIpLmhhcmJvdXIuaW5jaWRlbnQudj'
    'EuTGlzdEluY2lkZW50c1JlcXVlc3QaKi5oYXJib3VyLmluY2lkZW50LnYxLkxpc3RJbmNpZGVu'
    'dHNSZXNwb25zZSIDkAIBEmUKC0dldEluY2lkZW50EicuaGFyYm91ci5pbmNpZGVudC52MS5HZX'
    'RJbmNpZGVudFJlcXVlc3QaKC5oYXJib3VyLmluY2lkZW50LnYxLkdldEluY2lkZW50UmVzcG9u'
    'c2UiA5ACARJrCg5DcmVhdGVJbmNpZGVudBIqLmhhcmJvdXIuaW5jaWRlbnQudjEuQ3JlYXRlSW'
    '5jaWRlbnRSZXF1ZXN0GisuaGFyYm91ci5pbmNpZGVudC52MS5DcmVhdGVJbmNpZGVudFJlc3Bv'
    'bnNlIgASawoOVXBkYXRlSW5jaWRlbnQSKi5oYXJib3VyLmluY2lkZW50LnYxLlVwZGF0ZUluY2'
    'lkZW50UmVxdWVzdBorLmhhcmJvdXIuaW5jaWRlbnQudjEuVXBkYXRlSW5jaWRlbnRSZXNwb25z'
    'ZSIAEmsKDkRlbGV0ZUluY2lkZW50EiouaGFyYm91ci5pbmNpZGVudC52MS5EZWxldGVJbmNpZG'
    'VudFJlcXVlc3QaKy5oYXJib3VyLmluY2lkZW50LnYxLkRlbGV0ZUluY2lkZW50UmVzcG9uc2Ui'
    'ABJ0ChFBcHBlbmRJbmNpZGVudExvZxItLmhhcmJvdXIuaW5jaWRlbnQudjEuQXBwZW5kSW5jaW'
    'RlbnRMb2dSZXF1ZXN0Gi4uaGFyYm91ci5pbmNpZGVudC52MS5BcHBlbmRJbmNpZGVudExvZ1Jl'
    'c3BvbnNlIgASdAoRVXBkYXRlSW5jaWRlbnRMb2cSLS5oYXJib3VyLmluY2lkZW50LnYxLlVwZG'
    'F0ZUluY2lkZW50TG9nUmVxdWVzdBouLmhhcmJvdXIuaW5jaWRlbnQudjEuVXBkYXRlSW5jaWRl'
    'bnRMb2dSZXNwb25zZSIAEnQKEVJlbW92ZUluY2lkZW50TG9nEi0uaGFyYm91ci5pbmNpZGVudC'
    '52MS5SZW1vdmVJbmNpZGVudExvZ1JlcXVlc3QaLi5oYXJib3VyLmluY2lkZW50LnYxLlJlbW92'
    'ZUluY2lkZW50TG9nUmVzcG9uc2UiAA==');
