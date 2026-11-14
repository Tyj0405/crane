// This is a generated file - do not edit.
//
// Generated from harbour/notification/v1/service.proto.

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
    as $5;

import '../../types/v1/notification.pbjson.dart' as $1;
import '../../types/v1/pagination.pbjson.dart' as $0;
import '../../types/v1/user.pbjson.dart' as $4;
import 'dispatch_notification.pbjson.dart' as $3;
import 'get_notification.pbjson.dart' as $2;

@$core.Deprecated('Use listMyNotificationsRequestDescriptor instead')
const ListMyNotificationsRequest$json = {
  '1': 'ListMyNotificationsRequest',
  '2': [
    {'1': 'read', '3': 1, '4': 1, '5': 8, '9': 0, '10': 'read', '17': true},
    {
      '1': 'is_important',
      '3': 2,
      '4': 1,
      '5': 8,
      '9': 1,
      '10': 'isImportant',
      '17': true
    },
    {
      '1': 'pagination',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationRequest',
      '10': 'pagination'
    },
  ],
  '8': [
    {'1': '_read'},
    {'1': '_is_important'},
  ],
};

/// Descriptor for `ListMyNotificationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyNotificationsRequestDescriptor = $convert.base64Decode(
    'ChpMaXN0TXlOb3RpZmljYXRpb25zUmVxdWVzdBIXCgRyZWFkGAEgASgISABSBHJlYWSIAQESJg'
    'oMaXNfaW1wb3J0YW50GAIgASgISAFSC2lzSW1wb3J0YW50iAEBEkMKCnBhZ2luYXRpb24YAyAB'
    'KAsyIy5oYXJib3VyLnR5cGVzLnYxLlBhZ2luYXRpb25SZXF1ZXN0UgpwYWdpbmF0aW9uQgcKBV'
    '9yZWFkQg8KDV9pc19pbXBvcnRhbnQ=');

