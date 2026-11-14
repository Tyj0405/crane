// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/service.proto.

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
    as $2;

import '../../types/v1/location.pbjson.dart' as $9;
import '../../types/v1/pagination.pbjson.dart' as $0;
import '../../types/v1/task.pbjson.dart' as $7;
import '../../types/v1/user.pbjson.dart' as $8;
import 'append_task_log.pbjson.dart' as $5;
import 'create_task.pbjson.dart' as $3;
import 'get_task.pbjson.dart' as $1;
import 'update_task.pbjson.dart' as $4;
import 'update_task_log.pbjson.dart' as $6;

@$core.Deprecated('Use listTasksRequestDescriptor instead')
const ListTasksRequest$json = {
  '1': 'ListTasksRequest',
  '2': [
    {
      '1': 'query',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 0,
      '10': 'query',
      '17': true
    },
    {'1': 'port_id', '3': 1, '4': 3, '5': 3, '8': {}, '10': 'portId'},
    {
      '1': 'latest_status',
      '3': 2,
      '4': 3,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '8': {},
      '10': 'latestStatus'
    },
    {
      '1': 'assigned_user_id',
      '3': 4,
      '4': 3,
      '5': 3,
      '8': {},
      '10': 'assignedUserId'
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

/// Descriptor for `ListTasksRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTasksRequestDescriptor = $convert.base64Decode(
    'ChBMaXN0VGFza3NSZXF1ZXN0EiMKBXF1ZXJ5GAMgASgJQgi6SAVyAxjIAUgAUgVxdWVyeYgBAR'
    'IlCgdwb3J0X2lkGAEgAygDQgy6SAmSAQYiBCICIABSBnBvcnRJZBJSCg1sYXRlc3Rfc3RhdHVz'
    'GAIgAygOMhwuaGFyYm91ci50eXBlcy52MS5UYXNrU3RhdHVzQg+6SAySAQkiB4IBBBABIABSDG'
    'xhdGVzdFN0YXR1cxI2ChBhc3NpZ25lZF91c2VyX2lkGAQgAygDQgy6SAmSAQYiBCICIABSDmFz'
    'c2lnbmVkVXNlcklkEkMKCnBhZ2luYXRpb24YBSABKAsyIy5oYXJib3VyLnR5cGVzLnYxLlBhZ2'
    'luYXRpb25SZXF1ZXN0UgpwYWdpbmF0aW9uQggKBl9xdWVyeQ==');

@$core.Deprecated('Use listTasksResponseDescriptor instead')
const ListTasksResponse$json = {
  '1': 'ListTasksResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.task.v1.TaskSummary',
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

/// Descriptor for `ListTasksResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTasksResponseDescriptor = $convert.base64Decode(
    'ChFMaXN0VGFza3NSZXNwb25zZRI2CgdyZXN1bHRzGAEgAygLMhwuaGFyYm91ci50YXNrLnYxLl'
    'Rhc2tTdW1tYXJ5UgdyZXN1bHRzEkQKCnBhZ2luYXRpb24YAiABKAsyJC5oYXJib3VyLnR5cGVz'
    'LnYxLlBhZ2luYXRpb25SZXNwb25zZVIKcGFnaW5hdGlvbg==');

@$core.Deprecated('Use listTaskCalendarRequestDescriptor instead')
const ListTaskCalendarRequest$json = {
  '1': 'ListTaskCalendarRequest',
  '2': [
    {
      '1': 'range_start',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '8': {},
      '10': 'rangeStart'
    },
    {
      '1': 'range_end',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '8': {},
      '10': 'rangeEnd'
    },
    {'1': 'port_id', '3': 3, '4': 3, '5': 3, '8': {}, '10': 'portId'},
    {
      '1': 'latest_status',
      '3': 4,
      '4': 3,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '8': {},
      '10': 'latestStatus'
    },
    {
      '1': 'assigned_user_id',
      '3': 5,
      '4': 3,
      '5': 3,
      '8': {},
      '10': 'assignedUserId'
    },
    {
      '1': 'query',
      '3': 6,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 0,
      '10': 'query',
      '17': true
    },
  ],
  '7': {},
  '8': [
    {'1': '_query'},
  ],
};

/// Descriptor for `ListTaskCalendarRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTaskCalendarRequestDescriptor = $convert.base64Decode(
    'ChdMaXN0VGFza0NhbGVuZGFyUmVxdWVzdBJGCgtyYW5nZV9zdGFydBgBIAEoCzIaLmdvb2dsZS'
    '5wcm90b2J1Zi5UaW1lc3RhbXBCCbpIBsgBAbIBAFIKcmFuZ2VTdGFydBJCCglyYW5nZV9lbmQY'
    'AiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wQgm6SAbIAQGyAQBSCHJhbmdlRW5kEi'
    'UKB3BvcnRfaWQYAyADKANCDLpICZIBBiIEIgIgAFIGcG9ydElkElIKDWxhdGVzdF9zdGF0dXMY'
    'BCADKA4yHC5oYXJib3VyLnR5cGVzLnYxLlRhc2tTdGF0dXNCD7pIDJIBCSIHggEEEAEgAFIMbG'
    'F0ZXN0U3RhdHVzEjYKEGFzc2lnbmVkX3VzZXJfaWQYBSADKANCDLpICZIBBiIEIgIgAFIOYXNz'
    'aWduZWRVc2VySWQSIwoFcXVlcnkYBiABKAlCCLpIBXIDGMgBSABSBXF1ZXJ5iAEBOnK6SG8abQ'
    'oZdGFzay5jYWxlbmRhci52YWxpZF9yYW5nZRItY2FsZW5kYXIgcmFuZ2Vfc3RhcnQgbXVzdCBi'
    'ZSBiZWZvcmUgcmFuZ2VfZW5kGiF0aGlzLnJhbmdlX3N0YXJ0IDwgdGhpcy5yYW5nZV9lbmRCCA'
    'oGX3F1ZXJ5');

@$core.Deprecated('Use listTaskCalendarResponseDescriptor instead')
const ListTaskCalendarResponse$json = {
  '1': 'ListTaskCalendarResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.task.v1.TaskSummary',
      '10': 'results'
    },
  ],
};

