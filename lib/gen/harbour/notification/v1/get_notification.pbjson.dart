// This is a generated file - do not edit.
//
// Generated from harbour/notification/v1/get_notification.proto.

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

@$core.Deprecated('Use notificationSummaryDescriptor instead')
const NotificationSummary$json = {
  '1': 'NotificationSummary',
  '2': [
    {
      '1': 'notification',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Notification',
      '10': 'notification'
    },
    {'1': 'recipient_count', '3': 2, '4': 1, '5': 13, '10': 'recipientCount'},
    {'1': 'read_count', '3': 3, '4': 1, '5': 13, '10': 'readCount'},
  ],
};

/// Descriptor for `NotificationSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationSummaryDescriptor = $convert.base64Decode(
    'ChNOb3RpZmljYXRpb25TdW1tYXJ5EkIKDG5vdGlmaWNhdGlvbhgBIAEoCzIeLmhhcmJvdXIudH'
    'lwZXMudjEuTm90aWZpY2F0aW9uUgxub3RpZmljYXRpb24SJwoPcmVjaXBpZW50X2NvdW50GAIg'
    'ASgNUg5yZWNpcGllbnRDb3VudBIdCgpyZWFkX2NvdW50GAMgASgNUglyZWFkQ291bnQ=');

@$core.Deprecated('Use notificationDetailsDescriptor instead')
const NotificationDetails$json = {
  '1': 'NotificationDetails',
  '2': [
    {
      '1': 'notification',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Notification',
      '10': 'notification'
    },
    {
      '1': 'dispatches',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.NotificationDispatch',
      '10': 'dispatches'
    },
  ],
};

/// Descriptor for `NotificationDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationDetailsDescriptor = $convert.base64Decode(
    'ChNOb3RpZmljYXRpb25EZXRhaWxzEkIKDG5vdGlmaWNhdGlvbhgBIAEoCzIeLmhhcmJvdXIudH'
    'lwZXMudjEuTm90aWZpY2F0aW9uUgxub3RpZmljYXRpb24SRgoKZGlzcGF0Y2hlcxgCIAMoCzIm'
    'LmhhcmJvdXIudHlwZXMudjEuTm90aWZpY2F0aW9uRGlzcGF0Y2hSCmRpc3BhdGNoZXM=');
