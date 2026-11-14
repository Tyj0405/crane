// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/service.proto.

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

import 'package:protobuf/well_known_types/google/protobuf/struct.pbjson.dart'
    as $16;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pbjson.dart'
    as $5;

import '../../incident/v1/get_incident.pbjson.dart' as $6;
import '../../shipping/movement/v1/get_shipping_movement.pbjson.dart' as $7;
import '../../task/v1/get_task.pbjson.dart' as $8;
import '../../types/v1/cargo.pbjson.dart' as $14;
import '../../types/v1/dashboard.pbjson.dart' as $15;
import '../../types/v1/incident.pbjson.dart' as $10;
import '../../types/v1/location.pbjson.dart' as $4;
import '../../types/v1/pagination.pbjson.dart' as $0;
import '../../types/v1/shipping.pbjson.dart' as $12;
import '../../types/v1/task.pbjson.dart' as $9;
import '../../types/v1/user.pbjson.dart' as $11;
import '../../types/v1/vessel.pbjson.dart' as $13;
import 'create_dashboard.pbjson.dart' as $2;
import 'get_dashboard.pbjson.dart' as $1;
import 'update_dashboard.pbjson.dart' as $3;

@$core.Deprecated('Use getOperationalOverviewRequestDescriptor instead')
const GetOperationalOverviewRequest$json = {
  '1': 'GetOperationalOverviewRequest',
  '2': [
    {'1': 'port_id', '3': 1, '4': 1, '5': 3, '10': 'portId'},
    {
      '1': 'number_of_recents',
      '3': 2,
      '4': 1,
      '5': 13,
      '9': 0,
      '10': 'numberOfRecents',
      '17': true
    },
  ],
  '8': [
    {'1': '_number_of_recents'},
  ],
};

/// Descriptor for `GetOperationalOverviewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getOperationalOverviewRequestDescriptor =
    $convert.base64Decode(
        'Ch1HZXRPcGVyYXRpb25hbE92ZXJ2aWV3UmVxdWVzdBIXCgdwb3J0X2lkGAEgASgDUgZwb3J0SW'
        'QSLwoRbnVtYmVyX29mX3JlY2VudHMYAiABKA1IAFIPbnVtYmVyT2ZSZWNlbnRziAEBQhQKEl9u'
        'dW1iZXJfb2ZfcmVjZW50cw==');

@$core.Deprecated('Use getOperationalOverviewResponseDescriptor instead')
const GetOperationalOverviewResponse$json = {
  '1': 'GetOperationalOverviewResponse',
  '2': [
    {
      '1': 'overview',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.dashboard.v1.OperationalOverview',
      '10': 'overview'
    },
  ],
};

/// Descriptor for `GetOperationalOverviewResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getOperationalOverviewResponseDescriptor =
    $convert.base64Decode(
        'Ch5HZXRPcGVyYXRpb25hbE92ZXJ2aWV3UmVzcG9uc2USRQoIb3ZlcnZpZXcYASABKAsyKS5oYX'
        'Jib3VyLmRhc2hib2FyZC52MS5PcGVyYXRpb25hbE92ZXJ2aWV3UghvdmVydmlldw==');

@$core.Deprecated('Use listDashboardsRequestDescriptor instead')
const ListDashboardsRequest$json = {
  '1': 'ListDashboardsRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'query', '17': true},
    {'1': 'port_id', '3': 2, '4': 3, '5': 3, '10': 'portId'},
    {
      '1': 'created_by_user_id',
      '3': 3,
      '4': 3,
      '5': 3,
      '10': 'createdByUserId'
    },
    {
      '1': 'is_my_preference',
      '3': 4,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'isMyPreference',
      '17': true
    },
    {
      '1': 'is_port_default',
      '3': 5,
      '4': 1,
      '5': 8,
      '9': 2,
      '10': 'isPortDefault',
      '17': true
    },
    {
      '1': 'pagination',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationRequest',
      '10': 'pagination'
    },
  ],
  '8': [
    {'1': '_query'},
    {'1': '_is_my_preference'},
    {'1': '_is_port_default'},
  ],
};

