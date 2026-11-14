// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/service.proto.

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
    as $2;

import '../../types/v1/pagination.pb.dart' as $0;
import '../../types/v1/task.pbenum.dart' as $7;
import 'append_task_log.pb.dart' as $5;
import 'create_task.pb.dart' as $3;
import 'get_task.pb.dart' as $1;
import 'update_task.pb.dart' as $4;
import 'update_task_log.pb.dart' as $6;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListTasksRequest extends $pb.GeneratedMessage {
  factory ListTasksRequest({
    $core.Iterable<$fixnum.Int64>? portId,
    $core.Iterable<$7.TaskStatus>? latestStatus,
    $core.String? query,
    $core.Iterable<$fixnum.Int64>? assignedUserId,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListTasksRequest._();
    if (portId != null) result.portId.addAll(portId);
    if (latestStatus != null) result.latestStatus.addAll(latestStatus);
    if (query != null) result.query = query;
    if (assignedUserId != null) result.assignedUserId.addAll(assignedUserId);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListTasksRequest._();

  factory ListTasksRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTasksRequest()..mergeFromBuffer(data, registry);
  factory ListTasksRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTasksRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTasksRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: ListTasksRequest.$_createMessage)
    ..p<$fixnum.Int64>(1, _omitFieldNames ? '' : 'portId', $pb.PbFieldType.K6)
    ..pc<$7.TaskStatus>(
        2, _omitFieldNames ? '' : 'latestStatus', $pb.PbFieldType.KE,
        valueOf: $7.TaskStatus.valueOf,
        enumValues: $7.TaskStatus.values,
        defaultEnumValue: $7.TaskStatus.TASK_STATUS_UNSPECIFIED)
    ..aOS(3, _omitFieldNames ? '' : 'query')
    ..p<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'assignedUserId', $pb.PbFieldType.K6)
    ..aOM<$0.PaginationRequest>(5, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTasksRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTasksRequest copyWith(void Function(ListTasksRequest) updates) =>
      super.copyWith((message) => updates(message as ListTasksRequest))
          as ListTasksRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTasksRequest() / ListTasksRequest.new instead')
  static ListTasksRequest create() => ListTasksRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListTasksRequest._();
  @$core.override
  ListTasksRequest createEmptyInstance() => ListTasksRequest._();
  @$core.pragma('dart2js:noInline')
  static ListTasksRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListTasksRequest>(
          ListTasksRequest.$_createMessage);
  static ListTasksRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$fixnum.Int64> get portId => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$7.TaskStatus> get latestStatus => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get query => $_getSZ(2);
  @$pb.TagNumber(3)
  set query($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasQuery() => $_has(2);
  @$pb.TagNumber(3)
  void clearQuery() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$fixnum.Int64> get assignedUserId => $_getList(3);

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

class ListTasksResponse extends $pb.GeneratedMessage {
  factory ListTasksResponse({
    $core.Iterable<$1.TaskSummary>? results,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListTasksResponse._();
    if (results != null) result.results.addAll(results);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListTasksResponse._();

  factory ListTasksResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTasksResponse()..mergeFromBuffer(data, registry);
  factory ListTasksResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTasksResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTasksResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: ListTasksResponse.$_createMessage)
    ..pPM<$1.TaskSummary>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $1.TaskSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTasksResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTasksResponse copyWith(void Function(ListTasksResponse) updates) =>
      super.copyWith((message) => updates(message as ListTasksResponse))
          as ListTasksResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTasksResponse() / ListTasksResponse.new instead')
  static ListTasksResponse create() => ListTasksResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListTasksResponse._();
  @$core.override
  ListTasksResponse createEmptyInstance() => ListTasksResponse._();
  @$core.pragma('dart2js:noInline')
  static ListTasksResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListTasksResponse>(
          ListTasksResponse.$_createMessage);
  static ListTasksResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.TaskSummary> get results => $_getList(0);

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

class ListTaskCalendarRequest extends $pb.GeneratedMessage {
  factory ListTaskCalendarRequest({
    $2.Timestamp? rangeStart,
    $2.Timestamp? rangeEnd,
    $core.Iterable<$fixnum.Int64>? portId,
    $core.Iterable<$7.TaskStatus>? latestStatus,
    $core.Iterable<$fixnum.Int64>? assignedUserId,
    $core.String? query,
  }) {
    final result = ListTaskCalendarRequest._();
    if (rangeStart != null) result.rangeStart = rangeStart;
    if (rangeEnd != null) result.rangeEnd = rangeEnd;
    if (portId != null) result.portId.addAll(portId);
    if (latestStatus != null) result.latestStatus.addAll(latestStatus);
    if (assignedUserId != null) result.assignedUserId.addAll(assignedUserId);
    if (query != null) result.query = query;
    return result;
  }

  ListTaskCalendarRequest._();

  factory ListTaskCalendarRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTaskCalendarRequest()..mergeFromBuffer(data, registry);
  factory ListTaskCalendarRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTaskCalendarRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTaskCalendarRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: ListTaskCalendarRequest.$_createMessage)
    ..aOM<$2.Timestamp>(1, _omitFieldNames ? '' : 'rangeStart',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'rangeEnd',
        subBuilder: $2.Timestamp.$_createMessage)
    ..p<$fixnum.Int64>(3, _omitFieldNames ? '' : 'portId', $pb.PbFieldType.K6)
    ..pc<$7.TaskStatus>(
        4, _omitFieldNames ? '' : 'latestStatus', $pb.PbFieldType.KE,
        valueOf: $7.TaskStatus.valueOf,
        enumValues: $7.TaskStatus.values,
        defaultEnumValue: $7.TaskStatus.TASK_STATUS_UNSPECIFIED)
    ..p<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'assignedUserId', $pb.PbFieldType.K6)
    ..aOS(6, _omitFieldNames ? '' : 'query')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTaskCalendarRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTaskCalendarRequest copyWith(
          void Function(ListTaskCalendarRequest) updates) =>
      super.copyWith((message) => updates(message as ListTaskCalendarRequest))
          as ListTaskCalendarRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListTaskCalendarRequest() / ListTaskCalendarRequest.new instead')
  static ListTaskCalendarRequest create() => ListTaskCalendarRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListTaskCalendarRequest._();
  @$core.override
  ListTaskCalendarRequest createEmptyInstance() => ListTaskCalendarRequest._();
  @$core.pragma('dart2js:noInline')
  static ListTaskCalendarRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTaskCalendarRequest>(
          ListTaskCalendarRequest.$_createMessage);
  static ListTaskCalendarRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.Timestamp get rangeStart => $_getN(0);
  @$pb.TagNumber(1)
  set rangeStart($2.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRangeStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearRangeStart() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.Timestamp ensureRangeStart() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.Timestamp get rangeEnd => $_getN(1);
  @$pb.TagNumber(2)
  set rangeEnd($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRangeEnd() => $_has(1);
  @$pb.TagNumber(2)
  void clearRangeEnd() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureRangeEnd() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get portId => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$7.TaskStatus> get latestStatus => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$fixnum.Int64> get assignedUserId => $_getList(4);

  @$pb.TagNumber(6)
  $core.String get query => $_getSZ(5);
  @$pb.TagNumber(6)
  set query($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuery() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuery() => $_clearField(6);
}

class ListTaskCalendarResponse extends $pb.GeneratedMessage {
  factory ListTaskCalendarResponse({
    $core.Iterable<$1.TaskSummary>? results,
  }) {
    final result = ListTaskCalendarResponse._();
    if (results != null) result.results.addAll(results);
    return result;
  }

  ListTaskCalendarResponse._();

  factory ListTaskCalendarResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTaskCalendarResponse()..mergeFromBuffer(data, registry);
  factory ListTaskCalendarResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTaskCalendarResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTaskCalendarResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: ListTaskCalendarResponse.$_createMessage)
    ..pPM<$1.TaskSummary>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $1.TaskSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTaskCalendarResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTaskCalendarResponse copyWith(
          void Function(ListTaskCalendarResponse) updates) =>
      super.copyWith((message) => updates(message as ListTaskCalendarResponse))
          as ListTaskCalendarResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListTaskCalendarResponse() / ListTaskCalendarResponse.new instead')
  static ListTaskCalendarResponse create() => ListTaskCalendarResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListTaskCalendarResponse._();
  @$core.override
  ListTaskCalendarResponse createEmptyInstance() =>
      ListTaskCalendarResponse._();
  @$core.pragma('dart2js:noInline')
  static ListTaskCalendarResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTaskCalendarResponse>(
          ListTaskCalendarResponse.$_createMessage);
  static ListTaskCalendarResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.TaskSummary> get results => $_getList(0);
}

class ExportTaskCalendarICalRequest extends $pb.GeneratedMessage {
  factory ExportTaskCalendarICalRequest({
    $2.Timestamp? rangeStart,
    $2.Timestamp? rangeEnd,
    $core.Iterable<$fixnum.Int64>? portId,
    $core.Iterable<$7.TaskStatus>? latestStatus,
    $core.Iterable<$fixnum.Int64>? assignedUserId,
    $core.String? query,
  }) {
    final result = ExportTaskCalendarICalRequest._();
    if (rangeStart != null) result.rangeStart = rangeStart;
    if (rangeEnd != null) result.rangeEnd = rangeEnd;
    if (portId != null) result.portId.addAll(portId);
    if (latestStatus != null) result.latestStatus.addAll(latestStatus);
    if (assignedUserId != null) result.assignedUserId.addAll(assignedUserId);
    if (query != null) result.query = query;
    return result;
  }

  ExportTaskCalendarICalRequest._();

  factory ExportTaskCalendarICalRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportTaskCalendarICalRequest()..mergeFromBuffer(data, registry);
  factory ExportTaskCalendarICalRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportTaskCalendarICalRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExportTaskCalendarICalRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: ExportTaskCalendarICalRequest.$_createMessage)
    ..aOM<$2.Timestamp>(1, _omitFieldNames ? '' : 'rangeStart',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'rangeEnd',
        subBuilder: $2.Timestamp.$_createMessage)
    ..p<$fixnum.Int64>(3, _omitFieldNames ? '' : 'portId', $pb.PbFieldType.K6)
    ..pc<$7.TaskStatus>(
        4, _omitFieldNames ? '' : 'latestStatus', $pb.PbFieldType.KE,
        valueOf: $7.TaskStatus.valueOf,
        enumValues: $7.TaskStatus.values,
        defaultEnumValue: $7.TaskStatus.TASK_STATUS_UNSPECIFIED)
    ..p<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'assignedUserId', $pb.PbFieldType.K6)
    ..aOS(6, _omitFieldNames ? '' : 'query')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportTaskCalendarICalRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportTaskCalendarICalRequest copyWith(
          void Function(ExportTaskCalendarICalRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ExportTaskCalendarICalRequest))
          as ExportTaskCalendarICalRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExportTaskCalendarICalRequest() / ExportTaskCalendarICalRequest.new instead')
  static ExportTaskCalendarICalRequest create() =>
      ExportTaskCalendarICalRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExportTaskCalendarICalRequest._();
  @$core.override
  ExportTaskCalendarICalRequest createEmptyInstance() =>
      ExportTaskCalendarICalRequest._();
  @$core.pragma('dart2js:noInline')
  static ExportTaskCalendarICalRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExportTaskCalendarICalRequest>(
          ExportTaskCalendarICalRequest.$_createMessage);
  static ExportTaskCalendarICalRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.Timestamp get rangeStart => $_getN(0);
  @$pb.TagNumber(1)
  set rangeStart($2.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRangeStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearRangeStart() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.Timestamp ensureRangeStart() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.Timestamp get rangeEnd => $_getN(1);
  @$pb.TagNumber(2)
  set rangeEnd($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRangeEnd() => $_has(1);
  @$pb.TagNumber(2)
  void clearRangeEnd() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureRangeEnd() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get portId => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$7.TaskStatus> get latestStatus => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$fixnum.Int64> get assignedUserId => $_getList(4);

  @$pb.TagNumber(6)
  $core.String get query => $_getSZ(5);
  @$pb.TagNumber(6)
  set query($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuery() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuery() => $_clearField(6);
}

class ExportTaskCalendarICalResponse extends $pb.GeneratedMessage {
  factory ExportTaskCalendarICalResponse({
    $core.String? ical,
  }) {
    final result = ExportTaskCalendarICalResponse._();
    if (ical != null) result.ical = ical;
    return result;
  }

  ExportTaskCalendarICalResponse._();

  factory ExportTaskCalendarICalResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportTaskCalendarICalResponse()..mergeFromBuffer(data, registry);
  factory ExportTaskCalendarICalResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportTaskCalendarICalResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExportTaskCalendarICalResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: ExportTaskCalendarICalResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ical')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportTaskCalendarICalResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportTaskCalendarICalResponse copyWith(
          void Function(ExportTaskCalendarICalResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ExportTaskCalendarICalResponse))
          as ExportTaskCalendarICalResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExportTaskCalendarICalResponse() / ExportTaskCalendarICalResponse.new instead')
  static ExportTaskCalendarICalResponse create() =>
      ExportTaskCalendarICalResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExportTaskCalendarICalResponse._();
  @$core.override
  ExportTaskCalendarICalResponse createEmptyInstance() =>
      ExportTaskCalendarICalResponse._();
  @$core.pragma('dart2js:noInline')
  static ExportTaskCalendarICalResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExportTaskCalendarICalResponse>(
          ExportTaskCalendarICalResponse.$_createMessage);
  static ExportTaskCalendarICalResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ical => $_getSZ(0);
  @$pb.TagNumber(1)
  set ical($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIcal() => $_has(0);
  @$pb.TagNumber(1)
  void clearIcal() => $_clearField(1);
}

class GetTaskRequest extends $pb.GeneratedMessage {
  factory GetTaskRequest({
    $fixnum.Int64? taskId,
  }) {
    final result = GetTaskRequest._();
    if (taskId != null) result.taskId = taskId;
    return result;
  }

  GetTaskRequest._();

  factory GetTaskRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTaskRequest()..mergeFromBuffer(data, registry);
  factory GetTaskRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTaskRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTaskRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: GetTaskRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'taskId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTaskRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTaskRequest copyWith(void Function(GetTaskRequest) updates) =>
      super.copyWith((message) => updates(message as GetTaskRequest))
          as GetTaskRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetTaskRequest() / GetTaskRequest.new instead')
  static GetTaskRequest create() => GetTaskRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetTaskRequest._();
  @$core.override
  GetTaskRequest createEmptyInstance() => GetTaskRequest._();
  @$core.pragma('dart2js:noInline')
  static GetTaskRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetTaskRequest>(
          GetTaskRequest.$_createMessage);
  static GetTaskRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get taskId => $_getI64(0);
  @$pb.TagNumber(1)
  set taskId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);
}

class GetTaskResponse extends $pb.GeneratedMessage {
  factory GetTaskResponse({
    $1.TaskDetails? details,
  }) {
    final result = GetTaskResponse._();
    if (details != null) result.details = details;
    return result;
  }

  GetTaskResponse._();

  factory GetTaskResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTaskResponse()..mergeFromBuffer(data, registry);
  factory GetTaskResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTaskResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTaskResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: GetTaskResponse.$_createMessage)
    ..aOM<$1.TaskDetails>(1, _omitFieldNames ? '' : 'details',
        subBuilder: $1.TaskDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTaskResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTaskResponse copyWith(void Function(GetTaskResponse) updates) =>
      super.copyWith((message) => updates(message as GetTaskResponse))
          as GetTaskResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetTaskResponse() / GetTaskResponse.new instead')
  static GetTaskResponse create() => GetTaskResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetTaskResponse._();
  @$core.override
  GetTaskResponse createEmptyInstance() => GetTaskResponse._();
  @$core.pragma('dart2js:noInline')
  static GetTaskResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetTaskResponse>(
          GetTaskResponse.$_createMessage);
  static GetTaskResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.TaskDetails get details => $_getN(0);
  @$pb.TagNumber(1)
  set details($1.TaskDetails value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetails() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetails() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.TaskDetails ensureDetails() => $_ensure(0);
}

class CreateTaskRequest extends $pb.GeneratedMessage {
  factory CreateTaskRequest({
    $3.CreateTask? info,
  }) {
    final result = CreateTaskRequest._();
    if (info != null) result.info = info;
    return result;
  }

  CreateTaskRequest._();

  factory CreateTaskRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTaskRequest()..mergeFromBuffer(data, registry);
  factory CreateTaskRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTaskRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTaskRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: CreateTaskRequest.$_createMessage)
    ..aOM<$3.CreateTask>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $3.CreateTask.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTaskRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTaskRequest copyWith(void Function(CreateTaskRequest) updates) =>
      super.copyWith((message) => updates(message as CreateTaskRequest))
          as CreateTaskRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateTaskRequest() / CreateTaskRequest.new instead')
  static CreateTaskRequest create() => CreateTaskRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateTaskRequest._();
  @$core.override
  CreateTaskRequest createEmptyInstance() => CreateTaskRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateTaskRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateTaskRequest>(
          CreateTaskRequest.$_createMessage);
  static CreateTaskRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $3.CreateTask get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($3.CreateTask value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $3.CreateTask ensureInfo() => $_ensure(0);
}

class CreateTaskResponse extends $pb.GeneratedMessage {
  factory CreateTaskResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = CreateTaskResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  CreateTaskResponse._();

  factory CreateTaskResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTaskResponse()..mergeFromBuffer(data, registry);
  factory CreateTaskResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTaskResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTaskResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: CreateTaskResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTaskResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTaskResponse copyWith(void Function(CreateTaskResponse) updates) =>
      super.copyWith((message) => updates(message as CreateTaskResponse))
          as CreateTaskResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateTaskResponse() / CreateTaskResponse.new instead')
  static CreateTaskResponse create() => CreateTaskResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateTaskResponse._();
  @$core.override
  CreateTaskResponse createEmptyInstance() => CreateTaskResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateTaskResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateTaskResponse>(
          CreateTaskResponse.$_createMessage);
  static CreateTaskResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateTaskRequest extends $pb.GeneratedMessage {
  factory UpdateTaskRequest({
    $fixnum.Int64? taskId,
    $4.UpdateTask? info,
  }) {
    final result = UpdateTaskRequest._();
    if (taskId != null) result.taskId = taskId;
    if (info != null) result.info = info;
    return result;
  }

  UpdateTaskRequest._();

  factory UpdateTaskRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskRequest()..mergeFromBuffer(data, registry);
  factory UpdateTaskRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTaskRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: UpdateTaskRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'taskId')
    ..aOM<$4.UpdateTask>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $4.UpdateTask.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskRequest copyWith(void Function(UpdateTaskRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateTaskRequest))
          as UpdateTaskRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateTaskRequest() / UpdateTaskRequest.new instead')
  static UpdateTaskRequest create() => UpdateTaskRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateTaskRequest._();
  @$core.override
  UpdateTaskRequest createEmptyInstance() => UpdateTaskRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateTaskRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateTaskRequest>(
          UpdateTaskRequest.$_createMessage);
  static UpdateTaskRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get taskId => $_getI64(0);
  @$pb.TagNumber(1)
  set taskId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $4.UpdateTask get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($4.UpdateTask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.UpdateTask ensureInfo() => $_ensure(1);
}

class UpdateTaskResponse extends $pb.GeneratedMessage {
  factory UpdateTaskResponse() => UpdateTaskResponse._();

  UpdateTaskResponse._();

  factory UpdateTaskResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskResponse()..mergeFromBuffer(data, registry);
  factory UpdateTaskResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTaskResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: UpdateTaskResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskResponse copyWith(void Function(UpdateTaskResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateTaskResponse))
          as UpdateTaskResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateTaskResponse() / UpdateTaskResponse.new instead')
  static UpdateTaskResponse create() => UpdateTaskResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateTaskResponse._();
  @$core.override
  UpdateTaskResponse createEmptyInstance() => UpdateTaskResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateTaskResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTaskResponse>(
          UpdateTaskResponse.$_createMessage);
  static UpdateTaskResponse? _defaultInstance;
}

class AssignTasksRequest extends $pb.GeneratedMessage {
  factory AssignTasksRequest({
    $core.Iterable<$fixnum.Int64>? taskId,
    $fixnum.Int64? assignedUserId,
  }) {
    final result = AssignTasksRequest._();
    if (taskId != null) result.taskId.addAll(taskId);
    if (assignedUserId != null) result.assignedUserId = assignedUserId;
    return result;
  }

  AssignTasksRequest._();

  factory AssignTasksRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AssignTasksRequest()..mergeFromBuffer(data, registry);
  factory AssignTasksRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AssignTasksRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AssignTasksRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: AssignTasksRequest.$_createMessage)
    ..p<$fixnum.Int64>(1, _omitFieldNames ? '' : 'taskId', $pb.PbFieldType.K6)
    ..aInt64(2, _omitFieldNames ? '' : 'assignedUserId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssignTasksRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssignTasksRequest copyWith(void Function(AssignTasksRequest) updates) =>
      super.copyWith((message) => updates(message as AssignTasksRequest))
          as AssignTasksRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AssignTasksRequest() / AssignTasksRequest.new instead')
  static AssignTasksRequest create() => AssignTasksRequest._();
  static $pb.GeneratedMessage $_createMessage() => AssignTasksRequest._();
  @$core.override
  AssignTasksRequest createEmptyInstance() => AssignTasksRequest._();
  @$core.pragma('dart2js:noInline')
  static AssignTasksRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AssignTasksRequest>(
          AssignTasksRequest.$_createMessage);
  static AssignTasksRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$fixnum.Int64> get taskId => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get assignedUserId => $_getI64(1);
  @$pb.TagNumber(2)
  set assignedUserId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAssignedUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAssignedUserId() => $_clearField(2);
}

class AssignTasksResponse extends $pb.GeneratedMessage {
  factory AssignTasksResponse() => AssignTasksResponse._();

  AssignTasksResponse._();

  factory AssignTasksResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AssignTasksResponse()..mergeFromBuffer(data, registry);
  factory AssignTasksResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AssignTasksResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AssignTasksResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: AssignTasksResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssignTasksResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssignTasksResponse copyWith(void Function(AssignTasksResponse) updates) =>
      super.copyWith((message) => updates(message as AssignTasksResponse))
          as AssignTasksResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AssignTasksResponse() / AssignTasksResponse.new instead')
  static AssignTasksResponse create() => AssignTasksResponse._();
  static $pb.GeneratedMessage $_createMessage() => AssignTasksResponse._();
  @$core.override
  AssignTasksResponse createEmptyInstance() => AssignTasksResponse._();
  @$core.pragma('dart2js:noInline')
  static AssignTasksResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AssignTasksResponse>(
          AssignTasksResponse.$_createMessage);
  static AssignTasksResponse? _defaultInstance;
}

class DeleteTaskRequest extends $pb.GeneratedMessage {
  factory DeleteTaskRequest({
    $fixnum.Int64? taskId,
  }) {
    final result = DeleteTaskRequest._();
    if (taskId != null) result.taskId = taskId;
    return result;
  }

  DeleteTaskRequest._();

  factory DeleteTaskRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTaskRequest()..mergeFromBuffer(data, registry);
  factory DeleteTaskRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTaskRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTaskRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: DeleteTaskRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'taskId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTaskRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTaskRequest copyWith(void Function(DeleteTaskRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteTaskRequest))
          as DeleteTaskRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteTaskRequest() / DeleteTaskRequest.new instead')
  static DeleteTaskRequest create() => DeleteTaskRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteTaskRequest._();
  @$core.override
  DeleteTaskRequest createEmptyInstance() => DeleteTaskRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteTaskRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteTaskRequest>(
          DeleteTaskRequest.$_createMessage);
  static DeleteTaskRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get taskId => $_getI64(0);
  @$pb.TagNumber(1)
  set taskId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);
}

class DeleteTaskResponse extends $pb.GeneratedMessage {
  factory DeleteTaskResponse() => DeleteTaskResponse._();

  DeleteTaskResponse._();

  factory DeleteTaskResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTaskResponse()..mergeFromBuffer(data, registry);
  factory DeleteTaskResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteTaskResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTaskResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: DeleteTaskResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTaskResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTaskResponse copyWith(void Function(DeleteTaskResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteTaskResponse))
          as DeleteTaskResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteTaskResponse() / DeleteTaskResponse.new instead')
  static DeleteTaskResponse create() => DeleteTaskResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteTaskResponse._();
  @$core.override
  DeleteTaskResponse createEmptyInstance() => DeleteTaskResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteTaskResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTaskResponse>(
          DeleteTaskResponse.$_createMessage);
  static DeleteTaskResponse? _defaultInstance;
}

class AppendTaskLogRequest extends $pb.GeneratedMessage {
  factory AppendTaskLogRequest({
    $fixnum.Int64? taskId,
    $5.AppendTaskLog? info,
  }) {
    final result = AppendTaskLogRequest._();
    if (taskId != null) result.taskId = taskId;
    if (info != null) result.info = info;
    return result;
  }

  AppendTaskLogRequest._();

  factory AppendTaskLogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendTaskLogRequest()..mergeFromBuffer(data, registry);
  factory AppendTaskLogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendTaskLogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppendTaskLogRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: AppendTaskLogRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'taskId')
    ..aOM<$5.AppendTaskLog>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $5.AppendTaskLog.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendTaskLogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendTaskLogRequest copyWith(void Function(AppendTaskLogRequest) updates) =>
      super.copyWith((message) => updates(message as AppendTaskLogRequest))
          as AppendTaskLogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AppendTaskLogRequest() / AppendTaskLogRequest.new instead')
  static AppendTaskLogRequest create() => AppendTaskLogRequest._();
  static $pb.GeneratedMessage $_createMessage() => AppendTaskLogRequest._();
  @$core.override
  AppendTaskLogRequest createEmptyInstance() => AppendTaskLogRequest._();
  @$core.pragma('dart2js:noInline')
  static AppendTaskLogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppendTaskLogRequest>(
          AppendTaskLogRequest.$_createMessage);
  static AppendTaskLogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get taskId => $_getI64(0);
  @$pb.TagNumber(1)
  set taskId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.AppendTaskLog get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($5.AppendTaskLog value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.AppendTaskLog ensureInfo() => $_ensure(1);
}

class AppendTaskLogResponse extends $pb.GeneratedMessage {
  factory AppendTaskLogResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = AppendTaskLogResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  AppendTaskLogResponse._();

  factory AppendTaskLogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendTaskLogResponse()..mergeFromBuffer(data, registry);
  factory AppendTaskLogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendTaskLogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppendTaskLogResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: AppendTaskLogResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendTaskLogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendTaskLogResponse copyWith(
          void Function(AppendTaskLogResponse) updates) =>
      super.copyWith((message) => updates(message as AppendTaskLogResponse))
          as AppendTaskLogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AppendTaskLogResponse() / AppendTaskLogResponse.new instead')
  static AppendTaskLogResponse create() => AppendTaskLogResponse._();
  static $pb.GeneratedMessage $_createMessage() => AppendTaskLogResponse._();
  @$core.override
  AppendTaskLogResponse createEmptyInstance() => AppendTaskLogResponse._();
  @$core.pragma('dart2js:noInline')
  static AppendTaskLogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppendTaskLogResponse>(
          AppendTaskLogResponse.$_createMessage);
  static AppendTaskLogResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateTaskLogRequest extends $pb.GeneratedMessage {
  factory UpdateTaskLogRequest({
    $fixnum.Int64? taskLogId,
    $6.UpdateTaskLog? info,
  }) {
    final result = UpdateTaskLogRequest._();
    if (taskLogId != null) result.taskLogId = taskLogId;
    if (info != null) result.info = info;
    return result;
  }

  UpdateTaskLogRequest._();

  factory UpdateTaskLogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskLogRequest()..mergeFromBuffer(data, registry);
  factory UpdateTaskLogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskLogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTaskLogRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: UpdateTaskLogRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'taskLogId')
    ..aOM<$6.UpdateTaskLog>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $6.UpdateTaskLog.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskLogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskLogRequest copyWith(void Function(UpdateTaskLogRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateTaskLogRequest))
          as UpdateTaskLogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateTaskLogRequest() / UpdateTaskLogRequest.new instead')
  static UpdateTaskLogRequest create() => UpdateTaskLogRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateTaskLogRequest._();
  @$core.override
  UpdateTaskLogRequest createEmptyInstance() => UpdateTaskLogRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateTaskLogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTaskLogRequest>(
          UpdateTaskLogRequest.$_createMessage);
  static UpdateTaskLogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get taskLogId => $_getI64(0);
  @$pb.TagNumber(1)
  set taskLogId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskLogId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskLogId() => $_clearField(1);

  @$pb.TagNumber(2)
  $6.UpdateTaskLog get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($6.UpdateTaskLog value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $6.UpdateTaskLog ensureInfo() => $_ensure(1);
}

class UpdateTaskLogResponse extends $pb.GeneratedMessage {
  factory UpdateTaskLogResponse() => UpdateTaskLogResponse._();

  UpdateTaskLogResponse._();

  factory UpdateTaskLogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskLogResponse()..mergeFromBuffer(data, registry);
  factory UpdateTaskLogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskLogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTaskLogResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: UpdateTaskLogResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskLogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskLogResponse copyWith(
          void Function(UpdateTaskLogResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateTaskLogResponse))
          as UpdateTaskLogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateTaskLogResponse() / UpdateTaskLogResponse.new instead')
  static UpdateTaskLogResponse create() => UpdateTaskLogResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateTaskLogResponse._();
  @$core.override
  UpdateTaskLogResponse createEmptyInstance() => UpdateTaskLogResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateTaskLogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTaskLogResponse>(
          UpdateTaskLogResponse.$_createMessage);
  static UpdateTaskLogResponse? _defaultInstance;
}

class RemoveTaskLogRequest extends $pb.GeneratedMessage {
  factory RemoveTaskLogRequest({
    $fixnum.Int64? taskLogId,
  }) {
    final result = RemoveTaskLogRequest._();
    if (taskLogId != null) result.taskLogId = taskLogId;
    return result;
  }

  RemoveTaskLogRequest._();

  factory RemoveTaskLogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveTaskLogRequest()..mergeFromBuffer(data, registry);
  factory RemoveTaskLogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveTaskLogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveTaskLogRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: RemoveTaskLogRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'taskLogId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveTaskLogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveTaskLogRequest copyWith(void Function(RemoveTaskLogRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveTaskLogRequest))
          as RemoveTaskLogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveTaskLogRequest() / RemoveTaskLogRequest.new instead')
  static RemoveTaskLogRequest create() => RemoveTaskLogRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveTaskLogRequest._();
  @$core.override
  RemoveTaskLogRequest createEmptyInstance() => RemoveTaskLogRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveTaskLogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveTaskLogRequest>(
          RemoveTaskLogRequest.$_createMessage);
  static RemoveTaskLogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get taskLogId => $_getI64(0);
  @$pb.TagNumber(1)
  set taskLogId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTaskLogId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTaskLogId() => $_clearField(1);
}

class RemoveTaskLogResponse extends $pb.GeneratedMessage {
  factory RemoveTaskLogResponse() => RemoveTaskLogResponse._();

  RemoveTaskLogResponse._();

  factory RemoveTaskLogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveTaskLogResponse()..mergeFromBuffer(data, registry);
  factory RemoveTaskLogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveTaskLogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveTaskLogResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: RemoveTaskLogResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveTaskLogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveTaskLogResponse copyWith(
          void Function(RemoveTaskLogResponse) updates) =>
      super.copyWith((message) => updates(message as RemoveTaskLogResponse))
          as RemoveTaskLogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveTaskLogResponse() / RemoveTaskLogResponse.new instead')
  static RemoveTaskLogResponse create() => RemoveTaskLogResponse._();
  static $pb.GeneratedMessage $_createMessage() => RemoveTaskLogResponse._();
  @$core.override
  RemoveTaskLogResponse createEmptyInstance() => RemoveTaskLogResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveTaskLogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveTaskLogResponse>(
          RemoveTaskLogResponse.$_createMessage);
  static RemoveTaskLogResponse? _defaultInstance;
}

/// TaskService supports the administrator desktop task list and the staff
/// mobile assigned-task workflow.
class TaskServiceApi {
  final $pb.RpcClient _client;

  TaskServiceApi(this._client);

  /// Returns tasks for one Port, with optional status, search, and assignee
  /// filters. The backend must enforce which tasks the caller may view.
  $async.Future<ListTasksResponse> listTasks(
          $pb.ClientContext? ctx, ListTasksRequest request) =>
      _client.invoke<ListTasksResponse>(
          ctx, 'TaskService', 'ListTasks', request, ListTasksResponse());

  /// Returns one task together with its complete task-log history.
  $async.Future<GetTaskResponse> getTask(
          $pb.ClientContext? ctx, GetTaskRequest request) =>
      _client.invoke<GetTaskResponse>(
          ctx, 'TaskService', 'GetTask', request, GetTaskResponse());

  /// Returns tasks that overlap a requested calendar period.
  $async.Future<ListTaskCalendarResponse> listTaskCalendar(
          $pb.ClientContext? ctx, ListTaskCalendarRequest request) =>
      _client.invoke<ListTaskCalendarResponse>(ctx, 'TaskService',
          'ListTaskCalendar', request, ListTaskCalendarResponse());

  /// Produces an iCalendar text document for tasks in a requested period.
  $async.Future<ExportTaskCalendarICalResponse> exportTaskCalendarICal(
          $pb.ClientContext? ctx, ExportTaskCalendarICalRequest request) =>
      _client.invoke<ExportTaskCalendarICalResponse>(ctx, 'TaskService',
          'ExportTaskCalendarICal', request, ExportTaskCalendarICalResponse());

  /// Creates a task and its initial Pending log for the authenticated creator.
  $async.Future<CreateTaskResponse> createTask(
          $pb.ClientContext? ctx, CreateTaskRequest request) =>
      _client.invoke<CreateTaskResponse>(
          ctx, 'TaskService', 'CreateTask', request, CreateTaskResponse());
  $async.Future<UpdateTaskResponse> updateTask(
          $pb.ClientContext? ctx, UpdateTaskRequest request) =>
      _client.invoke<UpdateTaskResponse>(
          ctx, 'TaskService', 'UpdateTask', request, UpdateTaskResponse());

  /// Assigns one or more existing tasks to the same staff member atomically.
  $async.Future<AssignTasksResponse> assignTasks(
          $pb.ClientContext? ctx, AssignTasksRequest request) =>
      _client.invoke<AssignTasksResponse>(
          ctx, 'TaskService', 'AssignTasks', request, AssignTasksResponse());
  $async.Future<DeleteTaskResponse> deleteTask(
          $pb.ClientContext? ctx, DeleteTaskRequest request) =>
      _client.invoke<DeleteTaskResponse>(
          ctx, 'TaskService', 'DeleteTask', request, DeleteTaskResponse());

  /// Adds a status/progress log. The newest log becomes the latest task status.
  $async.Future<AppendTaskLogResponse> appendTaskLog(
          $pb.ClientContext? ctx, AppendTaskLogRequest request) =>
      _client.invoke<AppendTaskLogResponse>(ctx, 'TaskService', 'AppendTaskLog',
          request, AppendTaskLogResponse());
  $async.Future<UpdateTaskLogResponse> updateTaskLog(
          $pb.ClientContext? ctx, UpdateTaskLogRequest request) =>
      _client.invoke<UpdateTaskLogResponse>(ctx, 'TaskService', 'UpdateTaskLog',
          request, UpdateTaskLogResponse());
  $async.Future<RemoveTaskLogResponse> removeTaskLog(
          $pb.ClientContext? ctx, RemoveTaskLogRequest request) =>
      _client.invoke<RemoveTaskLogResponse>(ctx, 'TaskService', 'RemoveTaskLog',
          request, RemoveTaskLogResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
