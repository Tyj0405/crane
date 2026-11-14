// This is a generated file - do not edit.
//
// Generated from harbour/tenant/v1/register_tenant.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class RegisterTenantInformation extends $pb.GeneratedMessage {
  factory RegisterTenantInformation({
    $core.String? identifier,
    $core.String? name,
  }) {
    final result = RegisterTenantInformation._();
    if (identifier != null) result.identifier = identifier;
    if (name != null) result.name = name;
    return result;
  }

  RegisterTenantInformation._();

  factory RegisterTenantInformation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterTenantInformation()..mergeFromBuffer(data, registry);
  factory RegisterTenantInformation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterTenantInformation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterTenantInformation',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.tenant.v1'),
      createEmptyInstance: RegisterTenantInformation.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'identifier')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterTenantInformation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterTenantInformation copyWith(
          void Function(RegisterTenantInformation) updates) =>
      super.copyWith((message) => updates(message as RegisterTenantInformation))
          as RegisterTenantInformation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegisterTenantInformation() / RegisterTenantInformation.new instead')
  static RegisterTenantInformation create() => RegisterTenantInformation._();
  static $pb.GeneratedMessage $_createMessage() =>
      RegisterTenantInformation._();
  @$core.override
  RegisterTenantInformation createEmptyInstance() =>
      RegisterTenantInformation._();
  @$core.pragma('dart2js:noInline')
  static RegisterTenantInformation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterTenantInformation>(
          RegisterTenantInformation.$_createMessage);
  static RegisterTenantInformation? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get identifier => $_getSZ(0);
  @$pb.TagNumber(1)
  set identifier($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIdentifier() => $_has(0);
  @$pb.TagNumber(1)
  void clearIdentifier() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
