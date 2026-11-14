// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/get_task.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/task.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class TaskSummary extends $pb.GeneratedMessage {
  factory TaskSummary({
    $0.Task? info,
    $0.TaskStatus? latestStatus,
  }) {
    final result = TaskSummary._();
    if (info != null) result.info = info;
    if (latestStatus != null) result.latestStatus = latestStatus;
    return result;
  }

  TaskSummary._();

  factory TaskSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskSummary()..mergeFromBuffer(data, registry);
  factory TaskSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskSummary',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: TaskSummary.$_createMessage)
    ..aOM<$0.Task>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.Task.$_createMessage)
    ..aE<$0.TaskStatus>(2, _omitFieldNames ? '' : 'latestStatus',
        enumValues: $0.TaskStatus.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskSummary copyWith(void Function(TaskSummary) updates) =>
      super.copyWith((message) => updates(message as TaskSummary))
          as TaskSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaskSummary() / TaskSummary.new instead')
  static TaskSummary create() => TaskSummary._();
  static $pb.GeneratedMessage $_createMessage() => TaskSummary._();
  @$core.override
  TaskSummary createEmptyInstance() => TaskSummary._();
  @$core.pragma('dart2js:noInline')
  static TaskSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaskSummary>(
          TaskSummary.$_createMessage);
  static TaskSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Task get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.Task value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Task ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.TaskStatus get latestStatus => $_getN(1);
  @$pb.TagNumber(2)
  set latestStatus($0.TaskStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLatestStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatestStatus() => $_clearField(2);
}

class TaskDetails extends $pb.GeneratedMessage {
  factory TaskDetails({
    $0.Task? info,
    $core.Iterable<$0.TaskLog>? logs,
  }) {
    final result = TaskDetails._();
    if (info != null) result.info = info;
    if (logs != null) result.logs.addAll(logs);
    return result;
  }

  TaskDetails._();

  factory TaskDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskDetails()..mergeFromBuffer(data, registry);
  factory TaskDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskDetails',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: TaskDetails.$_createMessage)
    ..aOM<$0.Task>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.Task.$_createMessage)
    ..pPM<$0.TaskLog>(2, _omitFieldNames ? '' : 'logs',
        subBuilder: $0.TaskLog.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskDetails copyWith(void Function(TaskDetails) updates) =>
      super.copyWith((message) => updates(message as TaskDetails))
          as TaskDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaskDetails() / TaskDetails.new instead')
  static TaskDetails create() => TaskDetails._();
  static $pb.GeneratedMessage $_createMessage() => TaskDetails._();
  @$core.override
  TaskDetails createEmptyInstance() => TaskDetails._();
  @$core.pragma('dart2js:noInline')
  static TaskDetails getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaskDetails>(
          TaskDetails.$_createMessage);
  static TaskDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Task get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.Task value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Task ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.TaskLog> get logs => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
