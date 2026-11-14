// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/update_task_log.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/task.pbenum.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class UpdateTaskLog extends $pb.GeneratedMessage {
  factory UpdateTaskLog({
    $0.TaskStatus? status,
    $core.String? description,
    $core.String? remarks,
  }) {
    final result = UpdateTaskLog._();
    if (status != null) result.status = status;
    if (description != null) result.description = description;
    if (remarks != null) result.remarks = remarks;
    return result;
  }

  UpdateTaskLog._();

  factory UpdateTaskLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskLog()..mergeFromBuffer(data, registry);
  factory UpdateTaskLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTaskLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTaskLog',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.task.v1'),
      createEmptyInstance: UpdateTaskLog.$_createMessage)
    ..aE<$0.TaskStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $0.TaskStatus.values)
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTaskLog copyWith(void Function(UpdateTaskLog) updates) =>
      super.copyWith((message) => updates(message as UpdateTaskLog))
          as UpdateTaskLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateTaskLog() / UpdateTaskLog.new instead')
  static UpdateTaskLog create() => UpdateTaskLog._();
  static $pb.GeneratedMessage $_createMessage() => UpdateTaskLog._();
  @$core.override
  UpdateTaskLog createEmptyInstance() => UpdateTaskLog._();
  @$core.pragma('dart2js:noInline')
  static UpdateTaskLog getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateTaskLog>(
          UpdateTaskLog.$_createMessage);
  static UpdateTaskLog? _defaultInstance;

  @$pb.TagNumber(1)
  $0.TaskStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($0.TaskStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  /// Send an empty value to clear the nullable remarks column.
  @$pb.TagNumber(3)
  $core.String get remarks => $_getSZ(2);
  @$pb.TagNumber(3)
  set remarks($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemarks() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemarks() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
