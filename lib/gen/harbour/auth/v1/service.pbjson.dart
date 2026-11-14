// This is a generated file - do not edit.
//
// Generated from harbour/auth/v1/service.proto.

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

import 'two_factor.pbjson.dart' as $0;

@$core.Deprecated('Use loginRequestDescriptor instead')
const LoginRequest$json = {
  '1': 'LoginRequest',
  '2': [
    {'1': 'tenant_id', '3': 1, '4': 1, '5': 9, '10': 'tenantId'},
    {'1': 'username', '3': 2, '4': 1, '5': 9, '10': 'username'},
    {'1': 'password', '3': 3, '4': 1, '5': 9, '10': 'password'},
  ],
};

/// Descriptor for `LoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginRequestDescriptor = $convert.base64Decode(
    'CgxMb2dpblJlcXVlc3QSGwoJdGVuYW50X2lkGAEgASgJUgh0ZW5hbnRJZBIaCgh1c2VybmFtZR'
    'gCIAEoCVIIdXNlcm5hbWUSGgoIcGFzc3dvcmQYAyABKAlSCHBhc3N3b3Jk');

@$core.Deprecated('Use loginResponseDescriptor instead')
const LoginResponse$json = {
  '1': 'LoginResponse',
  '2': [
    {'1': 'two_factor', '3': 1, '4': 1, '5': 8, '10': 'twoFactor'},
    {'1': 'access_token', '3': 2, '4': 1, '5': 9, '10': 'accessToken'},
    {'1': 'refresh_token', '3': 3, '4': 1, '5': 9, '10': 'refreshToken'},
  ],
};

/// Descriptor for `LoginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginResponseDescriptor = $convert.base64Decode(
    'Cg1Mb2dpblJlc3BvbnNlEh0KCnR3b19mYWN0b3IYASABKAhSCXR3b0ZhY3RvchIhCgxhY2Nlc3'
    'NfdG9rZW4YAiABKAlSC2FjY2Vzc1Rva2VuEiMKDXJlZnJlc2hfdG9rZW4YAyABKAlSDHJlZnJl'
    'c2hUb2tlbg==');

@$core.Deprecated('Use refreshTokenRequestDescriptor instead')
const RefreshTokenRequest$json = {
  '1': 'RefreshTokenRequest',
  '2': [
    {'1': 'refresh_token', '3': 1, '4': 1, '5': 9, '10': 'refreshToken'},
  ],
};

/// Descriptor for `RefreshTokenRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshTokenRequestDescriptor = $convert.base64Decode(
    'ChNSZWZyZXNoVG9rZW5SZXF1ZXN0EiMKDXJlZnJlc2hfdG9rZW4YASABKAlSDHJlZnJlc2hUb2'
    'tlbg==');

@$core.Deprecated('Use refreshTokenResponseDescriptor instead')
const RefreshTokenResponse$json = {
  '1': 'RefreshTokenResponse',
  '2': [
    {'1': 'access_token', '3': 1, '4': 1, '5': 9, '10': 'accessToken'},
    {'1': 'refresh_token', '3': 2, '4': 1, '5': 9, '10': 'refreshToken'},
  ],
};

/// Descriptor for `RefreshTokenResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refreshTokenResponseDescriptor = $convert.base64Decode(
    'ChRSZWZyZXNoVG9rZW5SZXNwb25zZRIhCgxhY2Nlc3NfdG9rZW4YASABKAlSC2FjY2Vzc1Rva2'
    'VuEiMKDXJlZnJlc2hfdG9rZW4YAiABKAlSDHJlZnJlc2hUb2tlbg==');

@$core.Deprecated('Use logoutRequestDescriptor instead')
const LogoutRequest$json = {
  '1': 'LogoutRequest',
  '2': [
    {'1': 'refresh_token', '3': 1, '4': 1, '5': 9, '10': 'refreshToken'},
  ],
};

/// Descriptor for `LogoutRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logoutRequestDescriptor = $convert.base64Decode(
    'Cg1Mb2dvdXRSZXF1ZXN0EiMKDXJlZnJlc2hfdG9rZW4YASABKAlSDHJlZnJlc2hUb2tlbg==');

@$core.Deprecated('Use logoutResponseDescriptor instead')
const LogoutResponse$json = {
  '1': 'LogoutResponse',
};

