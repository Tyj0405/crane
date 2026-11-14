// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/task.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $2;

import 'location.pb.dart' as $1;
import 'task.pbenum.dart';
import 'user.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'task.pbenum.dart';

class Task extends $pb.GeneratedMessage {
  factory Task({
    $fixnum.Int64? id,
    $0.UserReference? assignedUser,
    $1.LocationReference? port,
    $core.String? name,
    $core.String? description,
    $2.Timestamp? startAt,
    $2.Timestamp? endAt,
    $0.UserReference? createdBy,
    $2.Timestamp? createdAt,
  }) {
    final result = Task._();
    if (id != null) result.id = id;
    if (assignedUser != null) result.assignedUser = assignedUser;
    if (port != null) result.port = port;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (startAt != null) result.startAt = startAt;
    if (endAt != null) result.endAt = endAt;
    if (createdBy != null) result.createdBy = createdBy;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  Task._();

  factory Task.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Task()..mergeFromBuffer(data, registry);
  factory Task.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Task()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Task',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: Task.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$0.UserReference>(2, _omitFieldNames ? '' : 'assignedUser',
        subBuilder: $0.UserReference.$_createMessage)
    ..aOM<$1.LocationReference>(3, _omitFieldNames ? '' : 'port',
        subBuilder: $1.LocationReference.$_createMessage)
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..aOM<$2.Timestamp>(6, _omitFieldNames ? '' : 'startAt',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOM<$2.Timestamp>(7, _omitFieldNames ? '' : 'endAt',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOM<$0.UserReference>(8, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.UserReference.$_createMessage)
    ..aOM<$2.Timestamp>(9, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $2.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Task clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Task copyWith(void Function(Task) updates) =>
      super.copyWith((message) => updates(message as Task)) as Task;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Task() / Task.new instead')
  static Task create() => Task._();
  static $pb.GeneratedMessage $_createMessage() => Task._();
  @$core.override
  Task createEmptyInstance() => Task._();
  @$core.pragma('dart2js:noInline')
  static Task getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Task>(Task.$_createMessage);
  static Task? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.UserReference get assignedUser => $_getN(1);
  @$pb.TagNumber(2)
  set assignedUser($0.UserReference value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAssignedUser() => $_has(1);
  @$pb.TagNumber(2)
  void clearAssignedUser() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.UserReference ensureAssignedUser() => $_ensure(1);

  @$pb.TagNumber(3)
  $1.LocationReference get port => $_getN(2);
  @$pb.TagNumber(3)
  set port($1.LocationReference value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPort() => $_has(2);
  @$pb.TagNumber(3)
  void clearPort() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.LocationReference ensurePort() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get description => $_getSZ(4);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(4);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);

  /// start_at may be absent; end_at is required by the database.
  @$pb.TagNumber(6)
  $2.Timestamp get startAt => $_getN(5);
  @$pb.TagNumber(6)
  set startAt($2.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStartAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearStartAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $2.Timestamp ensureStartAt() => $_ensure(5);

  @$pb.TagNumber(7)
  $2.Timestamp get endAt => $_getN(6);
  @$pb.TagNumber(7)
  set endAt($2.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasEndAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearEndAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $2.Timestamp ensureEndAt() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.UserReference get createdBy => $_getN(7);
  @$pb.TagNumber(8)
  set createdBy($0.UserReference value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasCreatedBy() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreatedBy() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.UserReference ensureCreatedBy() => $_ensure(7);

  @$pb.TagNumber(9)
  $2.Timestamp get createdAt => $_getN(8);
  @$pb.TagNumber(9)
  set createdAt($2.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreatedAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $2.Timestamp ensureCreatedAt() => $_ensure(8);
}

class TaskLog extends $pb.GeneratedMessage {
  factory TaskLog({
    $fixnum.Int64? id,
    TaskStatus? status,
    $core.String? description,
    $core.String? remarks,
    $2.Timestamp? createdAt,
    $0.UserReference? createdBy,
  }) {
    final result = TaskLog._();
    if (id != null) result.id = id;
    if (status != null) result.status = status;
    if (description != null) result.description = description;
    if (remarks != null) result.remarks = remarks;
    if (createdAt != null) result.createdAt = createdAt;
    if (createdBy != null) result.createdBy = createdBy;
    return result;
  }

  TaskLog._();

  factory TaskLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskLog()..mergeFromBuffer(data, registry);
  factory TaskLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaskLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskLog',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: TaskLog.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aE<TaskStatus>(2, _omitFieldNames ? '' : 'status',
        enumValues: TaskStatus.values)
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'remarks')
    ..aOM<$2.Timestamp>(5, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $2.Timestamp.$_createMessage)
    ..aOM<$0.UserReference>(6, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.UserReference.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskLog copyWith(void Function(TaskLog) updates) =>
      super.copyWith((message) => updates(message as TaskLog)) as TaskLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaskLog() / TaskLog.new instead')
  static TaskLog create() => TaskLog._();
  static $pb.GeneratedMessage $_createMessage() => TaskLog._();
  @$core.override
  TaskLog createEmptyInstance() => TaskLog._();
  @$core.pragma('dart2js:noInline')
  static TaskLog getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskLog>(TaskLog.$_createMessage);
  static TaskLog? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  TaskStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(TaskStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get remarks => $_getSZ(3);
  @$pb.TagNumber(4)
  set remarks($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRemarks() => $_has(3);
  @$pb.TagNumber(4)
  void clearRemarks() => $_clearField(4);

  @$pb.TagNumber(5)
  $2.Timestamp get createdAt => $_getN(4);
  @$pb.TagNumber(5)
  set createdAt($2.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.Timestamp ensureCreatedAt() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.UserReference get createdBy => $_getN(5);
  @$pb.TagNumber(6)
  set createdBy($0.UserReference value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedBy() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedBy() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.UserReference ensureCreatedBy() => $_ensure(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