/// Descriptor for `ListDashboardsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDashboardsRequestDescriptor = $convert.base64Decode(
    'ChVMaXN0RGFzaGJvYXJkc1JlcXVlc3QSGQoFcXVlcnkYASABKAlIAFIFcXVlcnmIAQESFwoHcG'
    '9ydF9pZBgCIAMoA1IGcG9ydElkEisKEmNyZWF0ZWRfYnlfdXNlcl9pZBgDIAMoA1IPY3JlYXRl'
    'ZEJ5VXNlcklkEi0KEGlzX215X3ByZWZlcmVuY2UYBCABKAhIAVIOaXNNeVByZWZlcmVuY2WIAQ'
    'ESKwoPaXNfcG9ydF9kZWZhdWx0GAUgASgISAJSDWlzUG9ydERlZmF1bHSIAQESQwoKcGFnaW5h'
    'dGlvbhgGIAEoCzIjLmhhcmJvdXIudHlwZXMudjEuUGFnaW5hdGlvblJlcXVlc3RSCnBhZ2luYX'
    'Rpb25CCAoGX3F1ZXJ5QhMKEV9pc19teV9wcmVmZXJlbmNlQhIKEF9pc19wb3J0X2RlZmF1bHQ=');

@$core.Deprecated('Use listDashboardsResponseDescriptor instead')
const ListDashboardsResponse$json = {
  '1': 'ListDashboardsResponse',
  '2': [
    {
      '1': 'details',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.dashboard.v1.DashboardSummary',
      '10': 'details'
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

/// Descriptor for `ListDashboardsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDashboardsResponseDescriptor = $convert.base64Decode(
    'ChZMaXN0RGFzaGJvYXJkc1Jlc3BvbnNlEkAKB2RldGFpbHMYASADKAsyJi5oYXJib3VyLmRhc2'
    'hib2FyZC52MS5EYXNoYm9hcmRTdW1tYXJ5UgdkZXRhaWxzEkQKCnBhZ2luYXRpb24YAiABKAsy'
    'JC5oYXJib3VyLnR5cGVzLnYxLlBhZ2luYXRpb25SZXNwb25zZVIKcGFnaW5hdGlvbg==');

@$core.Deprecated('Use getDashboardRequestDescriptor instead')
const GetDashboardRequest$json = {
  '1': 'GetDashboardRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
  ],
};

/// Descriptor for `GetDashboardRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDashboardRequestDescriptor = $convert
    .base64Decode('ChNHZXREYXNoYm9hcmRSZXF1ZXN0Eg4KAmlkGAEgASgDUgJpZA==');

@$core.Deprecated('Use getDashboardResponseDescriptor instead')
const GetDashboardResponse$json = {
  '1': 'GetDashboardResponse',
  '2': [
    {
      '1': 'details',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.dashboard.v1.DashboardDetails',
      '10': 'details'
    },
  ],
};

/// Descriptor for `GetDashboardResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDashboardResponseDescriptor = $convert.base64Decode(
    'ChRHZXREYXNoYm9hcmRSZXNwb25zZRJACgdkZXRhaWxzGAEgASgLMiYuaGFyYm91ci5kYXNoYm'
    '9hcmQudjEuRGFzaGJvYXJkRGV0YWlsc1IHZGV0YWlscw==');

@$core.Deprecated('Use createDashboardRequestDescriptor instead')
const CreateDashboardRequest$json = {
  '1': 'CreateDashboardRequest',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.dashboard.v1.CreateDashboard',
      '10': 'info'
    },
  ],
};

/// Descriptor for `CreateDashboardRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDashboardRequestDescriptor =
    $convert.base64Decode(
        'ChZDcmVhdGVEYXNoYm9hcmRSZXF1ZXN0EjkKBGluZm8YASABKAsyJS5oYXJib3VyLmRhc2hib2'
        'FyZC52MS5DcmVhdGVEYXNoYm9hcmRSBGluZm8=');

