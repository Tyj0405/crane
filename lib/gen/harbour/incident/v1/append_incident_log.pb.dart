// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/append_incident_log.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/file.pb.dart' as $0;
import '../../types/v1/incident.pbenum.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class AppendIncidentLog extends $pb.GeneratedMessage {
  factory AppendIncidentLog({
    $1.IncidentStatus? status,
    $core.String? description,
    $core.String? remarks,
    $core.Iterable<$0.ImageEvidenceAttachment>? images,
  }) {
    final result = AppendIncidentLog._();
    if (status != null) result.status = status;
    if (description != null) result.description = description;
    if (remarks != null) result.remarks = remarks;
    if (images != null) result.images.addAll(images);
    return result;
  }

  AppendIncidentLog._();

  factory AppendIncidentLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendIncidentLog()..mergeFromBuffer(data, registry);
  factory AppendIncidentLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendIncidentLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppendIncidentLog',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: AppendIncidentLog.$_createMessage)
    ..aE<$1.IncidentStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $1.IncidentStatus.values)
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'remarks')
    ..pPM<$0.ImageEvidenceAttachment>(4, _omitFieldNames ? '' : 'images',
        subBuilder: $0.ImageEvidenceAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendIncidentLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendIncidentLog copyWith(void Function(AppendIncidentLog) updates) =>
      super.copyWith((message) => updates(message as AppendIncidentLog))
          as AppendIncidentLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppendIncidentLog() / AppendIncidentLog.new instead')
  static AppendIncidentLog create() => AppendIncidentLog._();
  static $pb.GeneratedMessage $_createMessage() => AppendIncidentLog._();
  @$core.override
  AppendIncidentLog createEmptyInstance() => AppendIncidentLog._();
  @$core.pragma('dart2js:noInline')
  static AppendIncidentLog getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppendIncidentLog>(
          AppendIncidentLog.$_createMessage);
  static AppendIncidentLog? _defaultInstance;

  @$pb.TagNumber(1)
  $1.IncidentStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status($1.IncidentStatus value) => $_setField(1, value);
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

  @$pb.TagNumber(3)
  $core.String get remarks => $_getSZ(2);
  @$pb.TagNumber(3)
  set remarks($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemarks() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemarks() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$0.ImageEvidenceAttachment> get images => $_getList(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