/// Descriptor for `ListTaskCalendarResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTaskCalendarResponseDescriptor =
    $convert.base64Decode(
        'ChhMaXN0VGFza0NhbGVuZGFyUmVzcG9uc2USNgoHcmVzdWx0cxgBIAMoCzIcLmhhcmJvdXIudG'
        'Fzay52MS5UYXNrU3VtbWFyeVIHcmVzdWx0cw==');

@$core.Deprecated('Use exportTaskCalendarICalRequestDescriptor instead')
const ExportTaskCalendarICalRequest$json = {
  '1': 'ExportTaskCalendarICalRequest',
  '2': [
    {
      '1': 'range_start',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '8': {},
      '10': 'rangeStart'
    },
    {
      '1': 'range_end',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '8': {},
      '10': 'rangeEnd'
    },
    {'1': 'port_id', '3': 3, '4': 3, '5': 3, '8': {}, '10': 'portId'},
    {
      '1': 'latest_status',
      '3': 4,
      '4': 3,
      '5': 14,
      '6': '.harbour.types.v1.TaskStatus',
      '8': {},
      '10': 'latestStatus'
    },
    {
      '1': 'assigned_user_id',
      '3': 5,
      '4': 3,
      '5': 3,
      '8': {},
      '10': 'assignedUserId'
    },
    {
      '1': 'query',
      '3': 6,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 0,
      '10': 'query',
      '17': true
    },
  ],
  '7': {},
  '8': [
    {'1': '_query'},
  ],
};