/// Descriptor for `LogoutResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logoutResponseDescriptor =
    $convert.base64Decode('Cg5Mb2dvdXRSZXNwb25zZQ==');

@$core.Deprecated('Use submitTwoFactorRequestDescriptor instead')
const SubmitTwoFactorRequest$json = {
  '1': 'SubmitTwoFactorRequest',
  '2': [
    {
      '1': 'sms',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.auth.v1.SMSCodeLogin',
      '9': 0,
      '10': 'sms'
    },
    {
      '1': 'email',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.auth.v1.EmailCodeLogin',
      '9': 0,
      '10': 'email'
    },
    {
      '1': 'totp',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.harbour.auth.v1.AuthenticatorAppLogin',
      '9': 0,
      '10': 'totp'
    },
    {
      '1': 'single_use',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.auth.v1.SingeUseCodeLogin',
      '9': 0,
      '10': 'singleUse'
    },
  ],
  '8': [
    {'1': 'method'},
  ],
};

/// Descriptor for `SubmitTwoFactorRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List submitTwoFactorRequestDescriptor = $convert.base64Decode(
    'ChZTdWJtaXRUd29GYWN0b3JSZXF1ZXN0EjEKA3NtcxgBIAEoCzIdLmhhcmJvdXIuYXV0aC52MS'
    '5TTVNDb2RlTG9naW5IAFIDc21zEjcKBWVtYWlsGAIgASgLMh8uaGFyYm91ci5hdXRoLnYxLkVt'
    'YWlsQ29kZUxvZ2luSABSBWVtYWlsEjwKBHRvdHAYAyABKAsyJi5oYXJib3VyLmF1dGgudjEuQX'
    'V0aGVudGljYXRvckFwcExvZ2luSABSBHRvdHASQwoKc2luZ2xlX3VzZRgEIAEoCzIiLmhhcmJv'
    'dXIuYXV0aC52MS5TaW5nZVVzZUNvZGVMb2dpbkgAUglzaW5nbGVVc2VCCAoGbWV0aG9k');

@$core.Deprecated('Use submitTwoFactorResponseDescriptor instead')
const SubmitTwoFactorResponse$json = {
  '1': 'SubmitTwoFactorResponse',
  '2': [
    {'1': 'access_token', '3': 1, '4': 1, '5': 9, '10': 'accessToken'},
    {'1': 'refresh_token', '3': 2, '4': 1, '5': 9, '10': 'refreshToken'},
  ],
};

/// Descriptor for `SubmitTwoFactorResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List submitTwoFactorResponseDescriptor =
    $convert.base64Decode(
        'ChdTdWJtaXRUd29GYWN0b3JSZXNwb25zZRIhCgxhY2Nlc3NfdG9rZW4YASABKAlSC2FjY2Vzc1'
        'Rva2VuEiMKDXJlZnJlc2hfdG9rZW4YAiABKAlSDHJlZnJlc2hUb2tlbg==');

@$core.Deprecated('Use sendSmsCodeRequestDescriptor instead')
const SendSmsCodeRequest$json = {
  '1': 'SendSmsCodeRequest',
  '2': [
    {'1': 'phone_number', '3': 1, '4': 1, '5': 9, '10': 'phoneNumber'},
  ],
};

/// Descriptor for `SendSmsCodeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendSmsCodeRequestDescriptor = $convert.base64Decode(
    'ChJTZW5kU21zQ29kZVJlcXVlc3QSIQoMcGhvbmVfbnVtYmVyGAEgASgJUgtwaG9uZU51bWJlcg'
    '==');

@$core.Deprecated('Use sendSmsCodeResponseDescriptor instead')
const SendSmsCodeResponse$json = {
  '1': 'SendSmsCodeResponse',
};

/// Descriptor for `SendSmsCodeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendSmsCodeResponseDescriptor =
    $convert.base64Decode('ChNTZW5kU21zQ29kZVJlc3BvbnNl');

@$core.Deprecated('Use sendEmailCodeRequestDescriptor instead')
const SendEmailCodeRequest$json = {
  '1': 'SendEmailCodeRequest',
  '2': [
    {'1': 'email', '3': 1, '4': 1, '5': 9, '10': 'email'},
  ],
};

