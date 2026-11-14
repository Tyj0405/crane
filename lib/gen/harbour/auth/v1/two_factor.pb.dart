// This is a generated file - do not edit.
//
// Generated from harbour/auth/v1/two_factor.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class SmsTwoFactorInfo extends $pb.GeneratedMessage {
  factory SmsTwoFactorInfo({
    $core.String? phoneNumber,
  }) {
    final result = SmsTwoFactorInfo._();
    if (phoneNumber != null) result.phoneNumber = phoneNumber;
    return result;
  }

  SmsTwoFactorInfo._();

  factory SmsTwoFactorInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SmsTwoFactorInfo()..mergeFromBuffer(data, registry);
  factory SmsTwoFactorInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SmsTwoFactorInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SmsTwoFactorInfo',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SmsTwoFactorInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'phoneNumber')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmsTwoFactorInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmsTwoFactorInfo copyWith(void Function(SmsTwoFactorInfo) updates) =>
      super.copyWith((message) => updates(message as SmsTwoFactorInfo))
          as SmsTwoFactorInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SmsTwoFactorInfo() / SmsTwoFactorInfo.new instead')
  static SmsTwoFactorInfo create() => SmsTwoFactorInfo._();
  static $pb.GeneratedMessage $_createMessage() => SmsTwoFactorInfo._();
  @$core.override
  SmsTwoFactorInfo createEmptyInstance() => SmsTwoFactorInfo._();
  @$core.pragma('dart2js:noInline')
  static SmsTwoFactorInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SmsTwoFactorInfo>(
          SmsTwoFactorInfo.$_createMessage);
  static SmsTwoFactorInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get phoneNumber => $_getSZ(0);
  @$pb.TagNumber(1)
  set phoneNumber($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPhoneNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhoneNumber() => $_clearField(1);
}

class EmailTwoFactorInfo extends $pb.GeneratedMessage {
  factory EmailTwoFactorInfo({
    $core.String? email,
  }) {
    final result = EmailTwoFactorInfo._();
    if (email != null) result.email = email;
    return result;
  }

  EmailTwoFactorInfo._();

  factory EmailTwoFactorInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmailTwoFactorInfo()..mergeFromBuffer(data, registry);
  factory EmailTwoFactorInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmailTwoFactorInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmailTwoFactorInfo',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: EmailTwoFactorInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'email')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmailTwoFactorInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmailTwoFactorInfo copyWith(void Function(EmailTwoFactorInfo) updates) =>
      super.copyWith((message) => updates(message as EmailTwoFactorInfo))
          as EmailTwoFactorInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmailTwoFactorInfo() / EmailTwoFactorInfo.new instead')
  static EmailTwoFactorInfo create() => EmailTwoFactorInfo._();
  static $pb.GeneratedMessage $_createMessage() => EmailTwoFactorInfo._();
  @$core.override
  EmailTwoFactorInfo createEmptyInstance() => EmailTwoFactorInfo._();
  @$core.pragma('dart2js:noInline')
  static EmailTwoFactorInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmailTwoFactorInfo>(
          EmailTwoFactorInfo.$_createMessage);
  static EmailTwoFactorInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get email => $_getSZ(0);
  @$pb.TagNumber(1)
  set email($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmail() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmail() => $_clearField(1);
}

class SMSCodeLogin extends $pb.GeneratedMessage {
  factory SMSCodeLogin({
    $core.String? phoneNumber,
    $core.String? code,
  }) {
    final result = SMSCodeLogin._();
    if (phoneNumber != null) result.phoneNumber = phoneNumber;
    if (code != null) result.code = code;
    return result;
  }

  SMSCodeLogin._();

  factory SMSCodeLogin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SMSCodeLogin()..mergeFromBuffer(data, registry);
  factory SMSCodeLogin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SMSCodeLogin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SMSCodeLogin',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SMSCodeLogin.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'phoneNumber')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SMSCodeLogin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SMSCodeLogin copyWith(void Function(SMSCodeLogin) updates) =>
      super.copyWith((message) => updates(message as SMSCodeLogin))
          as SMSCodeLogin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SMSCodeLogin() / SMSCodeLogin.new instead')
  static SMSCodeLogin create() => SMSCodeLogin._();
  static $pb.GeneratedMessage $_createMessage() => SMSCodeLogin._();
  @$core.override
  SMSCodeLogin createEmptyInstance() => SMSCodeLogin._();
  @$core.pragma('dart2js:noInline')
  static SMSCodeLogin getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SMSCodeLogin>(
          SMSCodeLogin.$_createMessage);
  static SMSCodeLogin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get phoneNumber => $_getSZ(0);
  @$pb.TagNumber(1)
  set phoneNumber($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPhoneNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhoneNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);
}

class EmailCodeLogin extends $pb.GeneratedMessage {
  factory EmailCodeLogin({
    $core.String? email,
    $core.String? code,
  }) {
    final result = EmailCodeLogin._();
    if (email != null) result.email = email;
    if (code != null) result.code = code;
    return result;
  }