/// Descriptor for `ExportTaskCalendarICalRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exportTaskCalendarICalRequestDescriptor = $convert.base64Decode(
    'Ch1FeHBvcnRUYXNrQ2FsZW5kYXJJQ2FsUmVxdWVzdBJGCgtyYW5nZV9zdGFydBgBIAEoCzIaLm'
    'dvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBCCbpIBsgBAbIBAFIKcmFuZ2VTdGFydBJCCglyYW5n'
    'ZV9lbmQYAiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wQgm6SAbIAQGyAQBSCHJhbm'
    'dlRW5kEiUKB3BvcnRfaWQYAyADKANCDLpICZIBBiIEIgIgAFIGcG9ydElkElIKDWxhdGVzdF9z'
    'dGF0dXMYBCADKA4yHC5oYXJib3VyLnR5cGVzLnYxLlRhc2tTdGF0dXNCD7pIDJIBCSIHggEEEA'
    'EgAFIMbGF0ZXN0U3RhdHVzEjYKEGFzc2lnbmVkX3VzZXJfaWQYBSADKANCDLpICZIBBiIEIgIg'
    'AFIOYXNzaWduZWRVc2VySWQSIwoFcXVlcnkYBiABKAlCCLpIBXIDGMgBSABSBXF1ZXJ5iAEBOn'
    'm6SHYadAogdGFzay5jYWxlbmRhci5leHBvcnRfdmFsaWRfcmFuZ2USLWNhbGVuZGFyIHJhbmdl'
    'X3N0YXJ0IG11c3QgYmUgYmVmb3JlIHJhbmdlX2VuZBohdGhpcy5yYW5nZV9zdGFydCA8IHRoaX'
    'MucmFuZ2VfZW5kQggKBl9xdWVyeQ==');

@$core.Deprecated('Use exportTaskCalendarICalResponseDescriptor instead')
const ExportTaskCalendarICalResponse$json = {
  '1': 'ExportTaskCalendarICalResponse',
  '2': [
    {'1': 'ical', '3': 1, '4': 1, '5': 9, '10': 'ical'},
  ],
};

/// Descriptor for `ExportTaskCalendarICalResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exportTaskCalendarICalResponseDescriptor =
    $convert.base64Decode(
        'Ch5FeHBvcnRUYXNrQ2FsZW5kYXJJQ2FsUmVzcG9uc2USEgoEaWNhbBgBIAEoCVIEaWNhbA==');

@$core.Deprecated('Use getTaskRequestDescriptor instead')
const GetTaskRequest$json = {
  '1': 'GetTaskRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'taskId'},
  ],
};

/// Descriptor for `GetTaskRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTaskRequestDescriptor = $convert.base64Decode(
    'Cg5HZXRUYXNrUmVxdWVzdBIgCgd0YXNrX2lkGAEgASgDQge6SAQiAiAAUgZ0YXNrSWQ=');

@$core.Deprecated('Use getTaskResponseDescriptor instead')
const GetTaskResponse$json = {
  '1': 'GetTaskResponse',
  '2': [
    {
      '1': 'details',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.task.v1.TaskDetails',
      '10': 'details'
    },
  ],
};

/// Descriptor for `GetTaskResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTaskResponseDescriptor = $convert.base64Decode(
    'Cg9HZXRUYXNrUmVzcG9uc2USNgoHZGV0YWlscxgBIAEoCzIcLmhhcmJvdXIudGFzay52MS5UYX'
    'NrRGV0YWlsc1IHZGV0YWlscw==');

@$core.Deprecated('Use createTaskRequestDescriptor instead')
const CreateTaskRequest$json = {
  '1': 'CreateTaskRequest',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.task.v1.CreateTask',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `CreateTaskRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTaskRequestDescriptor = $convert.base64Decode(
    'ChFDcmVhdGVUYXNrUmVxdWVzdBI3CgRpbmZvGAEgASgLMhsuaGFyYm91ci50YXNrLnYxLkNyZW'
    'F0ZVRhc2tCBrpIA8gBAVIEaW5mbw==');