/// Descriptor for `SendEmailCodeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendEmailCodeRequestDescriptor =
    $convert.base64Decode(
        'ChRTZW5kRW1haWxDb2RlUmVxdWVzdBIUCgVlbWFpbBgBIAEoCVIFZW1haWw=');

@$core.Deprecated('Use sendEmailCodeResponseDescriptor instead')
const SendEmailCodeResponse$json = {
  '1': 'SendEmailCodeResponse',
};

/// Descriptor for `SendEmailCodeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendEmailCodeResponseDescriptor =
    $convert.base64Decode('ChVTZW5kRW1haWxDb2RlUmVzcG9uc2U=');

@$core.Deprecated('Use getTwoFactorRequestDescriptor instead')
const GetTwoFactorRequest$json = {
  '1': 'GetTwoFactorRequest',
};

/// Descriptor for `GetTwoFactorRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTwoFactorRequestDescriptor =
    $convert.base64Decode('ChNHZXRUd29GYWN0b3JSZXF1ZXN0');

@$core.Deprecated('Use getTwoFactorResponseDescriptor instead')
const GetTwoFactorResponse$json = {
  '1': 'GetTwoFactorResponse',
  '2': [
    {
      '1': 'sms',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.auth.v1.SmsTwoFactorInfo',
      '10': 'sms'
    },
    {
      '1': 'email',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.harbour.auth.v1.EmailTwoFactorInfo',
      '10': 'email'
    },
    {
      '1': 'authenticator_app',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'authenticatorApp'
    },
    {'1': 'single_use_code', '3': 4, '4': 1, '5': 8, '10': 'singleUseCode'},
  ],
};

/// Descriptor for `GetTwoFactorResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTwoFactorResponseDescriptor = $convert.base64Decode(
    'ChRHZXRUd29GYWN0b3JSZXNwb25zZRIzCgNzbXMYASADKAsyIS5oYXJib3VyLmF1dGgudjEuU2'
    '1zVHdvRmFjdG9ySW5mb1IDc21zEjkKBWVtYWlsGAIgAygLMiMuaGFyYm91ci5hdXRoLnYxLkVt'
    'YWlsVHdvRmFjdG9ySW5mb1IFZW1haWwSKwoRYXV0aGVudGljYXRvcl9hcHAYAyABKAhSEGF1dG'
    'hlbnRpY2F0b3JBcHASJgoPc2luZ2xlX3VzZV9jb2RlGAQgASgIUg1zaW5nbGVVc2VDb2Rl');

const $core.Map<$core.String, $core.dynamic> AuthServiceBase$json = {
  '1': 'AuthService',
  '2': [
    {
      '1': 'Login',
      '2': '.harbour.auth.v1.LoginRequest',
      '3': '.harbour.auth.v1.LoginResponse',
      '4': {}
    },
    {
      '1': 'RefreshToken',
      '2': '.harbour.auth.v1.RefreshTokenRequest',
      '3': '.harbour.auth.v1.RefreshTokenResponse',
      '4': {}
    },
    {
      '1': 'Logout',
      '2': '.harbour.auth.v1.LogoutRequest',
      '3': '.harbour.auth.v1.LogoutResponse',
      '4': {}
    },
    {
      '1': 'SubmitTwoFactor',
      '2': '.harbour.auth.v1.SubmitTwoFactorRequest',
      '3': '.harbour.auth.v1.SubmitTwoFactorResponse',
      '4': {}
    },
    {
      '1': 'SendSmsCode',
      '2': '.harbour.auth.v1.SendSmsCodeRequest',
      '3': '.harbour.auth.v1.SendSmsCodeResponse',
      '4': {}
    },
    {
      '1': 'SendEmailCode',
      '2': '.harbour.auth.v1.SendEmailCodeRequest',
      '3': '.harbour.auth.v1.SendEmailCodeResponse',
      '4': {}
    },
    {
      '1': 'GetTwoFactor',
      '2': '.harbour.auth.v1.GetTwoFactorRequest',
      '3': '.harbour.auth.v1.GetTwoFactorResponse',
      '4': {'34': 1},
    },
  ],
};