  EmailCodeLogin._();

  factory EmailCodeLogin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmailCodeLogin()..mergeFromBuffer(data, registry);
  factory EmailCodeLogin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmailCodeLogin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmailCodeLogin',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: EmailCodeLogin.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'email')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmailCodeLogin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmailCodeLogin copyWith(void Function(EmailCodeLogin) updates) =>
      super.copyWith((message) => updates(message as EmailCodeLogin))
          as EmailCodeLogin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmailCodeLogin() / EmailCodeLogin.new instead')
  static EmailCodeLogin create() => EmailCodeLogin._();
  static $pb.GeneratedMessage $_createMessage() => EmailCodeLogin._();
  @$core.override
  EmailCodeLogin createEmptyInstance() => EmailCodeLogin._();
  @$core.pragma('dart2js:noInline')
  static EmailCodeLogin getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmailCodeLogin>(
          EmailCodeLogin.$_createMessage);
  static EmailCodeLogin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get email => $_getSZ(0);
  @$pb.TagNumber(1)
  set email($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmail() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmail() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);
}

class AuthenticatorAppLogin extends $pb.GeneratedMessage {
  factory AuthenticatorAppLogin({
    $core.String? code,
  }) {
    final result = AuthenticatorAppLogin._();
    if (code != null) result.code = code;
    return result;
  }

  AuthenticatorAppLogin._();

  factory AuthenticatorAppLogin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AuthenticatorAppLogin()..mergeFromBuffer(data, registry);
  factory AuthenticatorAppLogin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AuthenticatorAppLogin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AuthenticatorAppLogin',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: AuthenticatorAppLogin.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AuthenticatorAppLogin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AuthenticatorAppLogin copyWith(
          void Function(AuthenticatorAppLogin) updates) =>
      super.copyWith((message) => updates(message as AuthenticatorAppLogin))
          as AuthenticatorAppLogin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AuthenticatorAppLogin() / AuthenticatorAppLogin.new instead')
  static AuthenticatorAppLogin create() => AuthenticatorAppLogin._();
  static $pb.GeneratedMessage $_createMessage() => AuthenticatorAppLogin._();
  @$core.override
  AuthenticatorAppLogin createEmptyInstance() => AuthenticatorAppLogin._();
  @$core.pragma('dart2js:noInline')
  static AuthenticatorAppLogin getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AuthenticatorAppLogin>(
          AuthenticatorAppLogin.$_createMessage);
  static AuthenticatorAppLogin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);
}

class SingeUseCodeLogin extends $pb.GeneratedMessage {
  factory SingeUseCodeLogin({
    $core.String? code,
  }) {
    final result = SingeUseCodeLogin._();
    if (code != null) result.code = code;
    return result;
  }

  SingeUseCodeLogin._();

  factory SingeUseCodeLogin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SingeUseCodeLogin()..mergeFromBuffer(data, registry);
  factory SingeUseCodeLogin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SingeUseCodeLogin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SingeUseCodeLogin',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.auth.v1'),
      createEmptyInstance: SingeUseCodeLogin.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SingeUseCodeLogin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SingeUseCodeLogin copyWith(void Function(SingeUseCodeLogin) updates) =>
      super.copyWith((message) => updates(message as SingeUseCodeLogin))
          as SingeUseCodeLogin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SingeUseCodeLogin() / SingeUseCodeLogin.new instead')
  static SingeUseCodeLogin create() => SingeUseCodeLogin._();
  static $pb.GeneratedMessage $_createMessage() => SingeUseCodeLogin._();
  @$core.override
  SingeUseCodeLogin createEmptyInstance() => SingeUseCodeLogin._();
  @$core.pragma('dart2js:noInline')
  static SingeUseCodeLogin getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SingeUseCodeLogin>(
          SingeUseCodeLogin.$_createMessage);
  static SingeUseCodeLogin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