@$core.Deprecated('Use createDashboardResponseDescriptor instead')
const CreateDashboardResponse$json = {
  '1': 'CreateDashboardResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `CreateDashboardResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDashboardResponseDescriptor =
    $convert.base64Decode(
        'ChdDcmVhdGVEYXNoYm9hcmRSZXNwb25zZRIdCgpjcmVhdGVkX2lkGAEgASgDUgljcmVhdGVkSW'
        'Q=');

@$core.Deprecated('Use updateDashboardRequestDescriptor instead')
const UpdateDashboardRequest$json = {
  '1': 'UpdateDashboardRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.dashboard.v1.UpdateDashboard',
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateDashboardRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDashboardRequestDescriptor =
    $convert.base64Decode(
        'ChZVcGRhdGVEYXNoYm9hcmRSZXF1ZXN0Eg4KAmlkGAEgASgDUgJpZBI5CgRpbmZvGAIgASgLMi'
        'UuaGFyYm91ci5kYXNoYm9hcmQudjEuVXBkYXRlRGFzaGJvYXJkUgRpbmZv');

@$core.Deprecated('Use updateDashboardResponseDescriptor instead')
const UpdateDashboardResponse$json = {
  '1': 'UpdateDashboardResponse',
};

/// Descriptor for `UpdateDashboardResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDashboardResponseDescriptor =
    $convert.base64Decode('ChdVcGRhdGVEYXNoYm9hcmRSZXNwb25zZQ==');

@$core.Deprecated('Use setMyDashboardPreferenceRequestDescriptor instead')
const SetMyDashboardPreferenceRequest$json = {
  '1': 'SetMyDashboardPreferenceRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'state', '3': 2, '4': 1, '5': 8, '10': 'state'},
  ],
};

/// Descriptor for `SetMyDashboardPreferenceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMyDashboardPreferenceRequestDescriptor =
    $convert.base64Decode(
        'Ch9TZXRNeURhc2hib2FyZFByZWZlcmVuY2VSZXF1ZXN0Eg4KAmlkGAEgASgDUgJpZBIUCgVzdG'
        'F0ZRgCIAEoCFIFc3RhdGU=');

@$core.Deprecated('Use setMyDashboardPreferenceResponseDescriptor instead')
const SetMyDashboardPreferenceResponse$json = {
  '1': 'SetMyDashboardPreferenceResponse',
};

/// Descriptor for `SetMyDashboardPreferenceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMyDashboardPreferenceResponseDescriptor =
    $convert.base64Decode('CiBTZXRNeURhc2hib2FyZFByZWZlcmVuY2VSZXNwb25zZQ==');

@$core.Deprecated(
    'Use setPortDefaultDashboardPreferenceRequestDescriptor instead')
const SetPortDefaultDashboardPreferenceRequest$json = {
  '1': 'SetPortDefaultDashboardPreferenceRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'state', '3': 2, '4': 1, '5': 8, '10': 'state'},
  ],
};

/// Descriptor for `SetPortDefaultDashboardPreferenceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPortDefaultDashboardPreferenceRequestDescriptor =
    $convert.base64Decode(
        'CihTZXRQb3J0RGVmYXVsdERhc2hib2FyZFByZWZlcmVuY2VSZXF1ZXN0Eg4KAmlkGAEgASgDUg'
        'JpZBIUCgVzdGF0ZRgCIAEoCFIFc3RhdGU=');

@$core.Deprecated(
    'Use setPortDefaultDashboardPreferenceResponseDescriptor instead')
const SetPortDefaultDashboardPreferenceResponse$json = {
  '1': 'SetPortDefaultDashboardPreferenceResponse',
};

/// Descriptor for `SetPortDefaultDashboardPreferenceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List
    setPortDefaultDashboardPreferenceResponseDescriptor = $convert.base64Decode(
        'CilTZXRQb3J0RGVmYXVsdERhc2hib2FyZFByZWZlcmVuY2VSZXNwb25zZQ==');

