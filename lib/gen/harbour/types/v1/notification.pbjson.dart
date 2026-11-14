// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/notification.proto.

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

@$core.Deprecated('Use notificationDescriptor instead')
const Notification$json = {
  '1': 'Notification',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'content', '3': 3, '4': 1, '5': 9, '10': 'content'},
    {
      '1': 'created_by',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UserReference',
      '10': 'createdBy'
    },
    {
      '1': 'created_at',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
  ],
};

/// Descriptor for `Notification`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationDescriptor = $convert.base64Decode(
    'CgxOb3RpZmljYXRpb24SDgoCaWQYASABKANSAmlkEhQKBXRpdGxlGAIgASgJUgV0aXRsZRIYCg'
    'djb250ZW50GAMgASgJUgdjb250ZW50Ej4KCmNyZWF0ZWRfYnkYBCABKAsyHy5oYXJib3VyLnR5'
    'cGVzLnYxLlVzZXJSZWZlcmVuY2VSCWNyZWF0ZWRCeRI5CgpjcmVhdGVkX2F0GAUgASgLMhouZ2'
    '9vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJY3JlYXRlZEF0');

@$core.Deprecated('Use notificationDispatchDescriptor instead')
const NotificationDispatch$json = {
  '1': 'NotificationDispatch',
  '2': [
    {
      '1': 'user',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.UserReference',
      '10': 'user'
    },
    {'1': 'is_important', '3': 2, '4': 1, '5': 8, '10': 'isImportant'},
    {
      '1': 'sent_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'sentAt'
    },
    {
      '1': 'read_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 0,
      '10': 'readAt',
      '17': true
    },
  ],
  '8': [
    {'1': '_read_at'},
  ],
};

/// Descriptor for `NotificationDispatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationDispatchDescriptor = $convert.base64Decode(
    'ChROb3RpZmljYXRpb25EaXNwYXRjaBIzCgR1c2VyGAEgASgLMh8uaGFyYm91ci50eXBlcy52MS'
    '5Vc2VyUmVmZXJlbmNlUgR1c2VyEiEKDGlzX2ltcG9ydGFudBgCIAEoCFILaXNJbXBvcnRhbnQS'
    'MwoHc2VudF9hdBgDIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBnNlbnRBdBI4Cg'
    'dyZWFkX2F0GAQgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcEgAUgZyZWFkQXSIAQFC'
    'CgoIX3JlYWRfYXQ=');

@$core.Deprecated('Use userNotificationDescriptor instead')
const UserNotification$json = {
  '1': 'UserNotification',
  '2': [
    {
      '1': 'notification',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.Notification',
      '10': 'notification'
    },
    {'1': 'is_important', '3': 2, '4': 1, '5': 8, '10': 'isImportant'},
    {
      '1': 'sent_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'sentAt'
    },
    {
      '1': 'read_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 0,
      '10': 'readAt',
      '17': true
    },
  ],
  '8': [
    {'1': '_read_at'},
  ],
};

/// Descriptor for `UserNotification`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userNotificationDescriptor = $convert.base64Decode(
    'ChBVc2VyTm90aWZpY2F0aW9uEkIKDG5vdGlmaWNhdGlvbhgBIAEoCzIeLmhhcmJvdXIudHlwZX'
    'MudjEuTm90aWZpY2F0aW9uUgxub3RpZmljYXRpb24SIQoMaXNfaW1wb3J0YW50GAIgASgIUgtp'
    'c0ltcG9ydGFudBIzCgdzZW50X2F0GAMgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcF'
    'IGc2VudEF0EjgKB3JlYWRfYXQYBCABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wSABS'
    'BnJlYWRBdIgBAUIKCghfcmVhZF9hdA==');