@$core.Deprecated('Use createTaskResponseDescriptor instead')
const CreateTaskResponse$json = {
  '1': 'CreateTaskResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `CreateTaskResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTaskResponseDescriptor =
    $convert.base64Decode(
        'ChJDcmVhdGVUYXNrUmVzcG9uc2USHQoKY3JlYXRlZF9pZBgBIAEoA1IJY3JlYXRlZElk');

@$core.Deprecated('Use updateTaskRequestDescriptor instead')
const UpdateTaskRequest$json = {
  '1': 'UpdateTaskRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'taskId'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.task.v1.UpdateTask',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateTaskRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTaskRequestDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVUYXNrUmVxdWVzdBIgCgd0YXNrX2lkGAEgASgDQge6SAQiAiAAUgZ0YXNrSWQSNw'
    'oEaW5mbxgCIAEoCzIbLmhhcmJvdXIudGFzay52MS5VcGRhdGVUYXNrQga6SAPIAQFSBGluZm8=');

@$core.Deprecated('Use updateTaskResponseDescriptor instead')
const UpdateTaskResponse$json = {
  '1': 'UpdateTaskResponse',
};

/// Descriptor for `UpdateTaskResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTaskResponseDescriptor =
    $convert.base64Decode('ChJVcGRhdGVUYXNrUmVzcG9uc2U=');

@$core.Deprecated('Use assignTasksRequestDescriptor instead')
const AssignTasksRequest$json = {
  '1': 'AssignTasksRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 3, '5': 3, '8': {}, '10': 'taskId'},
    {
      '1': 'assigned_user_id',
      '3': 2,
      '4': 1,
      '5': 3,
      '8': {},
      '10': 'assignedUserId'
    },
  ],
};

/// Descriptor for `AssignTasksRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List assignTasksRequestDescriptor = $convert.base64Decode(
    'ChJBc3NpZ25UYXNrc1JlcXVlc3QSKQoHdGFza19pZBgBIAMoA0IQukgNkgEKCAEYASIEIgIgAF'
    'IGdGFza0lkEjEKEGFzc2lnbmVkX3VzZXJfaWQYAiABKANCB7pIBCICIABSDmFzc2lnbmVkVXNl'
    'cklk');

@$core.Deprecated('Use assignTasksResponseDescriptor instead')
const AssignTasksResponse$json = {
  '1': 'AssignTasksResponse',
};

/// Descriptor for `AssignTasksResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List assignTasksResponseDescriptor =
    $convert.base64Decode('ChNBc3NpZ25UYXNrc1Jlc3BvbnNl');

@$core.Deprecated('Use deleteTaskRequestDescriptor instead')
const DeleteTaskRequest$json = {
  '1': 'DeleteTaskRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'taskId'},
  ],
};

/// Descriptor for `DeleteTaskRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTaskRequestDescriptor = $convert.base64Decode(
    'ChFEZWxldGVUYXNrUmVxdWVzdBIgCgd0YXNrX2lkGAEgASgDQge6SAQiAiAAUgZ0YXNrSWQ=');

@$core.Deprecated('Use deleteTaskResponseDescriptor instead')
const DeleteTaskResponse$json = {
  '1': 'DeleteTaskResponse',
};

/// Descriptor for `DeleteTaskResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTaskResponseDescriptor =
    $convert.base64Decode('ChJEZWxldGVUYXNrUmVzcG9uc2U=');

