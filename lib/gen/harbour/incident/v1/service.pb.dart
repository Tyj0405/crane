// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/service.proto.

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

import '../../types/v1/incident.pbenum.dart' as $6;
import '../../types/v1/pagination.pb.dart' as $0;
import 'append_incident_log.pb.dart' as $4;
import 'create_incident.pb.dart' as $2;
import 'get_incident.pb.dart' as $1;
import 'update_incident.pb.dart' as $3;
import 'update_incident_log.pb.dart' as $5;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListIncidentsRequest extends $pb.GeneratedMessage {
  factory ListIncidentsRequest({
    $core.String? query,
    $core.Iterable<$fixnum.Int64>? portId,
    $core.Iterable<$6.IncidentStatus>? latestStatus,
    $core.Iterable<$fixnum.Int64>? createdByUserId,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListIncidentsRequest._();
    if (query != null) result.query = query;
    if (portId != null) result.portId.addAll(portId);
    if (latestStatus != null) result.latestStatus.addAll(latestStatus);
    if (createdByUserId != null) result.createdByUserId.addAll(createdByUserId);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListIncidentsRequest._();

  factory ListIncidentsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListIncidentsRequest()..mergeFromBuffer(data, registry);
  factory ListIncidentsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListIncidentsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListIncidentsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: ListIncidentsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'portId', $pb.PbFieldType.K6)
    ..pc<$6.IncidentStatus>(
        3, _omitFieldNames ? '' : 'latestStatus', $pb.PbFieldType.KE,
        valueOf: $6.IncidentStatus.valueOf,
        enumValues: $6.IncidentStatus.values,
        defaultEnumValue: $6.IncidentStatus.INCIDENT_STATUS_UNSPECIFIED)
    ..p<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'createdByUserId', $pb.PbFieldType.K6)
    ..aOM<$0.PaginationRequest>(5, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListIncidentsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListIncidentsRequest copyWith(void Function(ListIncidentsRequest) updates) =>
      super.copyWith((message) => updates(message as ListIncidentsRequest))
          as ListIncidentsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListIncidentsRequest() / ListIncidentsRequest.new instead')
  static ListIncidentsRequest create() => ListIncidentsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListIncidentsRequest._();
  @$core.override
  ListIncidentsRequest createEmptyInstance() => ListIncidentsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListIncidentsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListIncidentsRequest>(
          ListIncidentsRequest.$_createMessage);
  static ListIncidentsRequest? _defaultInstance;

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
  $pb.PbList<$6.IncidentStatus> get latestStatus => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$fixnum.Int64> get createdByUserId => $_getList(3);

  @$pb.TagNumber(5)
  $0.PaginationRequest get pagination => $_getN(4);
  @$pb.TagNumber(5)
  set pagination($0.PaginationRequest value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPagination() => $_has(4);
  @$pb.TagNumber(5)
  void clearPagination() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.PaginationRequest ensurePagination() => $_ensure(4);
}

class ListIncidentsResponse extends $pb.GeneratedMessage {
  factory ListIncidentsResponse({
    $core.Iterable<$1.IncidentSummary>? results,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListIncidentsResponse._();
    if (results != null) result.results.addAll(results);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListIncidentsResponse._();

  factory ListIncidentsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListIncidentsResponse()..mergeFromBuffer(data, registry);
  factory ListIncidentsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListIncidentsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListIncidentsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: ListIncidentsResponse.$_createMessage)
    ..pPM<$1.IncidentSummary>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $1.IncidentSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListIncidentsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListIncidentsResponse copyWith(
          void Function(ListIncidentsResponse) updates) =>
      super.copyWith((message) => updates(message as ListIncidentsResponse))
          as ListIncidentsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListIncidentsResponse() / ListIncidentsResponse.new instead')
  static ListIncidentsResponse create() => ListIncidentsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListIncidentsResponse._();
  @$core.override
  ListIncidentsResponse createEmptyInstance() => ListIncidentsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListIncidentsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListIncidentsResponse>(
          ListIncidentsResponse.$_createMessage);
  static ListIncidentsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.IncidentSummary> get results => $_getList(0);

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

class GetIncidentRequest extends $pb.GeneratedMessage {
  factory GetIncidentRequest({
    $fixnum.Int64? id,
  }) {
    final result = GetIncidentRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetIncidentRequest._();

  factory GetIncidentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIncidentRequest()..mergeFromBuffer(data, registry);
  factory GetIncidentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIncidentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetIncidentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: GetIncidentRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIncidentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIncidentRequest copyWith(void Function(GetIncidentRequest) updates) =>
      super.copyWith((message) => updates(message as GetIncidentRequest))
          as GetIncidentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetIncidentRequest() / GetIncidentRequest.new instead')
  static GetIncidentRequest create() => GetIncidentRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetIncidentRequest._();
  @$core.override
  GetIncidentRequest createEmptyInstance() => GetIncidentRequest._();
  @$core.pragma('dart2js:noInline')
  static GetIncidentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetIncidentRequest>(
          GetIncidentRequest.$_createMessage);
  static GetIncidentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class GetIncidentResponse extends $pb.GeneratedMessage {
  factory GetIncidentResponse({
    $1.IncidentDetails? details,
  }) {
    final result = GetIncidentResponse._();
    if (details != null) result.details = details;
    return result;
  }

  GetIncidentResponse._();

  factory GetIncidentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIncidentResponse()..mergeFromBuffer(data, registry);
  factory GetIncidentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetIncidentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetIncidentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: GetIncidentResponse.$_createMessage)
    ..aOM<$1.IncidentDetails>(1, _omitFieldNames ? '' : 'details',
        subBuilder: $1.IncidentDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIncidentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetIncidentResponse copyWith(void Function(GetIncidentResponse) updates) =>
      super.copyWith((message) => updates(message as GetIncidentResponse))
          as GetIncidentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetIncidentResponse() / GetIncidentResponse.new instead')
  static GetIncidentResponse create() => GetIncidentResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetIncidentResponse._();
  @$core.override
  GetIncidentResponse createEmptyInstance() => GetIncidentResponse._();
  @$core.pragma('dart2js:noInline')
  static GetIncidentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetIncidentResponse>(
          GetIncidentResponse.$_createMessage);
  static GetIncidentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.IncidentDetails get details => $_getN(0);
  @$pb.TagNumber(1)
  set details($1.IncidentDetails value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetails() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetails() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.IncidentDetails ensureDetails() => $_ensure(0);
}

class CreateIncidentRequest extends $pb.GeneratedMessage {
  factory CreateIncidentRequest({
    $2.CreateIncident? info,
  }) {
    final result = CreateIncidentRequest._();
    if (info != null) result.info = info;
    return result;
  }

  CreateIncidentRequest._();

  factory CreateIncidentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateIncidentRequest()..mergeFromBuffer(data, registry);
  factory CreateIncidentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateIncidentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateIncidentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: CreateIncidentRequest.$_createMessage)
    ..aOM<$2.CreateIncident>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $2.CreateIncident.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateIncidentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateIncidentRequest copyWith(
          void Function(CreateIncidentRequest) updates) =>
      super.copyWith((message) => updates(message as CreateIncidentRequest))
          as CreateIncidentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateIncidentRequest() / CreateIncidentRequest.new instead')
  static CreateIncidentRequest create() => CreateIncidentRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateIncidentRequest._();
  @$core.override
  CreateIncidentRequest createEmptyInstance() => CreateIncidentRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateIncidentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateIncidentRequest>(
          CreateIncidentRequest.$_createMessage);
  static CreateIncidentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.CreateIncident get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($2.CreateIncident value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.CreateIncident ensureInfo() => $_ensure(0);
}

class CreateIncidentResponse extends $pb.GeneratedMessage {
  factory CreateIncidentResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = CreateIncidentResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  CreateIncidentResponse._();

  factory CreateIncidentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateIncidentResponse()..mergeFromBuffer(data, registry);
  factory CreateIncidentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateIncidentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateIncidentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: CreateIncidentResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateIncidentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateIncidentResponse copyWith(
          void Function(CreateIncidentResponse) updates) =>
      super.copyWith((message) => updates(message as CreateIncidentResponse))
          as CreateIncidentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateIncidentResponse() / CreateIncidentResponse.new instead')
  static CreateIncidentResponse create() => CreateIncidentResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateIncidentResponse._();
  @$core.override
  CreateIncidentResponse createEmptyInstance() => CreateIncidentResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateIncidentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateIncidentResponse>(
          CreateIncidentResponse.$_createMessage);
  static CreateIncidentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateIncidentRequest extends $pb.GeneratedMessage {
  factory UpdateIncidentRequest({
    $fixnum.Int64? id,
    $3.UpdateIncident? info,
  }) {
    final result = UpdateIncidentRequest._();
    if (id != null) result.id = id;
    if (info != null) result.info = info;
    return result;
  }

  UpdateIncidentRequest._();

  factory UpdateIncidentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentRequest()..mergeFromBuffer(data, registry);
  factory UpdateIncidentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateIncidentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: UpdateIncidentRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$3.UpdateIncident>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $3.UpdateIncident.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentRequest copyWith(
          void Function(UpdateIncidentRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateIncidentRequest))
          as UpdateIncidentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateIncidentRequest() / UpdateIncidentRequest.new instead')
  static UpdateIncidentRequest create() => UpdateIncidentRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateIncidentRequest._();
  @$core.override
  UpdateIncidentRequest createEmptyInstance() => UpdateIncidentRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateIncidentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateIncidentRequest>(
          UpdateIncidentRequest.$_createMessage);
  static UpdateIncidentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.UpdateIncident get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($3.UpdateIncident value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $3.UpdateIncident ensureInfo() => $_ensure(1);
}

class UpdateIncidentResponse extends $pb.GeneratedMessage {
  factory UpdateIncidentResponse() => UpdateIncidentResponse._();

  UpdateIncidentResponse._();

  factory UpdateIncidentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentResponse()..mergeFromBuffer(data, registry);
  factory UpdateIncidentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateIncidentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: UpdateIncidentResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentResponse copyWith(
          void Function(UpdateIncidentResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateIncidentResponse))
          as UpdateIncidentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateIncidentResponse() / UpdateIncidentResponse.new instead')
  static UpdateIncidentResponse create() => UpdateIncidentResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateIncidentResponse._();
  @$core.override
  UpdateIncidentResponse createEmptyInstance() => UpdateIncidentResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateIncidentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateIncidentResponse>(
          UpdateIncidentResponse.$_createMessage);
  static UpdateIncidentResponse? _defaultInstance;
}

class DeleteIncidentRequest extends $pb.GeneratedMessage {
  factory DeleteIncidentRequest({
    $fixnum.Int64? id,
  }) {
    final result = DeleteIncidentRequest._();
    if (id != null) result.id = id;
    return result;
  }

  DeleteIncidentRequest._();

  factory DeleteIncidentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteIncidentRequest()..mergeFromBuffer(data, registry);
  factory DeleteIncidentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteIncidentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteIncidentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: DeleteIncidentRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteIncidentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteIncidentRequest copyWith(
          void Function(DeleteIncidentRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteIncidentRequest))
          as DeleteIncidentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteIncidentRequest() / DeleteIncidentRequest.new instead')
  static DeleteIncidentRequest create() => DeleteIncidentRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteIncidentRequest._();
  @$core.override
  DeleteIncidentRequest createEmptyInstance() => DeleteIncidentRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteIncidentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteIncidentRequest>(
          DeleteIncidentRequest.$_createMessage);
  static DeleteIncidentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class DeleteIncidentResponse extends $pb.GeneratedMessage {
  factory DeleteIncidentResponse() => DeleteIncidentResponse._();

  DeleteIncidentResponse._();

  factory DeleteIncidentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteIncidentResponse()..mergeFromBuffer(data, registry);
  factory DeleteIncidentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteIncidentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteIncidentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: DeleteIncidentResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteIncidentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteIncidentResponse copyWith(
          void Function(DeleteIncidentResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteIncidentResponse))
          as DeleteIncidentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteIncidentResponse() / DeleteIncidentResponse.new instead')
  static DeleteIncidentResponse create() => DeleteIncidentResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteIncidentResponse._();
  @$core.override
  DeleteIncidentResponse createEmptyInstance() => DeleteIncidentResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteIncidentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteIncidentResponse>(
          DeleteIncidentResponse.$_createMessage);
  static DeleteIncidentResponse? _defaultInstance;
}

class AppendIncidentLogRequest extends $pb.GeneratedMessage {
  factory AppendIncidentLogRequest({
    $fixnum.Int64? id,
    $4.AppendIncidentLog? info,
  }) {
    final result = AppendIncidentLogRequest._();
    if (id != null) result.id = id;
    if (info != null) result.info = info;
    return result;
  }

  AppendIncidentLogRequest._();

  factory AppendIncidentLogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendIncidentLogRequest()..mergeFromBuffer(data, registry);
  factory AppendIncidentLogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendIncidentLogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppendIncidentLogRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: AppendIncidentLogRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$4.AppendIncidentLog>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $4.AppendIncidentLog.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendIncidentLogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendIncidentLogRequest copyWith(
          void Function(AppendIncidentLogRequest) updates) =>
      super.copyWith((message) => updates(message as AppendIncidentLogRequest))
          as AppendIncidentLogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AppendIncidentLogRequest() / AppendIncidentLogRequest.new instead')
  static AppendIncidentLogRequest create() => AppendIncidentLogRequest._();
  static $pb.GeneratedMessage $_createMessage() => AppendIncidentLogRequest._();
  @$core.override
  AppendIncidentLogRequest createEmptyInstance() =>
      AppendIncidentLogRequest._();
  @$core.pragma('dart2js:noInline')
  static AppendIncidentLogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppendIncidentLogRequest>(
          AppendIncidentLogRequest.$_createMessage);
  static AppendIncidentLogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $4.AppendIncidentLog get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($4.AppendIncidentLog value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.AppendIncidentLog ensureInfo() => $_ensure(1);
}

class AppendIncidentLogResponse extends $pb.GeneratedMessage {
  factory AppendIncidentLogResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = AppendIncidentLogResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  AppendIncidentLogResponse._();

  factory AppendIncidentLogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendIncidentLogResponse()..mergeFromBuffer(data, registry);
  factory AppendIncidentLogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendIncidentLogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppendIncidentLogResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: AppendIncidentLogResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendIncidentLogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendIncidentLogResponse copyWith(
          void Function(AppendIncidentLogResponse) updates) =>
      super.copyWith((message) => updates(message as AppendIncidentLogResponse))
          as AppendIncidentLogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AppendIncidentLogResponse() / AppendIncidentLogResponse.new instead')
  static AppendIncidentLogResponse create() => AppendIncidentLogResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      AppendIncidentLogResponse._();
  @$core.override
  AppendIncidentLogResponse createEmptyInstance() =>
      AppendIncidentLogResponse._();
  @$core.pragma('dart2js:noInline')
  static AppendIncidentLogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppendIncidentLogResponse>(
          AppendIncidentLogResponse.$_createMessage);
  static AppendIncidentLogResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateIncidentLogRequest extends $pb.GeneratedMessage {
  factory UpdateIncidentLogRequest({
    $fixnum.Int64? id,
    $5.UpdateIncidentLog? info,
  }) {
    final result = UpdateIncidentLogRequest._();
    if (id != null) result.id = id;
    if (info != null) result.info = info;
    return result;
  }

  UpdateIncidentLogRequest._();

  factory UpdateIncidentLogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentLogRequest()..mergeFromBuffer(data, registry);
  factory UpdateIncidentLogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentLogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateIncidentLogRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: UpdateIncidentLogRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$5.UpdateIncidentLog>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $5.UpdateIncidentLog.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentLogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentLogRequest copyWith(
          void Function(UpdateIncidentLogRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateIncidentLogRequest))
          as UpdateIncidentLogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateIncidentLogRequest() / UpdateIncidentLogRequest.new instead')
  static UpdateIncidentLogRequest create() => UpdateIncidentLogRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateIncidentLogRequest._();
  @$core.override
  UpdateIncidentLogRequest createEmptyInstance() =>
      UpdateIncidentLogRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateIncidentLogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateIncidentLogRequest>(
          UpdateIncidentLogRequest.$_createMessage);
  static UpdateIncidentLogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.UpdateIncidentLog get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($5.UpdateIncidentLog value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.UpdateIncidentLog ensureInfo() => $_ensure(1);
}

class UpdateIncidentLogResponse extends $pb.GeneratedMessage {
  factory UpdateIncidentLogResponse() => UpdateIncidentLogResponse._();

  UpdateIncidentLogResponse._();

  factory UpdateIncidentLogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentLogResponse()..mergeFromBuffer(data, registry);
  factory UpdateIncidentLogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentLogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateIncidentLogResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: UpdateIncidentLogResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentLogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentLogResponse copyWith(
          void Function(UpdateIncidentLogResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateIncidentLogResponse))
          as UpdateIncidentLogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateIncidentLogResponse() / UpdateIncidentLogResponse.new instead')
  static UpdateIncidentLogResponse create() => UpdateIncidentLogResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateIncidentLogResponse._();
  @$core.override
  UpdateIncidentLogResponse createEmptyInstance() =>
      UpdateIncidentLogResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateIncidentLogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateIncidentLogResponse>(
          UpdateIncidentLogResponse.$_createMessage);
  static UpdateIncidentLogResponse? _defaultInstance;
}

class RemoveIncidentLogRequest extends $pb.GeneratedMessage {
  factory RemoveIncidentLogRequest({
    $fixnum.Int64? id,
  }) {
    final result = RemoveIncidentLogRequest._();
    if (id != null) result.id = id;
    return result;
  }

  RemoveIncidentLogRequest._();

  factory RemoveIncidentLogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveIncidentLogRequest()..mergeFromBuffer(data, registry);
  factory RemoveIncidentLogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveIncidentLogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveIncidentLogRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: RemoveIncidentLogRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveIncidentLogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveIncidentLogRequest copyWith(
          void Function(RemoveIncidentLogRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveIncidentLogRequest))
          as RemoveIncidentLogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveIncidentLogRequest() / RemoveIncidentLogRequest.new instead')
  static RemoveIncidentLogRequest create() => RemoveIncidentLogRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveIncidentLogRequest._();
  @$core.override
  RemoveIncidentLogRequest createEmptyInstance() =>
      RemoveIncidentLogRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveIncidentLogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveIncidentLogRequest>(
          RemoveIncidentLogRequest.$_createMessage);
  static RemoveIncidentLogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class RemoveIncidentLogResponse extends $pb.GeneratedMessage {
  factory RemoveIncidentLogResponse() => RemoveIncidentLogResponse._();

  RemoveIncidentLogResponse._();

  factory RemoveIncidentLogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveIncidentLogResponse()..mergeFromBuffer(data, registry);
  factory RemoveIncidentLogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveIncidentLogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveIncidentLogResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: RemoveIncidentLogResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveIncidentLogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveIncidentLogResponse copyWith(
          void Function(RemoveIncidentLogResponse) updates) =>
      super.copyWith((message) => updates(message as RemoveIncidentLogResponse))
          as RemoveIncidentLogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveIncidentLogResponse() / RemoveIncidentLogResponse.new instead')
  static RemoveIncidentLogResponse create() => RemoveIncidentLogResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveIncidentLogResponse._();
  @$core.override
  RemoveIncidentLogResponse createEmptyInstance() =>
      RemoveIncidentLogResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveIncidentLogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveIncidentLogResponse>(
          RemoveIncidentLogResponse.$_createMessage);
  static RemoveIncidentLogResponse? _defaultInstance;
}

class IncidentServiceApi {
  final $pb.RpcClient _client;

  IncidentServiceApi(this._client);

  /// Returns incidents for the administrator list and staff mobile list.
  $async.Future<ListIncidentsResponse> listIncidents(
          $pb.ClientContext? ctx, ListIncidentsRequest request) =>
      _client.invoke<ListIncidentsResponse>(ctx, 'IncidentService',
          'ListIncidents', request, ListIncidentsResponse());

  /// Returns one incident together with its complete status-log history.
  $async.Future<GetIncidentResponse> getIncident(
          $pb.ClientContext? ctx, GetIncidentRequest request) =>
      _client.invoke<GetIncidentResponse>(ctx, 'IncidentService', 'GetIncident',
          request, GetIncidentResponse());

  /// Creates an incident and its initial Open log for the authenticated user.
  $async.Future<CreateIncidentResponse> createIncident(
          $pb.ClientContext? ctx, CreateIncidentRequest request) =>
      _client.invoke<CreateIncidentResponse>(ctx, 'IncidentService',
          'CreateIncident', request, CreateIncidentResponse());
  $async.Future<UpdateIncidentResponse> updateIncident(
          $pb.ClientContext? ctx, UpdateIncidentRequest request) =>
      _client.invoke<UpdateIncidentResponse>(ctx, 'IncidentService',
          'UpdateIncident', request, UpdateIncidentResponse());
  $async.Future<DeleteIncidentResponse> deleteIncident(
          $pb.ClientContext? ctx, DeleteIncidentRequest request) =>
      _client.invoke<DeleteIncidentResponse>(ctx, 'IncidentService',
          'DeleteIncident', request, DeleteIncidentResponse());

  /// Adds a new status log. The newest log becomes the latest incident status.
  $async.Future<AppendIncidentLogResponse> appendIncidentLog(
          $pb.ClientContext? ctx, AppendIncidentLogRequest request) =>
      _client.invoke<AppendIncidentLogResponse>(ctx, 'IncidentService',
          'AppendIncidentLog', request, AppendIncidentLogResponse());
  $async.Future<UpdateIncidentLogResponse> updateIncidentLog(
          $pb.ClientContext? ctx, UpdateIncidentLogRequest request) =>
      _client.invoke<UpdateIncidentLogResponse>(ctx, 'IncidentService',
          'UpdateIncidentLog', request, UpdateIncidentLogResponse());
  $async.Future<RemoveIncidentLogResponse> removeIncidentLog(
          $pb.ClientContext? ctx, RemoveIncidentLogRequest request) =>
      _client.invoke<RemoveIncidentLogResponse>(ctx, 'IncidentService',
          'RemoveIncidentLog', request, RemoveIncidentLogResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
