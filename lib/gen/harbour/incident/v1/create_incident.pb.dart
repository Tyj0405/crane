// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/create_incident.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/file.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

enum CreateIncident_SpecificLocationId { berthId, wharfId, terminalId, notSet }

class CreateIncident extends $pb.GeneratedMessage {
  factory CreateIncident({
    $core.String? description,
    $fixnum.Int64? portId,
    $fixnum.Int64? berthId,
    $fixnum.Int64? wharfId,
    $fixnum.Int64? terminalId,
    $core.Iterable<$0.ImageEvidenceAttachment>? images,
  }) {
    final result = CreateIncident._();
    if (description != null) result.description = description;
    if (portId != null) result.portId = portId;
    if (berthId != null) result.berthId = berthId;
    if (wharfId != null) result.wharfId = wharfId;
    if (terminalId != null) result.terminalId = terminalId;
    if (images != null) result.images.addAll(images);
    return result;
  }

  CreateIncident._();

  factory CreateIncident.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateIncident()..mergeFromBuffer(data, registry);
  factory CreateIncident.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateIncident()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CreateIncident_SpecificLocationId>
      _CreateIncident_SpecificLocationIdByTag = {
    3: CreateIncident_SpecificLocationId.berthId,
    4: CreateIncident_SpecificLocationId.wharfId,
    5: CreateIncident_SpecificLocationId.terminalId,
    0: CreateIncident_SpecificLocationId.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateIncident',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: CreateIncident.$_createMessage)
    ..oo(0, [3, 4, 5])
    ..aOS(1, _omitFieldNames ? '' : 'description')
    ..aInt64(2, _omitFieldNames ? '' : 'portId')
    ..aInt64(3, _omitFieldNames ? '' : 'berthId')
    ..aInt64(4, _omitFieldNames ? '' : 'wharfId')
    ..aInt64(5, _omitFieldNames ? '' : 'terminalId')
    ..pPM<$0.ImageEvidenceAttachment>(6, _omitFieldNames ? '' : 'images',
        subBuilder: $0.ImageEvidenceAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateIncident clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateIncident copyWith(void Function(CreateIncident) updates) =>
      super.copyWith((message) => updates(message as CreateIncident))
          as CreateIncident;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateIncident() / CreateIncident.new instead')
  static CreateIncident create() => CreateIncident._();
  static $pb.GeneratedMessage $_createMessage() => CreateIncident._();
  @$core.override
  CreateIncident createEmptyInstance() => CreateIncident._();
  @$core.pragma('dart2js:noInline')
  static CreateIncident getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateIncident>(
          CreateIncident.$_createMessage);
  static CreateIncident? _defaultInstance;

  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  CreateIncident_SpecificLocationId whichSpecificLocationId() =>
      _CreateIncident_SpecificLocationIdByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  void clearSpecificLocationId() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get description => $_getSZ(0);
  @$pb.TagNumber(1)
  set description($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDescription() => $_has(0);
  @$pb.TagNumber(1)
  void clearDescription() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get portId => $_getI64(1);
  @$pb.TagNumber(2)
  set portId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPortId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPortId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get berthId => $_getI64(2);
  @$pb.TagNumber(3)
  set berthId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBerthId() => $_has(2);
  @$pb.TagNumber(3)
  void clearBerthId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get wharfId => $_getI64(3);
  @$pb.TagNumber(4)
  set wharfId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWharfId() => $_has(3);
  @$pb.TagNumber(4)
  void clearWharfId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get terminalId => $_getI64(4);
  @$pb.TagNumber(5)
  set terminalId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTerminalId() => $_has(4);
  @$pb.TagNumber(5)
  void clearTerminalId() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$0.ImageEvidenceAttachment> get images => $_getList(5);
}

class IncidentImageInput extends $pb.GeneratedMessage {
  factory IncidentImageInput({
    $fixnum.Int64? fileId,
    $core.String? remarks,
  }) {
    final result = IncidentImageInput._();
    if (fileId != null) result.fileId = fileId;
    if (remarks != null) result.remarks = remarks;
    return result;
  }

  IncidentImageInput._();

  factory IncidentImageInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentImageInput()..mergeFromBuffer(data, registry);
  factory IncidentImageInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentImageInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IncidentImageInput',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: IncidentImageInput.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'fileId')
    ..aOS(2, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentImageInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentImageInput copyWith(void Function(IncidentImageInput) updates) =>
      super.copyWith((message) => updates(message as IncidentImageInput))
          as IncidentImageInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IncidentImageInput() / IncidentImageInput.new instead')
  static IncidentImageInput create() => IncidentImageInput._();
  static $pb.GeneratedMessage $_createMessage() => IncidentImageInput._();
  @$core.override
  IncidentImageInput createEmptyInstance() => IncidentImageInput._();
  @$core.pragma('dart2js:noInline')
  static IncidentImageInput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IncidentImageInput>(
          IncidentImageInput.$_createMessage);
  static IncidentImageInput? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get fileId => $_getI64(0);
  @$pb.TagNumber(1)
  set fileId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFileId() => $_has(0);
  @$pb.TagNumber(1)
  void clearFileId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get remarks => $_getSZ(1);
  @$pb.TagNumber(2)
  set remarks($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemarks() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemarks() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