@$core.Deprecated('Use operationalOverviewDescriptor instead')
const OperationalOverview$json = {
  '1': 'OperationalOverview',
  '2': [
    {
      '1': 'port',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.LocationReference',
      '10': 'port'
    },
    {
      '1': 'generated_at',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'generatedAt'
    },
    {
      '1': 'open_incident_count',
      '3': 3,
      '4': 1,
      '5': 4,
      '10': 'openIncidentCount'
    },
    {
      '1': 'total_incident_count',
      '3': 4,
      '4': 1,
      '5': 4,
      '10': 'totalIncidentCount'
    },
    {'1': 'active_task_count', '3': 5, '4': 1, '5': 4, '10': 'activeTaskCount'},
    {'1': 'total_task_count', '3': 6, '4': 1, '5': 4, '10': 'totalTaskCount'},
    {
      '1': 'cargo_record_count',
      '3': 7,
      '4': 1,
      '5': 4,
      '10': 'cargoRecordCount'
    },
    {
      '1': 'shipping_movement_count',
      '3': 8,
      '4': 1,
      '5': 4,
      '10': 'shippingMovementCount'
    },
    {
      '1': 'recent_incidents',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.harbour.incident.v1.IncidentSummary',
      '10': 'recentIncidents'
    },
    {
      '1': 'task_status_counts',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.harbour.dashboard.v1.TaskStatusCount',
      '10': 'taskStatusCounts'
    },
    {
      '1': 'latest_shipping_movements',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.ShippingMovementSummary',
      '10': 'latestShippingMovements'
    },
    {
      '1': 'recent_activities',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.harbour.dashboard.v1.OperationalActivity',
      '10': 'recentActivities'
    },
  ],
};

/// Descriptor for `OperationalOverview`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List operationalOverviewDescriptor = $convert.base64Decode(
    'ChNPcGVyYXRpb25hbE92ZXJ2aWV3EjcKBHBvcnQYASABKAsyIy5oYXJib3VyLnR5cGVzLnYxLk'
    'xvY2F0aW9uUmVmZXJlbmNlUgRwb3J0Ej0KDGdlbmVyYXRlZF9hdBgCIAEoCzIaLmdvb2dsZS5w'
    'cm90b2J1Zi5UaW1lc3RhbXBSC2dlbmVyYXRlZEF0Ei4KE29wZW5faW5jaWRlbnRfY291bnQYAy'
    'ABKARSEW9wZW5JbmNpZGVudENvdW50EjAKFHRvdGFsX2luY2lkZW50X2NvdW50GAQgASgEUhJ0'
    'b3RhbEluY2lkZW50Q291bnQSKgoRYWN0aXZlX3Rhc2tfY291bnQYBSABKARSD2FjdGl2ZVRhc2'
    'tDb3VudBIoChB0b3RhbF90YXNrX2NvdW50GAYgASgEUg50b3RhbFRhc2tDb3VudBIsChJjYXJn'
    'b19yZWNvcmRfY291bnQYByABKARSEGNhcmdvUmVjb3JkQ291bnQSNgoXc2hpcHBpbmdfbW92ZW'
    '1lbnRfY291bnQYCCABKARSFXNoaXBwaW5nTW92ZW1lbnRDb3VudBJPChByZWNlbnRfaW5jaWRl'
    'bnRzGAkgAygLMiQuaGFyYm91ci5pbmNpZGVudC52MS5JbmNpZGVudFN1bW1hcnlSD3JlY2VudE'
    'luY2lkZW50cxJTChJ0YXNrX3N0YXR1c19jb3VudHMYCiADKAsyJS5oYXJib3VyLmRhc2hib2Fy'
    'ZC52MS5UYXNrU3RhdHVzQ291bnRSEHRhc2tTdGF0dXNDb3VudHMScQoZbGF0ZXN0X3NoaXBwaW'
    '5nX21vdmVtZW50cxgLIAMoCzI1LmhhcmJvdXIuc2hpcHBpbmcubW92ZW1lbnQudjEuU2hpcHBp'
    'bmdNb3ZlbWVudFN1bW1hcnlSF2xhdGVzdFNoaXBwaW5nTW92ZW1lbnRzElYKEXJlY2VudF9hY3'
    'Rpdml0aWVzGAwgAygLMikuaGFyYm91ci5kYXNoYm9hcmQudjEuT3BlcmF0aW9uYWxBY3Rpdml0'
    'eVIQcmVjZW50QWN0aXZpdGllcw==');