@$core.Deprecated('Use appendTaskLogRequestDescriptor instead')
const AppendTaskLogRequest$json = {
  '1': 'AppendTaskLogRequest',
  '2': [
    {'1': 'task_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'taskId'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.task.v1.AppendTaskLog',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `AppendTaskLogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendTaskLogRequestDescriptor = $convert.base64Decode(
    'ChRBcHBlbmRUYXNrTG9nUmVxdWVzdBIgCgd0YXNrX2lkGAEgASgDQge6SAQiAiAAUgZ0YXNrSW'
    'QSOgoEaW5mbxgCIAEoCzIeLmhhcmJvdXIudGFzay52MS5BcHBlbmRUYXNrTG9nQga6SAPIAQFS'
    'BGluZm8=');

@$core.Deprecated('Use appendTaskLogResponseDescriptor instead')
const AppendTaskLogResponse$json = {
  '1': 'AppendTaskLogResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `AppendTaskLogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendTaskLogResponseDescriptor = $convert.base64Decode(
    'ChVBcHBlbmRUYXNrTG9nUmVzcG9uc2USHQoKY3JlYXRlZF9pZBgBIAEoA1IJY3JlYXRlZElk');

@$core.Deprecated('Use updateTaskLogRequestDescriptor instead')
const UpdateTaskLogRequest$json = {
  '1': 'UpdateTaskLogRequest',
  '2': [
    {'1': 'task_log_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'taskLogId'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.task.v1.UpdateTaskLog',
      '8': {},
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateTaskLogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTaskLogRequestDescriptor = $convert.base64Decode(
    'ChRVcGRhdGVUYXNrTG9nUmVxdWVzdBInCgt0YXNrX2xvZ19pZBgBIAEoA0IHukgEIgIgAFIJdG'
    'Fza0xvZ0lkEjoKBGluZm8YAiABKAsyHi5oYXJib3VyLnRhc2sudjEuVXBkYXRlVGFza0xvZ0IG'
    'ukgDyAEBUgRpbmZv');

@$core.Deprecated('Use updateTaskLogResponseDescriptor instead')
const UpdateTaskLogResponse$json = {
  '1': 'UpdateTaskLogResponse',
};

/// Descriptor for `UpdateTaskLogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTaskLogResponseDescriptor =
    $convert.base64Decode('ChVVcGRhdGVUYXNrTG9nUmVzcG9uc2U=');

@$core.Deprecated('Use removeTaskLogRequestDescriptor instead')
const RemoveTaskLogRequest$json = {
  '1': 'RemoveTaskLogRequest',
  '2': [
    {'1': 'task_log_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'taskLogId'},
  ],
};

/// Descriptor for `RemoveTaskLogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeTaskLogRequestDescriptor = $convert.base64Decode(
    'ChRSZW1vdmVUYXNrTG9nUmVxdWVzdBInCgt0YXNrX2xvZ19pZBgBIAEoA0IHukgEIgIgAFIJdG'
    'Fza0xvZ0lk');

@$core.Deprecated('Use removeTaskLogResponseDescriptor instead')
const RemoveTaskLogResponse$json = {
  '1': 'RemoveTaskLogResponse',
};

/// Descriptor for `RemoveTaskLogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeTaskLogResponseDescriptor =
    $convert.base64Decode('ChVSZW1vdmVUYXNrTG9nUmVzcG9uc2U=');

const $core.Map<$core.String, $core.dynamic> TaskServiceBase$json = {
  '1': 'TaskService',
  '2': [
    {
      '1': 'ListTasks',
      '2': '.harbour.task.v1.ListTasksRequest',
      '3': '.harbour.task.v1.ListTasksResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetTask',
      '2': '.harbour.task.v1.GetTaskRequest',
      '3': '.harbour.task.v1.GetTaskResponse',
      '4': {'34': 1},
    },
    {
      '1': 'ListTaskCalendar',
      '2': '.harbour.task.v1.ListTaskCalendarRequest',
      '3': '.harbour.task.v1.ListTaskCalendarResponse',
      '4': {'34': 1},
    },
    {
      '1': 'ExportTaskCalendarICal',
      '2': '.harbour.task.v1.ExportTaskCalendarICalRequest',
      '3': '.harbour.task.v1.ExportTaskCalendarICalResponse',
      '4': {'34': 1},
    },
    {
      '1': 'CreateTask',
      '2': '.harbour.task.v1.CreateTaskRequest',
      '3': '.harbour.task.v1.CreateTaskResponse',
      '4': {}
    },
    {
      '1': 'UpdateTask',
      '2': '.harbour.task.v1.UpdateTaskRequest',
      '3': '.harbour.task.v1.UpdateTaskResponse',
      '4': {}
    },
    {
      '1': 'AssignTasks',
      '2': '.harbour.task.v1.AssignTasksRequest',
      '3': '.harbour.task.v1.AssignTasksResponse',
      '4': {}
    },
    {
      '1': 'DeleteTask',
      '2': '.harbour.task.v1.DeleteTaskRequest',
      '3': '.harbour.task.v1.DeleteTaskResponse',
      '4': {}
    },
    {
      '1': 'AppendTaskLog',
      '2': '.harbour.task.v1.AppendTaskLogRequest',
      '3': '.harbour.task.v1.AppendTaskLogResponse',
      '4': {}
    },
    {
      '1': 'UpdateTaskLog',
      '2': '.harbour.task.v1.UpdateTaskLogRequest',
      '3': '.harbour.task.v1.UpdateTaskLogResponse',
      '4': {}
    },
    {
      '1': 'RemoveTaskLog',
      '2': '.harbour.task.v1.RemoveTaskLogRequest',
      '3': '.harbour.task.v1.RemoveTaskLogResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use taskServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    TaskServiceBase$messageJson = {
  '.harbour.task.v1.ListTasksRequest': ListTasksRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.task.v1.ListTasksResponse': ListTasksResponse$json,
  '.harbour.task.v1.TaskSummary': $1.TaskSummary$json,
  '.harbour.types.v1.Task': $7.Task$json,
  '.harbour.types.v1.UserReference': $8.UserReference$json,
  '.harbour.types.v1.LocationReference': $9.LocationReference$json,
  '.google.protobuf.Timestamp': $2.Timestamp$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.task.v1.GetTaskRequest': GetTaskRequest$json,
  '.harbour.task.v1.GetTaskResponse': GetTaskResponse$json,
  '.harbour.task.v1.TaskDetails': $1.TaskDetails$json,
  '.harbour.types.v1.TaskLog': $7.TaskLog$json,
  '.harbour.task.v1.ListTaskCalendarRequest': ListTaskCalendarRequest$json,
  '.harbour.task.v1.ListTaskCalendarResponse': ListTaskCalendarResponse$json,
  '.harbour.task.v1.ExportTaskCalendarICalRequest':
      ExportTaskCalendarICalRequest$json,
  '.harbour.task.v1.ExportTaskCalendarICalResponse':
      ExportTaskCalendarICalResponse$json,
  '.harbour.task.v1.CreateTaskRequest': CreateTaskRequest$json,
  '.harbour.task.v1.CreateTask': $3.CreateTask$json,
  '.harbour.task.v1.CreateTaskResponse': CreateTaskResponse$json,
  '.harbour.task.v1.UpdateTaskRequest': UpdateTaskRequest$json,
  '.harbour.task.v1.UpdateTask': $4.UpdateTask$json,
  '.harbour.task.v1.UpdateTaskResponse': UpdateTaskResponse$json,
  '.harbour.task.v1.AssignTasksRequest': AssignTasksRequest$json,
  '.harbour.task.v1.AssignTasksResponse': AssignTasksResponse$json,
  '.harbour.task.v1.DeleteTaskRequest': DeleteTaskRequest$json,
  '.harbour.task.v1.DeleteTaskResponse': DeleteTaskResponse$json,
  '.harbour.task.v1.AppendTaskLogRequest': AppendTaskLogRequest$json,
  '.harbour.task.v1.AppendTaskLog': $5.AppendTaskLog$json,
  '.harbour.task.v1.AppendTaskLogResponse': AppendTaskLogResponse$json,
  '.harbour.task.v1.UpdateTaskLogRequest': UpdateTaskLogRequest$json,
  '.harbour.task.v1.UpdateTaskLog': $6.UpdateTaskLog$json,
  '.harbour.task.v1.UpdateTaskLogResponse': UpdateTaskLogResponse$json,
  '.harbour.task.v1.RemoveTaskLogRequest': RemoveTaskLogRequest$json,
  '.harbour.task.v1.RemoveTaskLogResponse': RemoveTaskLogResponse$json,
};

/// Descriptor for `TaskService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List taskServiceDescriptor = $convert.base64Decode(
    'CgtUYXNrU2VydmljZRJXCglMaXN0VGFza3MSIS5oYXJib3VyLnRhc2sudjEuTGlzdFRhc2tzUm'
    'VxdWVzdBoiLmhhcmJvdXIudGFzay52MS5MaXN0VGFza3NSZXNwb25zZSIDkAIBElEKB0dldFRh'
    'c2sSHy5oYXJib3VyLnRhc2sudjEuR2V0VGFza1JlcXVlc3QaIC5oYXJib3VyLnRhc2sudjEuR2'
    'V0VGFza1Jlc3BvbnNlIgOQAgESbAoQTGlzdFRhc2tDYWxlbmRhchIoLmhhcmJvdXIudGFzay52'
    'MS5MaXN0VGFza0NhbGVuZGFyUmVxdWVzdBopLmhhcmJvdXIudGFzay52MS5MaXN0VGFza0NhbG'
    'VuZGFyUmVzcG9uc2UiA5ACARJ+ChZFeHBvcnRUYXNrQ2FsZW5kYXJJQ2FsEi4uaGFyYm91ci50'
    'YXNrLnYxLkV4cG9ydFRhc2tDYWxlbmRhcklDYWxSZXF1ZXN0Gi8uaGFyYm91ci50YXNrLnYxLk'
    'V4cG9ydFRhc2tDYWxlbmRhcklDYWxSZXNwb25zZSIDkAIBElcKCkNyZWF0ZVRhc2sSIi5oYXJi'
    'b3VyLnRhc2sudjEuQ3JlYXRlVGFza1JlcXVlc3QaIy5oYXJib3VyLnRhc2sudjEuQ3JlYXRlVG'
    'Fza1Jlc3BvbnNlIgASVwoKVXBkYXRlVGFzaxIiLmhhcmJvdXIudGFzay52MS5VcGRhdGVUYXNr'
    'UmVxdWVzdBojLmhhcmJvdXIudGFzay52MS5VcGRhdGVUYXNrUmVzcG9uc2UiABJaCgtBc3NpZ2'
    '5UYXNrcxIjLmhhcmJvdXIudGFzay52MS5Bc3NpZ25UYXNrc1JlcXVlc3QaJC5oYXJib3VyLnRh'
    'c2sudjEuQXNzaWduVGFza3NSZXNwb25zZSIAElcKCkRlbGV0ZVRhc2sSIi5oYXJib3VyLnRhc2'
    'sudjEuRGVsZXRlVGFza1JlcXVlc3QaIy5oYXJib3VyLnRhc2sudjEuRGVsZXRlVGFza1Jlc3Bv'
    'bnNlIgASYAoNQXBwZW5kVGFza0xvZxIlLmhhcmJvdXIudGFzay52MS5BcHBlbmRUYXNrTG9nUm'
    'VxdWVzdBomLmhhcmJvdXIudGFzay52MS5BcHBlbmRUYXNrTG9nUmVzcG9uc2UiABJgCg1VcGRh'
    'dGVUYXNrTG9nEiUuaGFyYm91ci50YXNrLnYxLlVwZGF0ZVRhc2tMb2dSZXF1ZXN0GiYuaGFyYm'
    '91ci50YXNrLnYxLlVwZGF0ZVRhc2tMb2dSZXNwb25zZSIAEmAKDVJlbW92ZVRhc2tMb2cSJS5o'
    'YXJib3VyLnRhc2sudjEuUmVtb3ZlVGFza0xvZ1JlcXVlc3QaJi5oYXJib3VyLnRhc2sudjEuUm'
    'Vtb3ZlVGFza0xvZ1Jlc3BvbnNlIgA=');