@$core.Deprecated('Use authServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    AuthServiceBase$messageJson = {
  '.harbour.auth.v1.LoginRequest': LoginRequest$json,
  '.harbour.auth.v1.LoginResponse': LoginResponse$json,
  '.harbour.auth.v1.RefreshTokenRequest': RefreshTokenRequest$json,
  '.harbour.auth.v1.RefreshTokenResponse': RefreshTokenResponse$json,
  '.harbour.auth.v1.LogoutRequest': LogoutRequest$json,
  '.harbour.auth.v1.LogoutResponse': LogoutResponse$json,
  '.harbour.auth.v1.SubmitTwoFactorRequest': SubmitTwoFactorRequest$json,
  '.harbour.auth.v1.SMSCodeLogin': $0.SMSCodeLogin$json,
  '.harbour.auth.v1.EmailCodeLogin': $0.EmailCodeLogin$json,
  '.harbour.auth.v1.AuthenticatorAppLogin': $0.AuthenticatorAppLogin$json,
  '.harbour.auth.v1.SingeUseCodeLogin': $0.SingeUseCodeLogin$json,
  '.harbour.auth.v1.SubmitTwoFactorResponse': SubmitTwoFactorResponse$json,
  '.harbour.auth.v1.SendSmsCodeRequest': SendSmsCodeRequest$json,
  '.harbour.auth.v1.SendSmsCodeResponse': SendSmsCodeResponse$json,
  '.harbour.auth.v1.SendEmailCodeRequest': SendEmailCodeRequest$json,
  '.harbour.auth.v1.SendEmailCodeResponse': SendEmailCodeResponse$json,
  '.harbour.auth.v1.GetTwoFactorRequest': GetTwoFactorRequest$json,
  '.harbour.auth.v1.GetTwoFactorResponse': GetTwoFactorResponse$json,
  '.harbour.auth.v1.SmsTwoFactorInfo': $0.SmsTwoFactorInfo$json,
  '.harbour.auth.v1.EmailTwoFactorInfo': $0.EmailTwoFactorInfo$json,
};

/// Descriptor for `AuthService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List authServiceDescriptor = $convert.base64Decode(
    'CgtBdXRoU2VydmljZRJICgVMb2dpbhIdLmhhcmJvdXIuYXV0aC52MS5Mb2dpblJlcXVlc3QaHi'
    '5oYXJib3VyLmF1dGgudjEuTG9naW5SZXNwb25zZSIAEl0KDFJlZnJlc2hUb2tlbhIkLmhhcmJv'
    'dXIuYXV0aC52MS5SZWZyZXNoVG9rZW5SZXF1ZXN0GiUuaGFyYm91ci5hdXRoLnYxLlJlZnJlc2'
    'hUb2tlblJlc3BvbnNlIgASSwoGTG9nb3V0Eh4uaGFyYm91ci5hdXRoLnYxLkxvZ291dFJlcXVl'
    'c3QaHy5oYXJib3VyLmF1dGgudjEuTG9nb3V0UmVzcG9uc2UiABJmCg9TdWJtaXRUd29GYWN0b3'
    'ISJy5oYXJib3VyLmF1dGgudjEuU3VibWl0VHdvRmFjdG9yUmVxdWVzdBooLmhhcmJvdXIuYXV0'
    'aC52MS5TdWJtaXRUd29GYWN0b3JSZXNwb25zZSIAEloKC1NlbmRTbXNDb2RlEiMuaGFyYm91ci'
    '5hdXRoLnYxLlNlbmRTbXNDb2RlUmVxdWVzdBokLmhhcmJvdXIuYXV0aC52MS5TZW5kU21zQ29k'
    'ZVJlc3BvbnNlIgASYAoNU2VuZEVtYWlsQ29kZRIlLmhhcmJvdXIuYXV0aC52MS5TZW5kRW1haW'
    'xDb2RlUmVxdWVzdBomLmhhcmJvdXIuYXV0aC52MS5TZW5kRW1haWxDb2RlUmVzcG9uc2UiABJg'
    'CgxHZXRUd29GYWN0b3ISJC5oYXJib3VyLmF1dGgudjEuR2V0VHdvRmFjdG9yUmVxdWVzdBolLm'
    'hhcmJvdXIuYXV0aC52MS5HZXRUd29GYWN0b3JSZXNwb25zZSIDkAIB');
