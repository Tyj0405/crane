// This is a generated file - do not edit.
//
// Generated from harbour/tenant/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../account/v1/register_account.pb.dart' as $1;
import 'register_tenant.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class RegisterTenantRequest extends $pb.GeneratedMessage {
  factory RegisterTenantRequest({
    $0.RegisterTenantInformation? tenant,
    $1.RegisterUser? rootUser,
  }) {
    final result = RegisterTenantRequest._();
    if (tenant != null) result.tenant = tenant;
    if (rootUser != null) result.rootUser = rootUser;
    return result;
  }

  RegisterTenantRequest._();

  factory RegisterTenantRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterTenantRequest()..mergeFromBuffer(data, registry);
  factory RegisterTenantRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterTenantRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterTenantRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.tenant.v1'),
      createEmptyInstance: RegisterTenantRequest.$_createMessage)
    ..aOM<$0.RegisterTenantInformation>(1, _omitFieldNames ? '' : 'tenant',
        subBuilder: $0.RegisterTenantInformation.$_createMessage)
    ..aOM<$1.RegisterUser>(2, _omitFieldNames ? '' : 'rootUser',
        subBuilder: $1.RegisterUser.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterTenantRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterTenantRequest copyWith(
          void Function(RegisterTenantRequest) updates) =>
      super.copyWith((message) => updates(message as RegisterTenantRequest))
          as RegisterTenantRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegisterTenantRequest() / RegisterTenantRequest.new instead')
  static RegisterTenantRequest create() => RegisterTenantRequest._();
  static $pb.GeneratedMessage $_createMessage() => RegisterTenantRequest._();
  @$core.override
  RegisterTenantRequest createEmptyInstance() => RegisterTenantRequest._();
  @$core.pragma('dart2js:noInline')
  static RegisterTenantRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterTenantRequest>(
          RegisterTenantRequest.$_createMessage);
  static RegisterTenantRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $0.RegisterTenantInformation get tenant => $_getN(0);
  @$pb.TagNumber(1)
  set tenant($0.RegisterTenantInformation value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTenant() => $_has(0);
  @$pb.TagNumber(1)
  void clearTenant() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.RegisterTenantInformation ensureTenant() => $_ensure(0);

  @$pb.TagNumber(2)
  $1.RegisterUser get rootUser => $_getN(1);
  @$pb.TagNumber(2)
  set rootUser($1.RegisterUser value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRootUser() => $_has(1);
  @$pb.TagNumber(2)
  void clearRootUser() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.RegisterUser ensureRootUser() => $_ensure(1);
}

class RegisterTenantResponse extends $pb.GeneratedMessage {
  factory RegisterTenantResponse() => RegisterTenantResponse._();

  RegisterTenantResponse._();

  factory RegisterTenantResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterTenantResponse()..mergeFromBuffer(data, registry);
  factory RegisterTenantResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterTenantResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterTenantResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.tenant.v1'),
      createEmptyInstance: RegisterTenantResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterTenantResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterTenantResponse copyWith(
          void Function(RegisterTenantResponse) updates) =>
      super.copyWith((message) => updates(message as RegisterTenantResponse))
          as RegisterTenantResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegisterTenantResponse() / RegisterTenantResponse.new instead')
  static RegisterTenantResponse create() => RegisterTenantResponse._();
  static $pb.GeneratedMessage $_createMessage() => RegisterTenantResponse._();
  @$core.override
  RegisterTenantResponse createEmptyInstance() => RegisterTenantResponse._();
  @$core.pragma('dart2js:noInline')
  static RegisterTenantResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterTenantResponse>(
          RegisterTenantResponse.$_createMessage);
  static RegisterTenantResponse? _defaultInstance;
}

class RequestTenantDeletionRequest extends $pb.GeneratedMessage {
  factory RequestTenantDeletionRequest({
    $fixnum.Int64? tenantId,
  }) {
    final result = RequestTenantDeletionRequest._();
    if (tenantId != null) result.tenantId = tenantId;
    return result;
  }

  RequestTenantDeletionRequest._();

  factory RequestTenantDeletionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RequestTenantDeletionRequest()..mergeFromBuffer(data, registry);
  factory RequestTenantDeletionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RequestTenantDeletionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestTenantDeletionRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.tenant.v1'),
      createEmptyInstance: RequestTenantDeletionRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'tenantId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestTenantDeletionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestTenantDeletionRequest copyWith(
          void Function(RequestTenantDeletionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RequestTenantDeletionRequest))
          as RequestTenantDeletionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RequestTenantDeletionRequest() / RequestTenantDeletionRequest.new instead')
  static RequestTenantDeletionRequest create() =>
      RequestTenantDeletionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RequestTenantDeletionRequest._();
  @$core.override
  RequestTenantDeletionRequest createEmptyInstance() =>
      RequestTenantDeletionRequest._();
  @$core.pragma('dart2js:noInline')
  static RequestTenantDeletionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestTenantDeletionRequest>(
          RequestTenantDeletionRequest.$_createMessage);
  static RequestTenantDeletionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get tenantId => $_getI64(0);
  @$pb.TagNumber(1)
  set tenantId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTenantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTenantId() => $_clearField(1);
}

class RequestTenantDeletionResponse extends $pb.GeneratedMessage {
  factory RequestTenantDeletionResponse() => RequestTenantDeletionResponse._();

  RequestTenantDeletionResponse._();

  factory RequestTenantDeletionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RequestTenantDeletionResponse()..mergeFromBuffer(data, registry);
  factory RequestTenantDeletionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RequestTenantDeletionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestTenantDeletionResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.tenant.v1'),
      createEmptyInstance: RequestTenantDeletionResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestTenantDeletionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestTenantDeletionResponse copyWith(
          void Function(RequestTenantDeletionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RequestTenantDeletionResponse))
          as RequestTenantDeletionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RequestTenantDeletionResponse() / RequestTenantDeletionResponse.new instead')
  static RequestTenantDeletionResponse create() =>
      RequestTenantDeletionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RequestTenantDeletionResponse._();
  @$core.override
  RequestTenantDeletionResponse createEmptyInstance() =>
      RequestTenantDeletionResponse._();
  @$core.pragma('dart2js:noInline')
  static RequestTenantDeletionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestTenantDeletionResponse>(
          RequestTenantDeletionResponse.$_createMessage);
  static RequestTenantDeletionResponse? _defaultInstance;
}

class TenantServiceApi {
  final $pb.RpcClient _client;

  TenantServiceApi(this._client);

  $async.Future<RegisterTenantResponse> registerTenant(
          $pb.ClientContext? ctx, RegisterTenantRequest request) =>
      _client.invoke<RegisterTenantResponse>(ctx, 'TenantService',
          'RegisterTenant', request, RegisterTenantResponse());
  $async.Future<RequestTenantDeletionResponse> requestTenantDeletion(
          $pb.ClientContext? ctx, RequestTenantDeletionRequest request) =>
      _client.invoke<RequestTenantDeletionResponse>(ctx, 'TenantService',
          'RequestTenantDeletion', request, RequestTenantDeletionResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