@$core.Deprecated('Use taskStatusCountDescriptor instead')
const TaskStatusCount$json = {
  '1': 'TaskStatusCount',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '10': 'status'
    },
    {'1': 'count', '3': 2, '4': 1, '5': 4, '10': 'count'},
  ],
};

/// Descriptor for `TaskStatusCount`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskStatusCountDescriptor = $convert.base64Decode(
    'Cg9UYXNrU3RhdHVzQ291bnQSNAoGc3RhdHVzGAEgASgOMhwuaGFyYm91ci50eXBlcy52MS5UYX'
    'NrU3RhdHVzUgZzdGF0dXMSFAoFY291bnQYAiABKARSBWNvdW50');

@$core.Deprecated('Use operationalActivityDescriptor instead')
const OperationalActivity$json = {
  '1': 'OperationalActivity',
  '2': [
    {
      '1': 'incident',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.incident.v1.IncidentSummary',
      '9': 0,
      '10': 'incident'
    },
    {
      '1': 'task',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.task.v1.TaskSummary',
      '9': 0,
      '10': 'task'
    },
    {
      '1': 'cargo_movement',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.shipping.movement.v1.ShippingMovementSummary',
      '9': 0,
      '10': 'cargoMovement'
    },
    {
      '1': 'occurred_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'occurredAt'
    },
  ],
  '8': [
    {'1': 'record'},
  ],
};

/// Descriptor for `OperationalActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List operationalActivityDescriptor = $convert.base64Decode(
    'ChNPcGVyYXRpb25hbEFjdGl2aXR5EkIKCGluY2lkZW50GAEgASgLMiQuaGFyYm91ci5pbmNpZG'
    'VudC52MS5JbmNpZGVudFN1bW1hcnlIAFIIaW5jaWRlbnQSMgoEdGFzaxgCIAEoCzIcLmhhcmJv'
    'dXIudGFzay52MS5UYXNrU3VtbWFyeUgAUgR0YXNrEl4KDmNhcmdvX21vdmVtZW50GAMgASgLMj'
    'UuaGFyYm91ci5zaGlwcGluZy5tb3ZlbWVudC52MS5TaGlwcGluZ01vdmVtZW50U3VtbWFyeUgA'
    'Ug1jYXJnb01vdmVtZW50EjsKC29jY3VycmVkX2F0GAQgASgLMhouZ29vZ2xlLnByb3RvYnVmLl'
    'RpbWVzdGFtcFIKb2NjdXJyZWRBdEIICgZyZWNvcmQ=');

