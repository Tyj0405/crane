// This is a generated file - do not edit.
//
// Generated from harbour/notification/v1/dispatch_notification.proto.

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

@$core.Deprecated('Use notificationRecipientDescriptor instead')
const NotificationRecipient$json = {
  '1': 'NotificationRecipient',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 3, '10': 'userId'},
    {'1': 'is_important', '3': 2, '4': 1, '5': 8, '10': 'isImportant'},
  ],
};

/// Descriptor for `NotificationRecipient`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationRecipientDescriptor = $convert.base64Decode(
    'ChVOb3RpZmljYXRpb25SZWNpcGllbnQSFwoHdXNlcl9pZBgBIAEoA1IGdXNlcklkEiEKDGlzX2'
    'ltcG9ydGFudBgCIAEoCFILaXNJbXBvcnRhbnQ=');
