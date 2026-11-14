// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/update_incident_log.proto.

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

class UpdateIncidentLog extends $pb.GeneratedMessage {
  factory UpdateIncidentLog({
    $1.IncidentStatus? status,
    $core.String? description,
    $core.String? remarks,
    IncidentLogImageReplacement? imageReplacement,
  }) {
    final result = UpdateIncidentLog._();
    if (status != null) result.status = status;
    if (description != null) result.description = description;
    if (remarks != null) result.remarks = remarks;
    if (imageReplacement != null) result.imageReplacement = imageReplacement;
    return result;
  }

  UpdateIncidentLog._();

  factory UpdateIncidentLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentLog()..mergeFromBuffer(data, registry);
  factory UpdateIncidentLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncidentLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateIncidentLog',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: UpdateIncidentLog.$_createMessage)
    ..aE<$1.IncidentStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: $1.IncidentStatus.values)
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'remarks')
    ..aOM<IncidentLogImageReplacement>(
        4, _omitFieldNames ? '' : 'imageReplacement',
        subBuilder: IncidentLogImageReplacement.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncidentLog copyWith(void Function(UpdateIncidentLog) updates) =>
      super.copyWith((message) => updates(message as UpdateIncidentLog))
          as UpdateIncidentLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateIncidentLog() / UpdateIncidentLog.new instead')
  static UpdateIncidentLog create() => UpdateIncidentLog._();
  static $pb.GeneratedMessage $_createMessage() => UpdateIncidentLog._();
  @$core.override
  UpdateIncidentLog createEmptyInstance() => UpdateIncidentLog._();
  @$core.pragma('dart2js:noInline')
  static UpdateIncidentLog getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateIncidentLog>(
          UpdateIncidentLog.$_createMessage);
  static UpdateIncidentLog? _defaultInstance;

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

  /// Omit to keep the current images. Provide an empty items list to clear them.
  @$pb.TagNumber(4)
  IncidentLogImageReplacement get imageReplacement => $_getN(3);
  @$pb.TagNumber(4)
  set imageReplacement(IncidentLogImageReplacement value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasImageReplacement() => $_has(3);
  @$pb.TagNumber(4)
  void clearImageReplacement() => $_clearField(4);
  @$pb.TagNumber(4)
  IncidentLogImageReplacement ensureImageReplacement() => $_ensure(3);
}

class IncidentLogImageReplacement extends $pb.GeneratedMessage {
  factory IncidentLogImageReplacement({
    $core.Iterable<$0.ImageEvidenceAttachment>? items,
  }) {
    final result = IncidentLogImageReplacement._();
    if (items != null) result.items.addAll(items);
    return result;
  }

  IncidentLogImageReplacement._();

  factory IncidentLogImageReplacement.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentLogImageReplacement()..mergeFromBuffer(data, registry);
  factory IncidentLogImageReplacement.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentLogImageReplacement()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IncidentLogImageReplacement',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: IncidentLogImageReplacement.$_createMessage)
    ..pPM<$0.ImageEvidenceAttachment>(1, _omitFieldNames ? '' : 'items',
        subBuilder: $0.ImageEvidenceAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentLogImageReplacement clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentLogImageReplacement copyWith(
          void Function(IncidentLogImageReplacement) updates) =>
      super.copyWith(
              (message) => updates(message as IncidentLogImageReplacement))
          as IncidentLogImageReplacement;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use IncidentLogImageReplacement() / IncidentLogImageReplacement.new instead')
  static IncidentLogImageReplacement create() =>
      IncidentLogImageReplacement._();
  static $pb.GeneratedMessage $_createMessage() =>
      IncidentLogImageReplacement._();
  @$core.override
  IncidentLogImageReplacement createEmptyInstance() =>
      IncidentLogImageReplacement._();
  @$core.pragma('dart2js:noInline')
  static IncidentLogImageReplacement getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IncidentLogImageReplacement>(
          IncidentLogImageReplacement.$_createMessage);
  static IncidentLogImageReplacement? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.ImageEvidenceAttachment> get items => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
