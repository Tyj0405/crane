// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/service.proto.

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
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $5;

import '../../incident/v1/get_incident.pb.dart' as $6;
import '../../shipping/movement/v1/get_shipping_movement.pb.dart' as $7;
import '../../task/v1/get_task.pb.dart' as $8;
import '../../types/v1/location.pb.dart' as $4;
import '../../types/v1/pagination.pb.dart' as $0;
import '../../types/v1/task.pbenum.dart' as $9;
import 'create_dashboard.pb.dart' as $2;
import 'get_dashboard.pb.dart' as $1;
import 'update_dashboard.pb.dart' as $3;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class GetOperationalOverviewRequest extends $pb.GeneratedMessage {
  factory GetOperationalOverviewRequest({
    $fixnum.Int64? portId,
    $core.int? numberOfRecents,
  }) {
    final result = GetOperationalOverviewRequest._();
    if (portId != null) result.portId = portId;
    if (numberOfRecents != null) result.numberOfRecents = numberOfRecents;
    return result;
  }

  GetOperationalOverviewRequest._();

  factory GetOperationalOverviewRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetOperationalOverviewRequest()..mergeFromBuffer(data, registry);
  factory GetOperationalOverviewRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetOperationalOverviewRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetOperationalOverviewRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: GetOperationalOverviewRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'portId')
    ..aI(2, _omitFieldNames ? '' : 'numberOfRecents',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetOperationalOverviewRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetOperationalOverviewRequest copyWith(
          void Function(GetOperationalOverviewRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetOperationalOverviewRequest))
          as GetOperationalOverviewRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetOperationalOverviewRequest() / GetOperationalOverviewRequest.new instead')
  static GetOperationalOverviewRequest create() =>
      GetOperationalOverviewRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetOperationalOverviewRequest._();
  @$core.override
  GetOperationalOverviewRequest createEmptyInstance() =>
      GetOperationalOverviewRequest._();
  @$core.pragma('dart2js:noInline')
  static GetOperationalOverviewRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetOperationalOverviewRequest>(
          GetOperationalOverviewRequest.$_createMessage);
  static GetOperationalOverviewRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get portId => $_getI64(0);
  @$pb.TagNumber(1)
  set portId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPortId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPortId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get numberOfRecents => $_getIZ(1);
  @$pb.TagNumber(2)
  set numberOfRecents($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNumberOfRecents() => $_has(1);
  @$pb.TagNumber(2)
  void clearNumberOfRecents() => $_clearField(2);
}

class GetOperationalOverviewResponse extends $pb.GeneratedMessage {
  factory GetOperationalOverviewResponse({
    OperationalOverview? overview,
  }) {
    final result = GetOperationalOverviewResponse._();
    if (overview != null) result.overview = overview;
    return result;
  }

  GetOperationalOverviewResponse._();

  factory GetOperationalOverviewResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetOperationalOverviewResponse()..mergeFromBuffer(data, registry);
  factory GetOperationalOverviewResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetOperationalOverviewResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetOperationalOverviewResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: GetOperationalOverviewResponse.$_createMessage)
    ..aOM<OperationalOverview>(1, _omitFieldNames ? '' : 'overview',
        subBuilder: OperationalOverview.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetOperationalOverviewResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetOperationalOverviewResponse copyWith(
          void Function(GetOperationalOverviewResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetOperationalOverviewResponse))
          as GetOperationalOverviewResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetOperationalOverviewResponse() / GetOperationalOverviewResponse.new instead')
  static GetOperationalOverviewResponse create() =>
      GetOperationalOverviewResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetOperationalOverviewResponse._();
  @$core.override
  GetOperationalOverviewResponse createEmptyInstance() =>
      GetOperationalOverviewResponse._();
  @$core.pragma('dart2js:noInline')
  static GetOperationalOverviewResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetOperationalOverviewResponse>(
          GetOperationalOverviewResponse.$_createMessage);
  static GetOperationalOverviewResponse? _defaultInstance;

  @$pb.TagNumber(1)
  OperationalOverview get overview => $_getN(0);
  @$pb.TagNumber(1)
  set overview(OperationalOverview value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOverview() => $_has(0);
  @$pb.TagNumber(1)
  void clearOverview() => $_clearField(1);
  @$pb.TagNumber(1)
  OperationalOverview ensureOverview() => $_ensure(0);
}

class ListDashboardsRequest extends $pb.GeneratedMessage {
  factory ListDashboardsRequest({
    $core.String? query,
    $core.Iterable<$fixnum.Int64>? portId,
    $core.Iterable<$fixnum.Int64>? createdByUserId,
    $core.bool? isMyPreference,
    $core.bool? isPortDefault,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListDashboardsRequest._();
    if (query != null) result.query = query;
    if (portId != null) result.portId.addAll(portId);
    if (createdByUserId != null) result.createdByUserId.addAll(createdByUserId);
    if (isMyPreference != null) result.isMyPreference = isMyPreference;
    if (isPortDefault != null) result.isPortDefault = isPortDefault;
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListDashboardsRequest._();

  factory ListDashboardsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDashboardsRequest()..mergeFromBuffer(data, registry);
  factory ListDashboardsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDashboardsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDashboardsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: ListDashboardsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'portId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'createdByUserId', $pb.PbFieldType.K6)
    ..aOB(4, _omitFieldNames ? '' : 'isMyPreference')
    ..aOB(5, _omitFieldNames ? '' : 'isPortDefault')
    ..aOM<$0.PaginationRequest>(6, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDashboardsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDashboardsRequest copyWith(
          void Function(ListDashboardsRequest) updates) =>
      super.copyWith((message) => updates(message as ListDashboardsRequest))
          as ListDashboardsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDashboardsRequest() / ListDashboardsRequest.new instead')
  static ListDashboardsRequest create() => ListDashboardsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListDashboardsRequest._();
  @$core.override
  ListDashboardsRequest createEmptyInstance() => ListDashboardsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListDashboardsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDashboardsRequest>(
          ListDashboardsRequest.$_createMessage);
  static ListDashboardsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get portId => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get createdByUserId => $_getList(2);

  @$pb.TagNumber(4)
  $core.bool get isMyPreference => $_getBF(3);
  @$pb.TagNumber(4)
  set isMyPreference($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsMyPreference() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsMyPreference() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isPortDefault => $_getBF(4);
  @$pb.TagNumber(5)
  set isPortDefault($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsPortDefault() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsPortDefault() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.PaginationRequest get pagination => $_getN(5);
  @$pb.TagNumber(6)
  set pagination($0.PaginationRequest value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPagination() => $_has(5);
  @$pb.TagNumber(6)
  void clearPagination() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.PaginationRequest ensurePagination() => $_ensure(5);
}

class ListDashboardsResponse extends $pb.GeneratedMessage {
  factory ListDashboardsResponse({
    $core.Iterable<$1.DashboardSummary>? details,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListDashboardsResponse._();
    if (details != null) result.details.addAll(details);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListDashboardsResponse._();

  factory ListDashboardsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDashboardsResponse()..mergeFromBuffer(data, registry);
  factory ListDashboardsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListDashboardsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDashboardsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: ListDashboardsResponse.$_createMessage)
    ..pPM<$1.DashboardSummary>(1, _omitFieldNames ? '' : 'details',
        subBuilder: $1.DashboardSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDashboardsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDashboardsResponse copyWith(
          void Function(ListDashboardsResponse) updates) =>
      super.copyWith((message) => updates(message as ListDashboardsResponse))
          as ListDashboardsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListDashboardsResponse() / ListDashboardsResponse.new instead')
  static ListDashboardsResponse create() => ListDashboardsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListDashboardsResponse._();
  @$core.override
  ListDashboardsResponse createEmptyInstance() => ListDashboardsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListDashboardsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDashboardsResponse>(
          ListDashboardsResponse.$_createMessage);
  static ListDashboardsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.DashboardSummary> get details => $_getList(0);

  @$pb.TagNumber(2)
  $0.PaginationResponse get pagination => $_getN(1);
  @$pb.TagNumber(2)
  set pagination($0.PaginationResponse value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPagination() => $_has(1);
  @$pb.TagNumber(2)
  void clearPagination() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.PaginationResponse ensurePagination() => $_ensure(1);
}

class GetDashboardRequest extends $pb.GeneratedMessage {
  factory GetDashboardRequest({
    $fixnum.Int64? id,
  }) {
    final result = GetDashboardRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetDashboardRequest._();

  factory GetDashboardRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDashboardRequest()..mergeFromBuffer(data, registry);
  factory GetDashboardRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDashboardRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDashboardRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: GetDashboardRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDashboardRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDashboardRequest copyWith(void Function(GetDashboardRequest) updates) =>
      super.copyWith((message) => updates(message as GetDashboardRequest))
          as GetDashboardRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetDashboardRequest() / GetDashboardRequest.new instead')
  static GetDashboardRequest create() => GetDashboardRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetDashboardRequest._();
  @$core.override
  GetDashboardRequest createEmptyInstance() => GetDashboardRequest._();
  @$core.pragma('dart2js:noInline')
  static GetDashboardRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetDashboardRequest>(
          GetDashboardRequest.$_createMessage);
  static GetDashboardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class GetDashboardResponse extends $pb.GeneratedMessage {
  factory GetDashboardResponse({
    $1.DashboardDetails? details,
  }) {
    final result = GetDashboardResponse._();
    if (details != null) result.details = details;
    return result;
  }

  GetDashboardResponse._();

  factory GetDashboardResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDashboardResponse()..mergeFromBuffer(data, registry);
  factory GetDashboardResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDashboardResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDashboardResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: GetDashboardResponse.$_createMessage)
    ..aOM<$1.DashboardDetails>(1, _omitFieldNames ? '' : 'details',
        subBuilder: $1.DashboardDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDashboardResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDashboardResponse copyWith(void Function(GetDashboardResponse) updates) =>
      super.copyWith((message) => updates(message as GetDashboardResponse))
          as GetDashboardResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetDashboardResponse() / GetDashboardResponse.new instead')
  static GetDashboardResponse create() => GetDashboardResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetDashboardResponse._();
  @$core.override
  GetDashboardResponse createEmptyInstance() => GetDashboardResponse._();
  @$core.pragma('dart2js:noInline')
  static GetDashboardResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetDashboardResponse>(
          GetDashboardResponse.$_createMessage);
  static GetDashboardResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.DashboardDetails get details => $_getN(0);
  @$pb.TagNumber(1)
  set details($1.DashboardDetails value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetails() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetails() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.DashboardDetails ensureDetails() => $_ensure(0);
}

class CreateDashboardRequest extends $pb.GeneratedMessage {
  factory CreateDashboardRequest({
    $2.CreateDashboard? info,
  }) {
    final result = CreateDashboardRequest._();
    if (info != null) result.info = info;
    return result;
  }

  CreateDashboardRequest._();

  factory CreateDashboardRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDashboardRequest()..mergeFromBuffer(data, registry);
  factory CreateDashboardRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDashboardRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDashboardRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: CreateDashboardRequest.$_createMessage)
    ..aOM<$2.CreateDashboard>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $2.CreateDashboard.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDashboardRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDashboardRequest copyWith(
          void Function(CreateDashboardRequest) updates) =>
      super.copyWith((message) => updates(message as CreateDashboardRequest))
          as CreateDashboardRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateDashboardRequest() / CreateDashboardRequest.new instead')
  static CreateDashboardRequest create() => CreateDashboardRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateDashboardRequest._();
  @$core.override
  CreateDashboardRequest createEmptyInstance() => CreateDashboardRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateDashboardRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDashboardRequest>(
          CreateDashboardRequest.$_createMessage);
  static CreateDashboardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.CreateDashboard get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($2.CreateDashboard value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.CreateDashboard ensureInfo() => $_ensure(0);
}

class CreateDashboardResponse extends $pb.GeneratedMessage {
  factory CreateDashboardResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = CreateDashboardResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  CreateDashboardResponse._();

  factory CreateDashboardResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDashboardResponse()..mergeFromBuffer(data, registry);
  factory CreateDashboardResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDashboardResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDashboardResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: CreateDashboardResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDashboardResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDashboardResponse copyWith(
          void Function(CreateDashboardResponse) updates) =>
      super.copyWith((message) => updates(message as CreateDashboardResponse))
          as CreateDashboardResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateDashboardResponse() / CreateDashboardResponse.new instead')
  static CreateDashboardResponse create() => CreateDashboardResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateDashboardResponse._();
  @$core.override
  CreateDashboardResponse createEmptyInstance() => CreateDashboardResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateDashboardResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDashboardResponse>(
          CreateDashboardResponse.$_createMessage);
  static CreateDashboardResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateDashboardRequest extends $pb.GeneratedMessage {
  factory UpdateDashboardRequest({
    $fixnum.Int64? id,
    $3.UpdateDashboard? info,
  }) {
    final result = UpdateDashboardRequest._();
    if (id != null) result.id = id;
    if (info != null) result.info = info;
    return result;
  }

  UpdateDashboardRequest._();

  factory UpdateDashboardRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDashboardRequest()..mergeFromBuffer(data, registry);
  factory UpdateDashboardRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDashboardRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDashboardRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: UpdateDashboardRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$3.UpdateDashboard>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $3.UpdateDashboard.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDashboardRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDashboardRequest copyWith(
          void Function(UpdateDashboardRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateDashboardRequest))
          as UpdateDashboardRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateDashboardRequest() / UpdateDashboardRequest.new instead')
  static UpdateDashboardRequest create() => UpdateDashboardRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateDashboardRequest._();
  @$core.override
  UpdateDashboardRequest createEmptyInstance() => UpdateDashboardRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateDashboardRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDashboardRequest>(
          UpdateDashboardRequest.$_createMessage);
  static UpdateDashboardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.UpdateDashboard get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($3.UpdateDashboard value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $3.UpdateDashboard ensureInfo() => $_ensure(1);
}

class UpdateDashboardResponse extends $pb.GeneratedMessage {
  factory UpdateDashboardResponse() => UpdateDashboardResponse._();

  UpdateDashboardResponse._();

  factory UpdateDashboardResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDashboardResponse()..mergeFromBuffer(data, registry);
  factory UpdateDashboardResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDashboardResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDashboardResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: UpdateDashboardResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDashboardResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDashboardResponse copyWith(
          void Function(UpdateDashboardResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateDashboardResponse))
          as UpdateDashboardResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateDashboardResponse() / UpdateDashboardResponse.new instead')
  static UpdateDashboardResponse create() => UpdateDashboardResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateDashboardResponse._();
  @$core.override
  UpdateDashboardResponse createEmptyInstance() => UpdateDashboardResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateDashboardResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDashboardResponse>(
          UpdateDashboardResponse.$_createMessage);
  static UpdateDashboardResponse? _defaultInstance;
}

class SetMyDashboardPreferenceRequest extends $pb.GeneratedMessage {
  factory SetMyDashboardPreferenceRequest({
    $fixnum.Int64? id,
    $core.bool? state,
  }) {
    final result = SetMyDashboardPreferenceRequest._();
    if (id != null) result.id = id;
    if (state != null) result.state = state;
    return result;
  }

  SetMyDashboardPreferenceRequest._();

  factory SetMyDashboardPreferenceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMyDashboardPreferenceRequest()..mergeFromBuffer(data, registry);
  factory SetMyDashboardPreferenceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMyDashboardPreferenceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMyDashboardPreferenceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: SetMyDashboardPreferenceRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOB(2, _omitFieldNames ? '' : 'state')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMyDashboardPreferenceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMyDashboardPreferenceRequest copyWith(
          void Function(SetMyDashboardPreferenceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SetMyDashboardPreferenceRequest))
          as SetMyDashboardPreferenceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetMyDashboardPreferenceRequest() / SetMyDashboardPreferenceRequest.new instead')
  static SetMyDashboardPreferenceRequest create() =>
      SetMyDashboardPreferenceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetMyDashboardPreferenceRequest._();
  @$core.override
  SetMyDashboardPreferenceRequest createEmptyInstance() =>
      SetMyDashboardPreferenceRequest._();
  @$core.pragma('dart2js:noInline')
  static SetMyDashboardPreferenceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMyDashboardPreferenceRequest>(
          SetMyDashboardPreferenceRequest.$_createMessage);
  static SetMyDashboardPreferenceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get state => $_getBF(1);
  @$pb.TagNumber(2)
  set state($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);
}

class SetMyDashboardPreferenceResponse extends $pb.GeneratedMessage {
  factory SetMyDashboardPreferenceResponse() =>
      SetMyDashboardPreferenceResponse._();

  SetMyDashboardPreferenceResponse._();

  factory SetMyDashboardPreferenceResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMyDashboardPreferenceResponse()..mergeFromBuffer(data, registry);
  factory SetMyDashboardPreferenceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMyDashboardPreferenceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMyDashboardPreferenceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: SetMyDashboardPreferenceResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMyDashboardPreferenceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMyDashboardPreferenceResponse copyWith(
          void Function(SetMyDashboardPreferenceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SetMyDashboardPreferenceResponse))
          as SetMyDashboardPreferenceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetMyDashboardPreferenceResponse() / SetMyDashboardPreferenceResponse.new instead')
  static SetMyDashboardPreferenceResponse create() =>
      SetMyDashboardPreferenceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetMyDashboardPreferenceResponse._();
  @$core.override
  SetMyDashboardPreferenceResponse createEmptyInstance() =>
      SetMyDashboardPreferenceResponse._();
  @$core.pragma('dart2js:noInline')
  static SetMyDashboardPreferenceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMyDashboardPreferenceResponse>(
          SetMyDashboardPreferenceResponse.$_createMessage);
  static SetMyDashboardPreferenceResponse? _defaultInstance;
}

class SetPortDefaultDashboardPreferenceRequest extends $pb.GeneratedMessage {
  factory SetPortDefaultDashboardPreferenceRequest({
    $fixnum.Int64? id,
    $core.bool? state,
  }) {
    final result = SetPortDefaultDashboardPreferenceRequest._();
    if (id != null) result.id = id;
    if (state != null) result.state = state;
    return result;
  }

  SetPortDefaultDashboardPreferenceRequest._();

  factory SetPortDefaultDashboardPreferenceRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPortDefaultDashboardPreferenceRequest()
        ..mergeFromBuffer(data, registry);
  factory SetPortDefaultDashboardPreferenceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPortDefaultDashboardPreferenceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPortDefaultDashboardPreferenceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance:
          SetPortDefaultDashboardPreferenceRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOB(2, _omitFieldNames ? '' : 'state')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPortDefaultDashboardPreferenceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPortDefaultDashboardPreferenceRequest copyWith(
          void Function(SetPortDefaultDashboardPreferenceRequest) updates) =>
      super.copyWith((message) =>
              updates(message as SetPortDefaultDashboardPreferenceRequest))
          as SetPortDefaultDashboardPreferenceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetPortDefaultDashboardPreferenceRequest() / SetPortDefaultDashboardPreferenceRequest.new instead')
  static SetPortDefaultDashboardPreferenceRequest create() =>
      SetPortDefaultDashboardPreferenceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetPortDefaultDashboardPreferenceRequest._();
  @$core.override
  SetPortDefaultDashboardPreferenceRequest createEmptyInstance() =>
      SetPortDefaultDashboardPreferenceRequest._();
  @$core.pragma('dart2js:noInline')
  static SetPortDefaultDashboardPreferenceRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              SetPortDefaultDashboardPreferenceRequest>(
          SetPortDefaultDashboardPreferenceRequest.$_createMessage);
  static SetPortDefaultDashboardPreferenceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get state => $_getBF(1);
  @$pb.TagNumber(2)
  set state($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);
}

class SetPortDefaultDashboardPreferenceResponse extends $pb.GeneratedMessage {
  factory SetPortDefaultDashboardPreferenceResponse() =>
      SetPortDefaultDashboardPreferenceResponse._();

  SetPortDefaultDashboardPreferenceResponse._();

  factory SetPortDefaultDashboardPreferenceResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPortDefaultDashboardPreferenceResponse()
        ..mergeFromBuffer(data, registry);
  factory SetPortDefaultDashboardPreferenceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPortDefaultDashboardPreferenceResponse()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPortDefaultDashboardPreferenceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance:
          SetPortDefaultDashboardPreferenceResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPortDefaultDashboardPreferenceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPortDefaultDashboardPreferenceResponse copyWith(
          void Function(SetPortDefaultDashboardPreferenceResponse) updates) =>
      super.copyWith((message) =>
              updates(message as SetPortDefaultDashboardPreferenceResponse))
          as SetPortDefaultDashboardPreferenceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetPortDefaultDashboardPreferenceResponse() / SetPortDefaultDashboardPreferenceResponse.new instead')
  static SetPortDefaultDashboardPreferenceResponse create() =>
      SetPortDefaultDashboardPreferenceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetPortDefaultDashboardPreferenceResponse._();
  @$core.override
  SetPortDefaultDashboardPreferenceResponse createEmptyInstance() =>
      SetPortDefaultDashboardPreferenceResponse._();
  @$core.pragma('dart2js:noInline')
  static SetPortDefaultDashboardPreferenceResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              SetPortDefaultDashboardPreferenceResponse>(
          SetPortDefaultDashboardPreferenceResponse.$_createMessage);
  static SetPortDefaultDashboardPreferenceResponse? _defaultInstance;
}

/// Current operational values used by the existing desktop dashboard.
class OperationalOverview extends $pb.GeneratedMessage {
  factory OperationalOverview({
    $4.LocationReference? port,
    $5.Timestamp? generatedAt,
    $fixnum.Int64? openIncidentCount,
    $fixnum.Int64? totalIncidentCount,
    $fixnum.Int64? activeTaskCount,
    $fixnum.Int64? totalTaskCount,
    $fixnum.Int64? cargoRecordCount,
    $fixnum.Int64? shippingMovementCount,
    $core.Iterable<$6.IncidentSummary>? recentIncidents,
    $core.Iterable<TaskStatusCount>? taskStatusCounts,
    $core.Iterable<$7.ShippingMovementSummary>? latestShippingMovements,
    $core.Iterable<OperationalActivity>? recentActivities,
  }) {
    final result = OperationalOverview._();
    if (port != null) result.port = port;
    if (generatedAt != null) result.generatedAt = generatedAt;
    if (openIncidentCount != null) result.openIncidentCount = openIncidentCount;
    if (totalIncidentCount != null)
      result.totalIncidentCount = totalIncidentCount;
    if (activeTaskCount != null) result.activeTaskCount = activeTaskCount;
    if (totalTaskCount != null) result.totalTaskCount = totalTaskCount;
    if (cargoRecordCount != null) result.cargoRecordCount = cargoRecordCount;
    if (shippingMovementCount != null)
      result.shippingMovementCount = shippingMovementCount;
    if (recentIncidents != null) result.recentIncidents.addAll(recentIncidents);
    if (taskStatusCounts != null)
      result.taskStatusCounts.addAll(taskStatusCounts);
    if (latestShippingMovements != null)
      result.latestShippingMovements.addAll(latestShippingMovements);
    if (recentActivities != null)
      result.recentActivities.addAll(recentActivities);
    return result;
  }

  OperationalOverview._();

  factory OperationalOverview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OperationalOverview()..mergeFromBuffer(data, registry);
  factory OperationalOverview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OperationalOverview()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OperationalOverview',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: OperationalOverview.$_createMessage)
    ..aOM<$4.LocationReference>(1, _omitFieldNames ? '' : 'port',
        subBuilder: $4.LocationReference.$_createMessage)
    ..aOM<$5.Timestamp>(2, _omitFieldNames ? '' : 'generatedAt',
        subBuilder: $5.Timestamp.$_createMessage)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'openIncidentCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'totalIncidentCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'activeTaskCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'totalTaskCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'cargoRecordCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'shippingMovementCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<$6.IncidentSummary>(9, _omitFieldNames ? '' : 'recentIncidents',
        subBuilder: $6.IncidentSummary.$_createMessage)
    ..pPM<TaskStatusCount>(10, _omitFieldNames ? '' : 'taskStatusCounts',
        subBuilder: TaskStatusCount.$_createMessage)
    ..pPM<$7.ShippingMovementSummary>(
        11, _omitFieldNames ? '' : 'latestShippingMovements',
        subBuilder: $7.ShippingMovementSummary.$_createMessage)
    ..pPM<OperationalActivity>(12, _omitFieldNames ? '' : 'recentActivities',
        subBuilder: OperationalActivity.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OperationalOverview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OperationalOverview copyWith(void Function(OperationalOverview) updates) =>
      super.copyWith((message) => updates(message as OperationalOverview))
          as OperationalOverview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use OperationalOverview() / OperationalOverview.new instead')
  static OperationalOverview create() => OperationalOverview._();
  static $pb.GeneratedMessage $_createMessage() => OperationalOverview._();
  @$core.override
  OperationalOverview createEmptyInstance() => OperationalOverview._();
  @$core.pragma('dart2js:noInline')
  static OperationalOverview getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OperationalOverview>(
          OperationalOverview.$_createMessage);
  static OperationalOverview? _defaultInstance;

  @$pb.TagNumber(1)
  $4.LocationReference get port => $_getN(0);
  @$pb.TagNumber(1)
  set port($4.LocationReference value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPort() => $_has(0);
  @$pb.TagNumber(1)
  void clearPort() => $_clearField(1);
  @$pb.TagNumber(1)
  $4.LocationReference ensurePort() => $_ensure(0);

  @$pb.TagNumber(2)
  $5.Timestamp get generatedAt => $_getN(1);
  @$pb.TagNumber(2)
  set generatedAt($5.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGeneratedAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearGeneratedAt() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.Timestamp ensureGeneratedAt() => $_ensure(1);

  /// Open incidents are derived from the newest incident log.
  @$pb.TagNumber(3)
  $fixnum.Int64 get openIncidentCount => $_getI64(2);
  @$pb.TagNumber(3)
  set openIncidentCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOpenIncidentCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearOpenIncidentCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get totalIncidentCount => $_getI64(3);
  @$pb.TagNumber(4)
  set totalIncidentCount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalIncidentCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotalIncidentCount() => $_clearField(4);

  /// Active tasks are tasks whose newest log is Pending or Ongoing.
  @$pb.TagNumber(5)
  $fixnum.Int64 get activeTaskCount => $_getI64(4);
  @$pb.TagNumber(5)
  set activeTaskCount($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActiveTaskCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearActiveTaskCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get totalTaskCount => $_getI64(5);
  @$pb.TagNumber(6)
  set totalTaskCount($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalTaskCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearTotalTaskCount() => $_clearField(6);

  /// The current schema does not link cargos or cargo movements directly to a
  /// port, so these two values are system-wide counts.
  @$pb.TagNumber(7)
  $fixnum.Int64 get cargoRecordCount => $_getI64(6);
  @$pb.TagNumber(7)
  set cargoRecordCount($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCargoRecordCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearCargoRecordCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get shippingMovementCount => $_getI64(7);
  @$pb.TagNumber(8)
  set shippingMovementCount($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasShippingMovementCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearShippingMovementCount() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<$6.IncidentSummary> get recentIncidents => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<TaskStatusCount> get taskStatusCounts => $_getList(9);

  @$pb.TagNumber(11)
  $pb.PbList<$7.ShippingMovementSummary> get latestShippingMovements =>
      $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<OperationalActivity> get recentActivities => $_getList(11);
}

class TaskStatusCount extends $pb.GeneratedMessage {
  factory TaskStatusCount({
    $9.TaskStatus? status,
    $fixnum.Int64? count,
  }) {
    final result = TaskStatusCount._();
    if (status != null) result.status = status;
    if (count != null) result.count = count;
    return result;
  }

  TaskStatusCount._();

  factory TaskStatusCount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskStatusCount()..mergeFromBuffer(data, registry);
  factory TaskStatusCount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskStatusCount()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskStatusCount',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: TaskStatusCount.$_createMessage)
    ..aE<$9.TaskStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $9.TaskStatus.values)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'count', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskStatusCount clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskStatusCount copyWith(void Function(TaskStatusCount) updates) =>
      super.copyWith((message) => updates(message as TaskStatusCount))
          as TaskStatusCount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaskStatusCount() / TaskStatusCount.new instead')
  static TaskStatusCount create() => TaskStatusCount._();
  static $pb.GeneratedMessage $_createMessage() => TaskStatusCount._();
  @$core.override
  TaskStatusCount createEmptyInstance() => TaskStatusCount._();
  @$core.pragma('dart2js:noInline')
  static TaskStatusCount getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaskStatusCount>(
          TaskStatusCount.$_createMessage);
  static TaskStatusCount? _defaultInstance;

  @$pb.TagNumber(1)
  $9.TaskStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($9.TaskStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get count => $_getI64(1);
  @$pb.TagNumber(2)
  set count($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearCount() => $_clearField(2);
}

enum OperationalActivity_Record { incident, task, cargoMovement, notSet }

class OperationalActivity extends $pb.GeneratedMessage {
  factory OperationalActivity({
    $6.IncidentSummary? incident,
    $8.TaskSummary? task,
    $7.ShippingMovementSummary? cargoMovement,
    $5.Timestamp? occurredAt,
  }) {
    final result = OperationalActivity._();
    if (incident != null) result.incident = incident;
    if (task != null) result.task = task;
    if (cargoMovement != null) result.cargoMovement = cargoMovement;
    if (occurredAt != null) result.occurredAt = occurredAt;
    return result;
  }

  OperationalActivity._();

  factory OperationalActivity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OperationalActivity()..mergeFromBuffer(data, registry);
  factory OperationalActivity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OperationalActivity()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, OperationalActivity_Record>
      _OperationalActivity_RecordByTag = {
    1: OperationalActivity_Record.incident,
    2: OperationalActivity_Record.task,
    3: OperationalActivity_Record.cargoMovement,
    0: OperationalActivity_Record.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OperationalActivity',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: OperationalActivity.$_createMessage)
    ..oo(0, [1, 2, 3])
    ..aOM<$6.IncidentSummary>(1, _omitFieldNames ? '' : 'incident',
        subBuilder: $6.IncidentSummary.$_createMessage)
    ..aOM<$8.TaskSummary>(2, _omitFieldNames ? '' : 'task',
        subBuilder: $8.TaskSummary.$_createMessage)
    ..aOM<$7.ShippingMovementSummary>(3, _omitFieldNames ? '' : 'cargoMovement',
        subBuilder: $7.ShippingMovementSummary.$_createMessage)
    ..aOM<$5.Timestamp>(4, _omitFieldNames ? '' : 'occurredAt',
        subBuilder: $5.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OperationalActivity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OperationalActivity copyWith(void Function(OperationalActivity) updates) =>
      super.copyWith((message) => updates(message as OperationalActivity))
          as OperationalActivity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use OperationalActivity() / OperationalActivity.new instead')
  static OperationalActivity create() => OperationalActivity._();
  static $pb.GeneratedMessage $_createMessage() => OperationalActivity._();
  @$core.override
  OperationalActivity createEmptyInstance() => OperationalActivity._();
  @$core.pragma('dart2js:noInline')
  static OperationalActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OperationalActivity>(
          OperationalActivity.$_createMessage);
  static OperationalActivity? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  OperationalActivity_Record whichRecord() =>
      _OperationalActivity_RecordByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  void clearRecord() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $6.IncidentSummary get incident => $_getN(0);
  @$pb.TagNumber(1)
  set incident($6.IncidentSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasIncident() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncident() => $_clearField(1);
  @$pb.TagNumber(1)
  $6.IncidentSummary ensureIncident() => $_ensure(0);

  @$pb.TagNumber(2)
  $8.TaskSummary get task => $_getN(1);
  @$pb.TagNumber(2)
  set task($8.TaskSummary value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTask() => $_has(1);
  @$pb.TagNumber(2)
  void clearTask() => $_clearField(2);
  @$pb.TagNumber(2)
  $8.TaskSummary ensureTask() => $_ensure(1);

  @$pb.TagNumber(3)
  $7.ShippingMovementSummary get cargoMovement => $_getN(2);
  @$pb.TagNumber(3)
  set cargoMovement($7.ShippingMovementSummary value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCargoMovement() => $_has(2);
  @$pb.TagNumber(3)
  void clearCargoMovement() => $_clearField(3);
  @$pb.TagNumber(3)
  $7.ShippingMovementSummary ensureCargoMovement() => $_ensure(2);

  @$pb.TagNumber(4)
  $5.Timestamp get occurredAt => $_getN(3);
  @$pb.TagNumber(4)
  set occurredAt($5.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasOccurredAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearOccurredAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $5.Timestamp ensureOccurredAt() => $_ensure(3);
}

class UserDashboardServiceApi {
  final $pb.RpcClient _client;

  UserDashboardServiceApi(this._client);

  /// Returns the current operational statistics and recent activities displayed
  /// by the dashboard UI.
  $async.Future<GetOperationalOverviewResponse> getOperationalOverview(
          $pb.ClientContext? ctx, GetOperationalOverviewRequest request) =>
      _client.invoke<GetOperationalOverviewResponse>(
          ctx,
          'UserDashboardService',
          'GetOperationalOverview',
          request,
          GetOperationalOverviewResponse());

  /// Adds or removes a dashboard from the authenticated user's preferences.
  $async.Future<SetMyDashboardPreferenceResponse> setMyDashboardPreference(
          $pb.ClientContext? ctx, SetMyDashboardPreferenceRequest request) =>
      _client.invoke<SetMyDashboardPreferenceResponse>(
          ctx,
          'UserDashboardService',
          'SetMyDashboardPreference',
          request,
          SetMyDashboardPreferenceResponse());
}

class DashboardServiceApi {
  final $pb.RpcClient _client;

  DashboardServiceApi(this._client);

  /// Returns dashboards available for one port.
  $async.Future<ListDashboardsResponse> listDashboards(
          $pb.ClientContext? ctx, ListDashboardsRequest request) =>
      _client.invoke<ListDashboardsResponse>(ctx, 'DashboardService',
          'ListDashboards', request, ListDashboardsResponse());

  /// Returns one dashboard and its ordered layout components.
  $async.Future<GetDashboardResponse> getDashboard(
          $pb.ClientContext? ctx, GetDashboardRequest request) =>
      _client.invoke<GetDashboardResponse>(ctx, 'DashboardService',
          'GetDashboard', request, GetDashboardResponse());

  /// Creates a dashboard and its initial layout for the authenticated user.
  $async.Future<CreateDashboardResponse> createDashboard(
          $pb.ClientContext? ctx, CreateDashboardRequest request) =>
      _client.invoke<CreateDashboardResponse>(ctx, 'DashboardService',
          'CreateDashboard', request, CreateDashboardResponse());

  /// Updates the dashboard name and replaces its complete layout.
  $async.Future<UpdateDashboardResponse> updateDashboard(
          $pb.ClientContext? ctx, UpdateDashboardRequest request) =>
      _client.invoke<UpdateDashboardResponse>(ctx, 'DashboardService',
          'UpdateDashboard', request, UpdateDashboardResponse());

  /// Administrator operations for dashboards shared by default for a port.
  $async.Future<SetPortDefaultDashboardPreferenceResponse>
      setPortDefaultDashboardPreference($pb.ClientContext? ctx,
              SetPortDefaultDashboardPreferenceRequest request) =>
          _client.invoke<SetPortDefaultDashboardPreferenceResponse>(
              ctx,
              'DashboardService',
              'SetPortDefaultDashboardPreference',
              request,
              SetPortDefaultDashboardPreferenceResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