@$core.Deprecated('Use listMyNotificationsResponseDescriptor instead')
const ListMyNotificationsResponse$json = {
  '1': 'ListMyNotificationsResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.UserNotification',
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

/// Descriptor for `ListMyNotificationsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyNotificationsResponseDescriptor =
    $convert.base64Decode(
        'ChtMaXN0TXlOb3RpZmljYXRpb25zUmVzcG9uc2USPAoHcmVzdWx0cxgBIAMoCzIiLmhhcmJvdX'
        'IudHlwZXMudjEuVXNlck5vdGlmaWNhdGlvblIHcmVzdWx0cxJECgpwYWdpbmF0aW9uGAIgASgL'
        'MiQuaGFyYm91ci50eXBlcy52MS5QYWdpbmF0aW9uUmVzcG9uc2VSCnBhZ2luYXRpb24=');

@$core.Deprecated('Use markNotificationReadRequestDescriptor instead')
const MarkNotificationReadRequest$json = {
  '1': 'MarkNotificationReadRequest',
  '2': [
    {'1': 'notification_id', '3': 1, '4': 1, '5': 3, '10': 'notificationId'},
  ],
};

/// Descriptor for `MarkNotificationReadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markNotificationReadRequestDescriptor =
    $convert.base64Decode(
        'ChtNYXJrTm90aWZpY2F0aW9uUmVhZFJlcXVlc3QSJwoPbm90aWZpY2F0aW9uX2lkGAEgASgDUg'
        '5ub3RpZmljYXRpb25JZA==');

@$core.Deprecated('Use markNotificationReadResponseDescriptor instead')
const MarkNotificationReadResponse$json = {
  '1': 'MarkNotificationReadResponse',
};

/// Descriptor for `MarkNotificationReadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markNotificationReadResponseDescriptor =
    $convert.base64Decode('ChxNYXJrTm90aWZpY2F0aW9uUmVhZFJlc3BvbnNl');

@$core.Deprecated('Use listNotificationsRequestDescriptor instead')
const ListNotificationsRequest$json = {
  '1': 'ListNotificationsRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'query', '17': true},
    {
      '1': 'created_by_user_id',
      '3': 2,
      '4': 3,
      '5': 3,
      '10': 'createdByUserId'
    },
    {
      '1': 'pagination',
      '3': 3,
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

/// Descriptor for `ListNotificationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listNotificationsRequestDescriptor = $convert.base64Decode(
    'ChhMaXN0Tm90aWZpY2F0aW9uc1JlcXVlc3QSGQoFcXVlcnkYASABKAlIAFIFcXVlcnmIAQESKw'
    'oSY3JlYXRlZF9ieV91c2VyX2lkGAIgAygDUg9jcmVhdGVkQnlVc2VySWQSQwoKcGFnaW5hdGlv'
    'bhgDIAEoCzIjLmhhcmJvdXIudHlwZXMudjEuUGFnaW5hdGlvblJlcXVlc3RSCnBhZ2luYXRpb2'
    '5CCAoGX3F1ZXJ5');

@$core.Deprecated('Use listNotificationsResponseDescriptor instead')
const ListNotificationsResponse$json = {
  '1': 'ListNotificationsResponse',
  '2': [
    {
      '1': 'notifications',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.notification.v1.NotificationSummary',
      '10': 'notifications'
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

/// Descriptor for `ListNotificationsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listNotificationsResponseDescriptor = $convert.base64Decode(
    'ChlMaXN0Tm90aWZpY2F0aW9uc1Jlc3BvbnNlElIKDW5vdGlmaWNhdGlvbnMYASADKAsyLC5oYX'
    'Jib3VyLm5vdGlmaWNhdGlvbi52MS5Ob3RpZmljYXRpb25TdW1tYXJ5Ug1ub3RpZmljYXRpb25z'
    'EkQKCnBhZ2luYXRpb24YAiABKAsyJC5oYXJib3VyLnR5cGVzLnYxLlBhZ2luYXRpb25SZXNwb2'
    '5zZVIKcGFnaW5hdGlvbg==');

@$core.Deprecated('Use getNotificationRequestDescriptor instead')
const GetNotificationRequest$json = {
  '1': 'GetNotificationRequest',
  '2': [
    {'1': 'notification_id', '3': 1, '4': 1, '5': 3, '10': 'notificationId'},
  ],
};

/// Descriptor for `GetNotificationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getNotificationRequestDescriptor =
    $convert.base64Decode(
        'ChZHZXROb3RpZmljYXRpb25SZXF1ZXN0EicKD25vdGlmaWNhdGlvbl9pZBgBIAEoA1IObm90aW'
        'ZpY2F0aW9uSWQ=');

@$core.Deprecated('Use getNotificationResponseDescriptor instead')
const GetNotificationResponse$json = {
  '1': 'GetNotificationResponse',
  '2': [
    {
      '1': 'details',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.notification.v1.NotificationDetails',
      '10': 'details'
    },
  ],
};

/// Descriptor for `GetNotificationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getNotificationResponseDescriptor =
    $convert.base64Decode(
        'ChdHZXROb3RpZmljYXRpb25SZXNwb25zZRJGCgdkZXRhaWxzGAEgASgLMiwuaGFyYm91ci5ub3'
        'RpZmljYXRpb24udjEuTm90aWZpY2F0aW9uRGV0YWlsc1IHZGV0YWlscw==');

@$core.Deprecated('Use createNotificationRequestDescriptor instead')
const CreateNotificationRequest$json = {
  '1': 'CreateNotificationRequest',
  '2': [
    {'1': 'title', '3': 1, '4': 1, '5': 9, '10': 'title'},
    {'1': 'content', '3': 2, '4': 1, '5': 9, '10': 'content'},
    {
      '1': 'recipients',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.harbour.notification.v1.NotificationRecipient',
      '10': 'recipients'
    },
  ],
};

/// Descriptor for `CreateNotificationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createNotificationRequestDescriptor = $convert.base64Decode(
    'ChlDcmVhdGVOb3RpZmljYXRpb25SZXF1ZXN0EhQKBXRpdGxlGAEgASgJUgV0aXRsZRIYCgdjb2'
    '50ZW50GAIgASgJUgdjb250ZW50Ek4KCnJlY2lwaWVudHMYAyADKAsyLi5oYXJib3VyLm5vdGlm'
    'aWNhdGlvbi52MS5Ob3RpZmljYXRpb25SZWNpcGllbnRSCnJlY2lwaWVudHM=');

@$core.Deprecated('Use createNotificationResponseDescriptor instead')
const CreateNotificationResponse$json = {
  '1': 'CreateNotificationResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `CreateNotificationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createNotificationResponseDescriptor =
    $convert.base64Decode(
        'ChpDcmVhdGVOb3RpZmljYXRpb25SZXNwb25zZRIdCgpjcmVhdGVkX2lkGAEgASgDUgljcmVhdG'
        'VkSWQ=');

@$core.Deprecated('Use dispatchNotificationRequestDescriptor instead')
const DispatchNotificationRequest$json = {
  '1': 'DispatchNotificationRequest',
  '2': [
    {'1': 'notification_id', '3': 1, '4': 1, '5': 3, '10': 'notificationId'},
    {
      '1': 'recipients',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.notification.v1.NotificationRecipient',
      '10': 'recipients'
    },
  ],
};

/// Descriptor for `DispatchNotificationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dispatchNotificationRequestDescriptor =
    $convert.base64Decode(
        'ChtEaXNwYXRjaE5vdGlmaWNhdGlvblJlcXVlc3QSJwoPbm90aWZpY2F0aW9uX2lkGAEgASgDUg'
        '5ub3RpZmljYXRpb25JZBJOCgpyZWNpcGllbnRzGAIgAygLMi4uaGFyYm91ci5ub3RpZmljYXRp'
        'b24udjEuTm90aWZpY2F0aW9uUmVjaXBpZW50UgpyZWNpcGllbnRz');

@$core.Deprecated('Use dispatchNotificationResponseDescriptor instead')
const DispatchNotificationResponse$json = {
  '1': 'DispatchNotificationResponse',
};

/// Descriptor for `DispatchNotificationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dispatchNotificationResponseDescriptor =
    $convert.base64Decode('ChxEaXNwYXRjaE5vdGlmaWNhdGlvblJlc3BvbnNl');

const $core.Map<$core.String, $core.dynamic> UserNotificationServiceBase$json =
    {
  '1': 'UserNotificationService',
  '2': [
    {
      '1': 'ListMyNotifications',
      '2': '.harbour.notification.v1.ListMyNotificationsRequest',
      '3': '.harbour.notification.v1.ListMyNotificationsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'MarkNotificationRead',
      '2': '.harbour.notification.v1.MarkNotificationReadRequest',
      '3': '.harbour.notification.v1.MarkNotificationReadResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use userNotificationServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    UserNotificationServiceBase$messageJson = {
  '.harbour.notification.v1.ListMyNotificationsRequest':
      ListMyNotificationsRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.notification.v1.ListMyNotificationsResponse':
      ListMyNotificationsResponse$json,
  '.harbour.types.v1.UserNotification': $1.UserNotification$json,
  '.harbour.types.v1.Notification': $1.Notification$json,
  '.harbour.types.v1.UserReference': $4.UserReference$json,
  '.google.protobuf.Timestamp': $5.Timestamp$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.notification.v1.MarkNotificationReadRequest':
      MarkNotificationReadRequest$json,
  '.harbour.notification.v1.MarkNotificationReadResponse':
      MarkNotificationReadResponse$json,
};

/// Descriptor for `UserNotificationService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List userNotificationServiceDescriptor = $convert.base64Decode(
    'ChdVc2VyTm90aWZpY2F0aW9uU2VydmljZRKFAQoTTGlzdE15Tm90aWZpY2F0aW9ucxIzLmhhcm'
    'JvdXIubm90aWZpY2F0aW9uLnYxLkxpc3RNeU5vdGlmaWNhdGlvbnNSZXF1ZXN0GjQuaGFyYm91'
    'ci5ub3RpZmljYXRpb24udjEuTGlzdE15Tm90aWZpY2F0aW9uc1Jlc3BvbnNlIgOQAgEShQEKFE'
    '1hcmtOb3RpZmljYXRpb25SZWFkEjQuaGFyYm91ci5ub3RpZmljYXRpb24udjEuTWFya05vdGlm'
    'aWNhdGlvblJlYWRSZXF1ZXN0GjUuaGFyYm91ci5ub3RpZmljYXRpb24udjEuTWFya05vdGlmaW'
    'NhdGlvblJlYWRSZXNwb25zZSIA');

const $core.Map<$core.String, $core.dynamic> AdminNotificationServiceBase$json =
    {
  '1': 'AdminNotificationService',
  '2': [
    {
      '1': 'ListNotifications',
      '2': '.harbour.notification.v1.ListNotificationsRequest',
      '3': '.harbour.notification.v1.ListNotificationsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetNotification',
      '2': '.harbour.notification.v1.GetNotificationRequest',
      '3': '.harbour.notification.v1.GetNotificationResponse',
      '4': {'34': 1},
    },
    {
      '1': 'CreateNotification',
      '2': '.harbour.notification.v1.CreateNotificationRequest',
      '3': '.harbour.notification.v1.CreateNotificationResponse',
      '4': {}
    },
    {
      '1': 'DispatchNotification',
      '2': '.harbour.notification.v1.DispatchNotificationRequest',
      '3': '.harbour.notification.v1.DispatchNotificationResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use adminNotificationServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    AdminNotificationServiceBase$messageJson = {
  '.harbour.notification.v1.ListNotificationsRequest':
      ListNotificationsRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.notification.v1.ListNotificationsResponse':
      ListNotificationsResponse$json,
  '.harbour.notification.v1.NotificationSummary': $2.NotificationSummary$json,
  '.harbour.types.v1.Notification': $1.Notification$json,
  '.harbour.types.v1.UserReference': $4.UserReference$json,
  '.google.protobuf.Timestamp': $5.Timestamp$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.notification.v1.GetNotificationRequest':
      GetNotificationRequest$json,
  '.harbour.notification.v1.GetNotificationResponse':
      GetNotificationResponse$json,
  '.harbour.notification.v1.NotificationDetails': $2.NotificationDetails$json,
  '.harbour.types.v1.NotificationDispatch': $1.NotificationDispatch$json,
  '.harbour.notification.v1.CreateNotificationRequest':
      CreateNotificationRequest$json,
  '.harbour.notification.v1.NotificationRecipient':
      $3.NotificationRecipient$json,
  '.harbour.notification.v1.CreateNotificationResponse':
      CreateNotificationResponse$json,
  '.harbour.notification.v1.DispatchNotificationRequest':
      DispatchNotificationRequest$json,
  '.harbour.notification.v1.DispatchNotificationResponse':
      DispatchNotificationResponse$json,
};

/// Descriptor for `AdminNotificationService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List adminNotificationServiceDescriptor = $convert.base64Decode(
    'ChhBZG1pbk5vdGlmaWNhdGlvblNlcnZpY2USfwoRTGlzdE5vdGlmaWNhdGlvbnMSMS5oYXJib3'
    'VyLm5vdGlmaWNhdGlvbi52MS5MaXN0Tm90aWZpY2F0aW9uc1JlcXVlc3QaMi5oYXJib3VyLm5v'
    'dGlmaWNhdGlvbi52MS5MaXN0Tm90aWZpY2F0aW9uc1Jlc3BvbnNlIgOQAgESeQoPR2V0Tm90aW'
    'ZpY2F0aW9uEi8uaGFyYm91ci5ub3RpZmljYXRpb24udjEuR2V0Tm90aWZpY2F0aW9uUmVxdWVz'
    'dBowLmhhcmJvdXIubm90aWZpY2F0aW9uLnYxLkdldE5vdGlmaWNhdGlvblJlc3BvbnNlIgOQAg'
    'ESfwoSQ3JlYXRlTm90aWZpY2F0aW9uEjIuaGFyYm91ci5ub3RpZmljYXRpb24udjEuQ3JlYXRl'
    'Tm90aWZpY2F0aW9uUmVxdWVzdBozLmhhcmJvdXIubm90aWZpY2F0aW9uLnYxLkNyZWF0ZU5vdG'
    'lmaWNhdGlvblJlc3BvbnNlIgAShQEKFERpc3BhdGNoTm90aWZpY2F0aW9uEjQuaGFyYm91ci5u'
    'b3RpZmljYXRpb24udjEuRGlzcGF0Y2hOb3RpZmljYXRpb25SZXF1ZXN0GjUuaGFyYm91ci5ub3'
    'RpZmljYXRpb24udjEuRGlzcGF0Y2hOb3RpZmljYXRpb25SZXNwb25zZSIA');