const $core.Map<$core.String, $core.dynamic> UserDashboardServiceBase$json = {
  '1': 'UserDashboardService',
  '2': [
    {
      '1': 'GetOperationalOverview',
      '2': '.harbour.dashboard.v1.GetOperationalOverviewRequest',
      '3': '.harbour.dashboard.v1.GetOperationalOverviewResponse',
      '4': {'34': 1},
    },
    {
      '1': 'SetMyDashboardPreference',
      '2': '.harbour.dashboard.v1.SetMyDashboardPreferenceRequest',
      '3': '.harbour.dashboard.v1.SetMyDashboardPreferenceResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use userDashboardServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    UserDashboardServiceBase$messageJson = {
  '.harbour.dashboard.v1.GetOperationalOverviewRequest':
      GetOperationalOverviewRequest$json,
  '.harbour.dashboard.v1.GetOperationalOverviewResponse':
      GetOperationalOverviewResponse$json,
  '.harbour.dashboard.v1.OperationalOverview': OperationalOverview$json,
  '.harbour.types.v1.LocationReference': $4.LocationReference$json,
  '.google.protobuf.Timestamp': $5.Timestamp$json,
  '.harbour.incident.v1.IncidentSummary': $6.IncidentSummary$json,
  '.harbour.types.v1.Incident': $10.Incident$json,
  '.harbour.types.v1.UserReference': $11.UserReference$json,
  '.harbour.dashboard.v1.TaskStatusCount': TaskStatusCount$json,
  '.harbour.shipping.movement.v1.ShippingMovementSummary':
      $7.ShippingMovementSummary$json,
  '.harbour.types.v1.ShippingMovement': $12.ShippingMovement$json,
  '.harbour.types.v1.VesselReference': $13.VesselReference$json,
  '.harbour.types.v1.CargoReference': $14.CargoReference$json,
  '.harbour.dashboard.v1.OperationalActivity': OperationalActivity$json,
  '.harbour.task.v1.TaskSummary': $8.TaskSummary$json,
  '.harbour.types.v1.Task': $9.Task$json,
  '.harbour.dashboard.v1.SetMyDashboardPreferenceRequest':
      SetMyDashboardPreferenceRequest$json,
  '.harbour.dashboard.v1.SetMyDashboardPreferenceResponse':
      SetMyDashboardPreferenceResponse$json,
};

/// Descriptor for `UserDashboardService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List userDashboardServiceDescriptor = $convert.base64Decode(
    'ChRVc2VyRGFzaGJvYXJkU2VydmljZRKIAQoWR2V0T3BlcmF0aW9uYWxPdmVydmlldxIzLmhhcm'
    'JvdXIuZGFzaGJvYXJkLnYxLkdldE9wZXJhdGlvbmFsT3ZlcnZpZXdSZXF1ZXN0GjQuaGFyYm91'
    'ci5kYXNoYm9hcmQudjEuR2V0T3BlcmF0aW9uYWxPdmVydmlld1Jlc3BvbnNlIgOQAgESiwEKGF'
    'NldE15RGFzaGJvYXJkUHJlZmVyZW5jZRI1LmhhcmJvdXIuZGFzaGJvYXJkLnYxLlNldE15RGFz'
    'aGJvYXJkUHJlZmVyZW5jZVJlcXVlc3QaNi5oYXJib3VyLmRhc2hib2FyZC52MS5TZXRNeURhc2'
    'hib2FyZFByZWZlcmVuY2VSZXNwb25zZSIA');

const $core.Map<$core.String, $core.dynamic> DashboardServiceBase$json = {
  '1': 'DashboardService',
  '2': [
    {
      '1': 'ListDashboards',
      '2': '.harbour.dashboard.v1.ListDashboardsRequest',
      '3': '.harbour.dashboard.v1.ListDashboardsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetDashboard',
      '2': '.harbour.dashboard.v1.GetDashboardRequest',
      '3': '.harbour.dashboard.v1.GetDashboardResponse',
      '4': {'34': 1},
    },
    {
      '1': 'CreateDashboard',
      '2': '.harbour.dashboard.v1.CreateDashboardRequest',
      '3': '.harbour.dashboard.v1.CreateDashboardResponse',
      '4': {}
    },
    {
      '1': 'UpdateDashboard',
      '2': '.harbour.dashboard.v1.UpdateDashboardRequest',
      '3': '.harbour.dashboard.v1.UpdateDashboardResponse',
      '4': {}
    },
    {
      '1': 'SetPortDefaultDashboardPreference',
      '2': '.harbour.dashboard.v1.SetPortDefaultDashboardPreferenceRequest',
      '3': '.harbour.dashboard.v1.SetPortDefaultDashboardPreferenceResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use dashboardServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    DashboardServiceBase$messageJson = {
  '.harbour.dashboard.v1.ListDashboardsRequest': ListDashboardsRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.dashboard.v1.ListDashboardsResponse': ListDashboardsResponse$json,
  '.harbour.dashboard.v1.DashboardSummary': $1.DashboardSummary$json,
  '.harbour.types.v1.Dashboard': $15.Dashboard$json,
  '.harbour.types.v1.LocationReference': $4.LocationReference$json,
  '.harbour.types.v1.UserReference': $11.UserReference$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.dashboard.v1.GetDashboardRequest': GetDashboardRequest$json,
  '.harbour.dashboard.v1.GetDashboardResponse': GetDashboardResponse$json,
  '.harbour.dashboard.v1.DashboardDetails': $1.DashboardDetails$json,
  '.harbour.types.v1.DashboardLayout': $15.DashboardLayout$json,
  '.google.protobuf.Struct': $16.Struct$json,
  '.google.protobuf.Struct.FieldsEntry': $16.Struct_FieldsEntry$json,
  '.google.protobuf.Value': $16.Value$json,
  '.google.protobuf.ListValue': $16.ListValue$json,
  '.harbour.dashboard.v1.CreateDashboardRequest': CreateDashboardRequest$json,
  '.harbour.dashboard.v1.CreateDashboard': $2.CreateDashboard$json,
  '.harbour.dashboard.v1.DashboardLayoutInput': $2.DashboardLayoutInput$json,
  '.harbour.dashboard.v1.CreateDashboardResponse': CreateDashboardResponse$json,
  '.harbour.dashboard.v1.UpdateDashboardRequest': UpdateDashboardRequest$json,
  '.harbour.dashboard.v1.UpdateDashboard': $3.UpdateDashboard$json,
  '.harbour.dashboard.v1.UpdateDashboardResponse': UpdateDashboardResponse$json,
  '.harbour.dashboard.v1.SetPortDefaultDashboardPreferenceRequest':
      SetPortDefaultDashboardPreferenceRequest$json,
  '.harbour.dashboard.v1.SetPortDefaultDashboardPreferenceResponse':
      SetPortDefaultDashboardPreferenceResponse$json,
};

/// Descriptor for `DashboardService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List dashboardServiceDescriptor = $convert.base64Decode(
    'ChBEYXNoYm9hcmRTZXJ2aWNlEnAKDkxpc3REYXNoYm9hcmRzEisuaGFyYm91ci5kYXNoYm9hcm'
    'QudjEuTGlzdERhc2hib2FyZHNSZXF1ZXN0GiwuaGFyYm91ci5kYXNoYm9hcmQudjEuTGlzdERh'
    'c2hib2FyZHNSZXNwb25zZSIDkAIBEmoKDEdldERhc2hib2FyZBIpLmhhcmJvdXIuZGFzaGJvYX'
    'JkLnYxLkdldERhc2hib2FyZFJlcXVlc3QaKi5oYXJib3VyLmRhc2hib2FyZC52MS5HZXREYXNo'
    'Ym9hcmRSZXNwb25zZSIDkAIBEnAKD0NyZWF0ZURhc2hib2FyZBIsLmhhcmJvdXIuZGFzaGJvYX'
    'JkLnYxLkNyZWF0ZURhc2hib2FyZFJlcXVlc3QaLS5oYXJib3VyLmRhc2hib2FyZC52MS5DcmVh'
    'dGVEYXNoYm9hcmRSZXNwb25zZSIAEnAKD1VwZGF0ZURhc2hib2FyZBIsLmhhcmJvdXIuZGFzaG'
    'JvYXJkLnYxLlVwZGF0ZURhc2hib2FyZFJlcXVlc3QaLS5oYXJib3VyLmRhc2hib2FyZC52MS5V'
    'cGRhdGVEYXNoYm9hcmRSZXNwb25zZSIAEqYBCiFTZXRQb3J0RGVmYXVsdERhc2hib2FyZFByZW'
    'ZlcmVuY2USPi5oYXJib3VyLmRhc2hib2FyZC52MS5TZXRQb3J0RGVmYXVsdERhc2hib2FyZFBy'
    'ZWZlcmVuY2VSZXF1ZXN0Gj8uaGFyYm91ci5kYXNoYm9hcmQudjEuU2V0UG9ydERlZmF1bHREYX'
    'NoYm9hcmRQcmVmZXJlbmNlUmVzcG9uc2UiAA==');
