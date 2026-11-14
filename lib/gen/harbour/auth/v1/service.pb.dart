// This is a generated file - do not edit.
//
// Generated from harbour/auth/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'two_factor.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class LoginRequest extends $pb.GeneratedMessage {
  factory LoginRequest({
    $core.String? tenantId,
    $core.String? username,
    $core.String? password,
  }) {
    final result = LoginRequest._();
    if (tenantId != null) result.tenantId = tenantId;
    if (username != null) result.username = username;
    if (password != null) result.password = password;
    return result;
  }

  LoginRequest._();

  factory LoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginRequest()..mergeFromBuffer(data, registry);
  factory LoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: LoginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tenantId')
    ..aOS(2, _omitFieldNames ? '' : 'username')
    ..aOS(3, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginRequest copyWith(void Function(LoginRequest) updates) =>
      super.copyWith((message) => updates(message as LoginRequest))
          as LoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginRequest() / LoginRequest.new instead')
  static LoginRequest create() => LoginRequest._();
  static $pb.GeneratedMessage $_createMessage() => LoginRequest._();
  @$core.override
  LoginRequest createEmptyInstance() => LoginRequest._();
  @$core.pragma('dart2js:noInline')
  static LoginRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginRequest>(
          LoginRequest.$_createMessage);
  static LoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tenantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set tenantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTenantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTenantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get username => $_getSZ(1);
  @$pb.TagNumber(2)
  set username($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUsername() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsername() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get password => $_getSZ(2);
  @$pb.TagNumber(3)
  set password($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPassword() => $_has(2);
  @$pb.TagNumber(3)
  void clearPassword() => $_clearField(3);
}

class LoginResponse extends $pb.GeneratedMessage {
  factory LoginResponse({
    $core.bool? twoFactor,
    $core.String? accessToken,
    $core.String? refreshToken,
  }) {
    final result = LoginResponse._();
    if (twoFactor != null) result.twoFactor = twoFactor;
    if (accessToken != null) result.accessToken = accessToken;
    if (refreshToken != null) result.refreshToken = refreshToken;
    return result;
  }

  LoginResponse._();

  factory LoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginResponse()..mergeFromBuffer(data, registry);
  factory LoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: LoginResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'twoFactor')
    ..aOS(2, _omitFieldNames ? '' : 'accessToken')
    ..aOS(3, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginResponse copyWith(void Function(LoginResponse) updates) =>
      super.copyWith((message) => updates(message as LoginResponse))
          as LoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginResponse() / LoginResponse.new instead')
  static LoginResponse create() => LoginResponse._();
  static $pb.GeneratedMessage $_createMessage() => LoginResponse._();
  @$core.override
  LoginResponse createEmptyInstance() => LoginResponse._();
  @$core.pragma('dart2js:noInline')
  static LoginResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginResponse>(
          LoginResponse.$_createMessage);
  static LoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get twoFactor => $_getBF(0);
  @$pb.TagNumber(1)
  set twoFactor($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTwoFactor() => $_has(0);
  @$pb.TagNumber(1)
  void clearTwoFactor() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accessToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set accessToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccessToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccessToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get refreshToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set refreshToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRefreshToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearRefreshToken() => $_clearField(3);
}

class RefreshTokenRequest extends $pb.GeneratedMessage {
  factory RefreshTokenRequest({
    $core.String? refreshToken,
  }) {
    final result = RefreshTokenRequest._();
    if (refreshToken != null) result.refreshToken = refreshToken;
    return result;
  }

  RefreshTokenRequest._();

  factory RefreshTokenRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenRequest()..mergeFromBuffer(data, registry);
  factory RefreshTokenRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshTokenRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: RefreshTokenRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenRequest copyWith(void Function(RefreshTokenRequest) updates) =>
      super.copyWith((message) => updates(message as RefreshTokenRequest))
          as RefreshTokenRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RefreshTokenRequest() / RefreshTokenRequest.new instead')
  static RefreshTokenRequest create() => RefreshTokenRequest._();
  static $pb.GeneratedMessage $_createMessage() => RefreshTokenRequest._();
  @$core.override
  RefreshTokenRequest createEmptyInstance() => RefreshTokenRequest._();
  @$core.pragma('dart2js:noInline')
  static RefreshTokenRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshTokenRequest>(
          RefreshTokenRequest.$_createMessage);
  static RefreshTokenRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get refreshToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set refreshToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRefreshToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefreshToken() => $_clearField(1);
}

class RefreshTokenResponse extends $pb.GeneratedMessage {
  factory RefreshTokenResponse({
    $core.String? accessToken,
    $core.String? refreshToken,
  }) {
    final result = RefreshTokenResponse._();
    if (accessToken != null) result.accessToken = accessToken;
    if (refreshToken != null) result.refreshToken = refreshToken;
    return result;
  }

  RefreshTokenResponse._();

  factory RefreshTokenResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenResponse()..mergeFromBuffer(data, registry);
  factory RefreshTokenResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefreshTokenResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RefreshTokenResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: RefreshTokenResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'accessToken')
    ..aOS(2, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefreshTokenResponse copyWith(void Function(RefreshTokenResponse) updates) =>
      super.copyWith((message) => updates(message as RefreshTokenResponse))
          as RefreshTokenResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RefreshTokenResponse() / RefreshTokenResponse.new instead')
  static RefreshTokenResponse create() => RefreshTokenResponse._();
  static $pb.GeneratedMessage $_createMessage() => RefreshTokenResponse._();
  @$core.override
  RefreshTokenResponse createEmptyInstance() => RefreshTokenResponse._();
  @$core.pragma('dart2js:noInline')
  static RefreshTokenResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefreshTokenResponse>(
          RefreshTokenResponse.$_createMessage);
  static RefreshTokenResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accessToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set accessToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccessToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccessToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get refreshToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set refreshToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefreshToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshToken() => $_clearField(2);
}

class LogoutRequest extends $pb.GeneratedMessage {
  factory LogoutRequest({
    $core.String? refreshToken,
  }) {
    final result = LogoutRequest._();
    if (refreshToken != null) result.refreshToken = refreshToken;
    return result;
  }

  LogoutRequest._();

  factory LogoutRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutRequest()..mergeFromBuffer(data, registry);
  factory LogoutRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: LogoutRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutRequest copyWith(void Function(LogoutRequest) updates) =>
      super.copyWith((message) => updates(message as LogoutRequest))
          as LogoutRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogoutRequest() / LogoutRequest.new instead')
  static LogoutRequest create() => LogoutRequest._();
  static $pb.GeneratedMessage $_createMessage() => LogoutRequest._();
  @$core.override
  LogoutRequest createEmptyInstance() => LogoutRequest._();
  @$core.pragma('dart2js:noInline')
  static LogoutRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogoutRequest>(
          LogoutRequest.$_createMessage);
  static LogoutRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get refreshToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set refreshToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRefreshToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefreshToken() => $_clearField(1);
}

class LogoutResponse extends $pb.GeneratedMessage {
  factory LogoutResponse() => LogoutResponse._();

  LogoutResponse._();

  factory LogoutResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutResponse()..mergeFromBuffer(data, registry);
  factory LogoutResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: LogoutResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutResponse copyWith(void Function(LogoutResponse) updates) =>
      super.copyWith((message) => updates(message as LogoutResponse))
          as LogoutResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogoutResponse() / LogoutResponse.new instead')
  static LogoutResponse create() => LogoutResponse._();
  static $pb.GeneratedMessage $_createMessage() => LogoutResponse._();
  @$core.override
  LogoutResponse createEmptyInstance() => LogoutResponse._();
  @$core.pragma('dart2js:noInline')
  static LogoutResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogoutResponse>(
          LogoutResponse.$_createMessage);
  static LogoutResponse? _defaultInstance;
}

enum SubmitTwoFactorRequest_Method { sms, email, totp, singleUse, notSet }

class SubmitTwoFactorRequest extends $pb.GeneratedMessage {
  factory SubmitTwoFactorRequest({
    $0.SMSCodeLogin? sms,
    $0.EmailCodeLogin? email,
    $0.AuthenticatorAppLogin? totp,
    $0.SingeUseCodeLogin? singleUse,
  }) {
    final result = SubmitTwoFactorRequest._();
    if (sms != null) result.sms = sms;
    if (email != null) result.email = email;
    if (totp != null) result.totp = totp;
    if (singleUse != null) result.singleUse = singleUse;
    return result;
  }

  SubmitTwoFactorRequest._();

  factory SubmitTwoFactorRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitTwoFactorRequest()..mergeFromBuffer(data, registry);
  factory SubmitTwoFactorRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitTwoFactorRequest()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SubmitTwoFactorRequest_Method>
      _SubmitTwoFactorRequest_MethodByTag = {
    1: SubmitTwoFactorRequest_Method.sms,
    2: SubmitTwoFactorRequest_Method.email,
    3: SubmitTwoFactorRequest_Method.totp,
    4: SubmitTwoFactorRequest_Method.singleUse,
    0: SubmitTwoFactorRequest_Method.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitTwoFactorRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SubmitTwoFactorRequest.$_createMessage)
    ..oo(0, [1, 2, 3, 4])
    ..aOM<$0.SMSCodeLogin>(1, _omitFieldNames ? '' : 'sms',
        subBuilder: $0.SMSCodeLogin.$_createMessage)
    ..aOM<$0.EmailCodeLogin>(2, _omitFieldNames ? '' : 'email',
        subBuilder: $0.EmailCodeLogin.$_createMessage)
    ..aOM<$0.AuthenticatorAppLogin>(3, _omitFieldNames ? '' : 'totp',
        subBuilder: $0.AuthenticatorAppLogin.$_createMessage)
    ..aOM<$0.SingeUseCodeLogin>(4, _omitFieldNames ? '' : 'singleUse',
        subBuilder: $0.SingeUseCodeLogin.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTwoFactorRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTwoFactorRequest copyWith(
          void Function(SubmitTwoFactorRequest) updates) =>
      super.copyWith((message) => updates(message as SubmitTwoFactorRequest))
          as SubmitTwoFactorRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubmitTwoFactorRequest() / SubmitTwoFactorRequest.new instead')
  static SubmitTwoFactorRequest create() => SubmitTwoFactorRequest._();
  static $pb.GeneratedMessage $_createMessage() => SubmitTwoFactorRequest._();
  @$core.override
  SubmitTwoFactorRequest createEmptyInstance() => SubmitTwoFactorRequest._();
  @$core.pragma('dart2js:noInline')
  static SubmitTwoFactorRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubmitTwoFactorRequest>(
          SubmitTwoFactorRequest.$_createMessage);
  static SubmitTwoFactorRequest? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  SubmitTwoFactorRequest_Method whichMethod() =>
      _SubmitTwoFactorRequest_MethodByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  void clearMethod() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $0.SMSCodeLogin get sms => $_getN(0);
  @$pb.TagNumber(1)
  set sms($0.SMSCodeLogin value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSms() => $_has(0);
  @$pb.TagNumber(1)
  void clearSms() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SMSCodeLogin ensureSms() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.EmailCodeLogin get email => $_getN(1);
  @$pb.TagNumber(2)
  set email($0.EmailCodeLogin value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEmail() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmail() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.EmailCodeLogin ensureEmail() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.AuthenticatorAppLogin get totp => $_getN(2);
  @$pb.TagNumber(3)
  set totp($0.AuthenticatorAppLogin value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTotp() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotp() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.AuthenticatorAppLogin ensureTotp() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.SingeUseCodeLogin get singleUse => $_getN(3);
  @$pb.TagNumber(4)
  set singleUse($0.SingeUseCodeLogin value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSingleUse() => $_has(3);
  @$pb.TagNumber(4)
  void clearSingleUse() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.SingeUseCodeLogin ensureSingleUse() => $_ensure(3);
}

class SubmitTwoFactorResponse extends $pb.GeneratedMessage {
  factory SubmitTwoFactorResponse({
    $core.String? accessToken,
    $core.String? refreshToken,
  }) {
    final result = SubmitTwoFactorResponse._();
    if (accessToken != null) result.accessToken = accessToken;
    if (refreshToken != null) result.refreshToken = refreshToken;
    return result;
  }

  SubmitTwoFactorResponse._();

  factory SubmitTwoFactorResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitTwoFactorResponse()..mergeFromBuffer(data, registry);
  factory SubmitTwoFactorResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitTwoFactorResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitTwoFactorResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SubmitTwoFactorResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'accessToken')
    ..aOS(2, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTwoFactorResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTwoFactorResponse copyWith(
          void Function(SubmitTwoFactorResponse) updates) =>
      super.copyWith((message) => updates(message as SubmitTwoFactorResponse))
          as SubmitTwoFactorResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubmitTwoFactorResponse() / SubmitTwoFactorResponse.new instead')
  static SubmitTwoFactorResponse create() => SubmitTwoFactorResponse._();
  static $pb.GeneratedMessage $_createMessage() => SubmitTwoFactorResponse._();
  @$core.override
  SubmitTwoFactorResponse createEmptyInstance() => SubmitTwoFactorResponse._();
  @$core.pragma('dart2js:noInline')
  static SubmitTwoFactorResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubmitTwoFactorResponse>(
          SubmitTwoFactorResponse.$_createMessage);
  static SubmitTwoFactorResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accessToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set accessToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccessToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccessToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get refreshToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set refreshToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRefreshToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshToken() => $_clearField(2);
}

class SendSmsCodeRequest extends $pb.GeneratedMessage {
  factory SendSmsCodeRequest({
    $core.String? phoneNumber,
  }) {
    final result = SendSmsCodeRequest._();
    if (phoneNumber != null) result.phoneNumber = phoneNumber;
    return result;
  }

  SendSmsCodeRequest._();

  factory SendSmsCodeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSmsCodeRequest()..mergeFromBuffer(data, registry);
  factory SendSmsCodeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSmsCodeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendSmsCodeRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SendSmsCodeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'phoneNumber')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSmsCodeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSmsCodeRequest copyWith(void Function(SendSmsCodeRequest) updates) =>
      super.copyWith((message) => updates(message as SendSmsCodeRequest))
          as SendSmsCodeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendSmsCodeRequest() / SendSmsCodeRequest.new instead')
  static SendSmsCodeRequest create() => SendSmsCodeRequest._();
  static $pb.GeneratedMessage $_createMessage() => SendSmsCodeRequest._();
  @$core.override
  SendSmsCodeRequest createEmptyInstance() => SendSmsCodeRequest._();
  @$core.pragma('dart2js:noInline')
  static SendSmsCodeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendSmsCodeRequest>(
          SendSmsCodeRequest.$_createMessage);
  static SendSmsCodeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get phoneNumber => $_getSZ(0);
  @$pb.TagNumber(1)
  set phoneNumber($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPhoneNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhoneNumber() => $_clearField(1);
}

class SendSmsCodeResponse extends $pb.GeneratedMessage {
  factory SendSmsCodeResponse() => SendSmsCodeResponse._();

  SendSmsCodeResponse._();

  factory SendSmsCodeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSmsCodeResponse()..mergeFromBuffer(data, registry);
  factory SendSmsCodeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSmsCodeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendSmsCodeResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SendSmsCodeResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSmsCodeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSmsCodeResponse copyWith(void Function(SendSmsCodeResponse) updates) =>
      super.copyWith((message) => updates(message as SendSmsCodeResponse))
          as SendSmsCodeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SendSmsCodeResponse() / SendSmsCodeResponse.new instead')
  static SendSmsCodeResponse create() => SendSmsCodeResponse._();
  static $pb.GeneratedMessage $_createMessage() => SendSmsCodeResponse._();
  @$core.override
  SendSmsCodeResponse createEmptyInstance() => SendSmsCodeResponse._();
  @$core.pragma('dart2js:noInline')
  static SendSmsCodeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendSmsCodeResponse>(
          SendSmsCodeResponse.$_createMessage);
  static SendSmsCodeResponse? _defaultInstance;
}

class SendEmailCodeRequest extends $pb.GeneratedMessage {
  factory SendEmailCodeRequest({
    $core.String? email,
  }) {
    final result = SendEmailCodeRequest._();
    if (email != null) result.email = email;
    return result;
  }

  SendEmailCodeRequest._();

  factory SendEmailCodeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendEmailCodeRequest()..mergeFromBuffer(data, registry);
  factory SendEmailCodeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendEmailCodeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendEmailCodeRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SendEmailCodeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'email')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendEmailCodeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendEmailCodeRequest copyWith(void Function(SendEmailCodeRequest) updates) =>
      super.copyWith((message) => updates(message as SendEmailCodeRequest))
          as SendEmailCodeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SendEmailCodeRequest() / SendEmailCodeRequest.new instead')
  static SendEmailCodeRequest create() => SendEmailCodeRequest._();
  static $pb.GeneratedMessage $_createMessage() => SendEmailCodeRequest._();
  @$core.override
  SendEmailCodeRequest createEmptyInstance() => SendEmailCodeRequest._();
  @$core.pragma('dart2js:noInline')
  static SendEmailCodeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendEmailCodeRequest>(
          SendEmailCodeRequest.$_createMessage);
  static SendEmailCodeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get email => $_getSZ(0);
  @$pb.TagNumber(1)
  set email($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmail() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmail() => $_clearField(1);
}

class SendEmailCodeResponse extends $pb.GeneratedMessage {
  factory SendEmailCodeResponse() => SendEmailCodeResponse._();

  SendEmailCodeResponse._();

  factory SendEmailCodeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendEmailCodeResponse()..mergeFromBuffer(data, registry);
  factory SendEmailCodeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendEmailCodeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendEmailCodeResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SendEmailCodeResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendEmailCodeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendEmailCodeResponse copyWith(
          void Function(SendEmailCodeResponse) updates) =>
      super.copyWith((message) => updates(message as SendEmailCodeResponse))
          as SendEmailCodeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SendEmailCodeResponse() / SendEmailCodeResponse.new instead')
  static SendEmailCodeResponse create() => SendEmailCodeResponse._();
  static $pb.GeneratedMessage $_createMessage() => SendEmailCodeResponse._();
  @$core.override
  SendEmailCodeResponse createEmptyInstance() => SendEmailCodeResponse._();
  @$core.pragma('dart2js:noInline')
  static SendEmailCodeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendEmailCodeResponse>(
          SendEmailCodeResponse.$_createMessage);
  static SendEmailCodeResponse? _defaultInstance;
}

class GetTwoFactorRequest extends $pb.GeneratedMessage {
  factory GetTwoFactorRequest() => GetTwoFactorRequest._();

  GetTwoFactorRequest._();

  factory GetTwoFactorRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTwoFactorRequest()..mergeFromBuffer(data, registry);
  factory GetTwoFactorRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTwoFactorRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTwoFactorRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: GetTwoFactorRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTwoFactorRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTwoFactorRequest copyWith(void Function(GetTwoFactorRequest) updates) =>
      super.copyWith((message) => updates(message as GetTwoFactorRequest))
          as GetTwoFactorRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetTwoFactorRequest() / GetTwoFactorRequest.new instead')
  static GetTwoFactorRequest create() => GetTwoFactorRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetTwoFactorRequest._();
  @$core.override
  GetTwoFactorRequest createEmptyInstance() => GetTwoFactorRequest._();
  @$core.pragma('dart2js:noInline')
  static GetTwoFactorRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTwoFactorRequest>(
          GetTwoFactorRequest.$_createMessage);
  static GetTwoFactorRequest? _defaultInstance;
}

class GetTwoFactorResponse extends $pb.GeneratedMessage {
  factory GetTwoFactorResponse({
    $core.Iterable<$0.SmsTwoFactorInfo>? sms,
    $core.Iterable<$0.EmailTwoFactorInfo>? email,
    $core.bool? authenticatorApp,
    $core.bool? singleUseCode,
  }) {
    final result = GetTwoFactorResponse._();
    if (sms != null) result.sms.addAll(sms);
    if (email != null) result.email.addAll(email);
    if (authenticatorApp != null) result.authenticatorApp = authenticatorApp;
    if (singleUseCode != null) result.singleUseCode = singleUseCode;
    return result;
  }

  GetTwoFactorResponse._();

  factory GetTwoFactorResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTwoFactorResponse()..mergeFromBuffer(data, registry);
  factory GetTwoFactorResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTwoFactorResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTwoFactorResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: GetTwoFactorResponse.$_createMessage)
    ..pPM<$0.SmsTwoFactorInfo>(1, _omitFieldNames ? '' : 'sms',
        subBuilder: $0.SmsTwoFactorInfo.$_createMessage)
    ..pPM<$0.EmailTwoFactorInfo>(2, _omitFieldNames ? '' : 'email',
        subBuilder: $0.EmailTwoFactorInfo.$_createMessage)
    ..aOB(3, _omitFieldNames ? '' : 'authenticatorApp')
    ..aOB(4, _omitFieldNames ? '' : 'singleUseCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTwoFactorResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTwoFactorResponse copyWith(void Function(GetTwoFactorResponse) updates) =>
      super.copyWith((message) => updates(message as GetTwoFactorResponse))
          as GetTwoFactorResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetTwoFactorResponse() / GetTwoFactorResponse.new instead')
  static GetTwoFactorResponse create() => GetTwoFactorResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetTwoFactorResponse._();
  @$core.override
  GetTwoFactorResponse createEmptyInstance() => GetTwoFactorResponse._();
  @$core.pragma('dart2js:noInline')
  static GetTwoFactorResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTwoFactorResponse>(
          GetTwoFactorResponse.$_createMessage);
  static GetTwoFactorResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.SmsTwoFactorInfo> get sms => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.EmailTwoFactorInfo> get email => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get authenticatorApp => $_getBF(2);
  @$pb.TagNumber(3)
  set authenticatorApp($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAuthenticatorApp() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthenticatorApp() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get singleUseCode => $_getBF(3);
  @$pb.TagNumber(4)
  set singleUseCode($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSingleUseCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearSingleUseCode() => $_clearField(4);
}

class AuthServiceApi {
  final $pb.RpcClient _client;

  AuthServiceApi(this._client);

  $async.Future<LoginResponse> login(
          $pb.ClientContext? ctx, LoginRequest request) =>
      _client.invoke<LoginResponse>(
          ctx, 'AuthService', 'Login', request, LoginResponse());
  $async.Future<RefreshTokenResponse> refreshToken(
          $pb.ClientContext? ctx, RefreshTokenRequest request) =>
      _client.invoke<RefreshTokenResponse>(
          ctx, 'AuthService', 'RefreshToken', request, RefreshTokenResponse());
  $async.Future<LogoutResponse> logout(
          $pb.ClientContext? ctx, LogoutRequest request) =>
      _client.invoke<LogoutResponse>(
          ctx, 'AuthService', 'Logout', request, LogoutResponse());
  $async.Future<SubmitTwoFactorResponse> submitTwoFactor(
          $pb.ClientContext? ctx, SubmitTwoFactorRequest request) =>
      _client.invoke<SubmitTwoFactorResponse>(ctx, 'AuthService',
          'SubmitTwoFactor', request, SubmitTwoFactorResponse());
  $async.Future<SendSmsCodeResponse> sendSmsCode(
          $pb.ClientContext? ctx, SendSmsCodeRequest request) =>
      _client.invoke<SendSmsCodeResponse>(
          ctx, 'AuthService', 'SendSmsCode', request, SendSmsCodeResponse());
  $async.Future<SendEmailCodeResponse> sendEmailCode(
          $pb.ClientContext? ctx, SendEmailCodeRequest request) =>
      _client.invoke<SendEmailCodeResponse>(ctx, 'AuthService', 'SendEmailCode',
          request, SendEmailCodeResponse());

  /// Requires 2FA authentication
  $async.Future<GetTwoFactorResponse> getTwoFactor(
          $pb.ClientContext? ctx, GetTwoFactorRequest request) =>
      _client.invoke<GetTwoFactorResponse>(
          ctx, 'AuthService', 'GetTwoFactor', request, GetTwoFactorResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
