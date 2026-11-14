// This is a generated file - do not edit.
//
// Generated from harbour/auth/v1/two_factor.proto.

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

@$core.Deprecated('Use smsTwoFactorInfoDescriptor instead')
const SmsTwoFactorInfo$json = {
  '1': 'SmsTwoFactorInfo',
  '2': [
    {'1': 'phone_number', '3': 1, '4': 1, '5': 9, '10': 'phoneNumber'},
  ],
};

/// Descriptor for `SmsTwoFactorInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List smsTwoFactorInfoDescriptor = $convert.base64Decode(
    'ChBTbXNUd29GYWN0b3JJbmZvEiEKDHBob25lX251bWJlchgBIAEoCVILcGhvbmVOdW1iZXI=');

@$core.Deprecated('Use emailTwoFactorInfoDescriptor instead')
const EmailTwoFactorInfo$json = {
  '1': 'EmailTwoFactorInfo',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
  ],
};

/// Descriptor for `EmailTwoFactorInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emailTwoFactorInfoDescriptor = $convert
    .base64Decode('ChJFbWFpbFR3b0ZhY3RvckluZm8SFAoFZW1haWwYASABKAlSBWVtYWls');

@$core.Deprecated('Use sMSCodeLoginDescriptor instead')
const SMSCodeLogin$json = {
  '1': 'SMSCodeLogin',
  '2': [
    {'1': 'phone_number', '3': 1, '4': 1, '5': 9, '10': 'phoneNumber'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `SMSCodeLogin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sMSCodeLoginDescriptor = $convert.base64Decode(
    'CgxTTVNDb2RlTG9naW4SIQoMcGhvbmVfbnVtYmVyGAEgASgJUgtwaG9uZU51bWJlchISCgRjb2'
    'RlGAIgASgJUgRjb2Rl');

@$core.Deprecated('Use emailCodeLoginDescriptor instead')
const EmailCodeLogin$json = {
  '1': 'EmailCodeLogin',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `EmailCodeLogin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emailCodeLoginDescriptor = $convert.base64Decode(
    'Cg5FbWFpbENvZGVMb2dpbhIUCgVlbWFpbBgBIAEoCVIFZW1haWwSEgoEY29kZRgCIAEoCVIEY2'
    '9kZQ==');

@$core.Deprecated('Use authenticatorAppLoginDescriptor instead')
const AuthenticatorAppLogin$json = {
  '1': 'AuthenticatorAppLogin',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `AuthenticatorAppLogin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List authenticatorAppLoginDescriptor =
    $convert.base64Decode(
        'ChVBdXRoZW50aWNhdG9yQXBwTG9naW4SEgoEY29kZRgBIAEoCVIEY29kZQ==');

@$core.Deprecated('Use singeUseCodeLoginDescriptor instead')
const SingeUseCodeLogin$json = {
  '1': 'SingeUseCodeLogin',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `SingeUseCodeLogin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List singeUseCodeLoginDescriptor = $convert
    .base64Decode('ChFTaW5nZVVzZUNvZGVMb2dpbhISCgRjb2RlGAEgASgJUgRjb2Rl');
