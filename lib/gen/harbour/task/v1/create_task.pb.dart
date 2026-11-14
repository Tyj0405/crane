// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/create_task.proto.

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
    as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CreateTask extends $pb.GeneratedMessage {
  factory CreateTask({
    $fixnum.Int64? assignedUserId,
    $fixnum.Int64? portId,
    $core.String? name,
    $core.String? description,
    $0.Timestamp? startAt,
    $0.Timestamp? endAt,
  }) {
    final result = CreateTask._();
    if (assignedUserId != null) result.assignedUserId = assignedUserId;
    if (portId != null) result.portId = portId;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (startAt != null) result.startAt = startAt;
    if (endAt != null) result.endAt = endAt;
    return result;
  }

  CreateTask._();

  factory CreateTask.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTask()..mergeFromBuffer(data, registry);
  factory CreateTask.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTask()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTask',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: CreateTask.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'assignedUserId')
    ..aInt64(2, _omitFieldNames ? '' : 'portId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOM<$0.Timestamp>(5, _omitFieldNames ? '' : 'startAt',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'endAt',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTask clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTask copyWith(void Function(CreateTask) updates) =>
      super.copyWith((message) => updates(message as CreateTask)) as CreateTask;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateTask() / CreateTask.new instead')
  static CreateTask create() => CreateTask._();
  static $pb.GeneratedMessage $_createMessage() => CreateTask._();
  @$core.override
  CreateTask createEmptyInstance() => CreateTask._();
  @$core.pragma('dart2js:noInline')
  static CreateTask getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateTask>(CreateTask.$_createMessage);
  static CreateTask? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assignedUserId => $_getI64(0);
  @$pb.TagNumber(1)
  set assignedUserId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssignedUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssignedUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get portId => $_getI64(1);
  @$pb.TagNumber(2)
  set portId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPortId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPortId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  /// Absence represents the nullable tasks.start_at column.
  @$pb.TagNumber(5)
  $0.Timestamp get startAt => $_getN(4);
  @$pb.TagNumber(5)
  set startAt($0.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStartAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearStartAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Timestamp ensureStartAt() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Timestamp get endAt => $_getN(5);
  @$pb.TagNumber(6)
  set endAt($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasEndAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearEndAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureEndAt() => $_ensure(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
