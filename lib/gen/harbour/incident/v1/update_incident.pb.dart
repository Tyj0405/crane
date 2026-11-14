// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/update_incident.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

enum UpdateIncident_SpecificLocationUpdate {
  berthId,
  wharfId,
  terminalId,
  clearSpecificLocation,
  notSet
}

class UpdateIncident extends $pb.GeneratedMessage {
  factory UpdateIncident({
    $core.String? description,
    $fixnum.Int64? portId,
    $fixnum.Int64? berthId,
    $fixnum.Int64? wharfId,
    $fixnum.Int64? terminalId,
    $core.bool? clearSpecificLocation,
  }) {
    final result = UpdateIncident._();
    if (description != null) result.description = description;
    if (portId != null) result.portId = portId;
    if (berthId != null) result.berthId = berthId;
    if (wharfId != null) result.wharfId = wharfId;
    if (terminalId != null) result.terminalId = terminalId;
    if (clearSpecificLocation != null)
      result.clearSpecificLocation = clearSpecificLocation;
    return result;
  }

  UpdateIncident._();

  factory UpdateIncident.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncident()..mergeFromBuffer(data, registry);
  factory UpdateIncident.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateIncident()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, UpdateIncident_SpecificLocationUpdate>
      _UpdateIncident_SpecificLocationUpdateByTag = {
    3: UpdateIncident_SpecificLocationUpdate.berthId,
    4: UpdateIncident_SpecificLocationUpdate.wharfId,
    5: UpdateIncident_SpecificLocationUpdate.terminalId,
    6: UpdateIncident_SpecificLocationUpdate.clearSpecificLocation,
    0: UpdateIncident_SpecificLocationUpdate.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateIncident',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: UpdateIncident.$_createMessage)
    ..oo(0, [3, 4, 5, 6])
    ..aOS(1, _omitFieldNames ? '' : 'description')
    ..aInt64(2, _omitFieldNames ? '' : 'portId')
    ..aInt64(3, _omitFieldNames ? '' : 'berthId')
    ..aInt64(4, _omitFieldNames ? '' : 'wharfId')
    ..aInt64(5, _omitFieldNames ? '' : 'terminalId')
    ..aOB(6, _omitFieldNames ? '' : 'clearSpecificLocation')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncident clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateIncident copyWith(void Function(UpdateIncident) updates) =>
      super.copyWith((message) => updates(message as UpdateIncident))
          as UpdateIncident;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateIncident() / UpdateIncident.new instead')
  static UpdateIncident create() => UpdateIncident._();
  static $pb.GeneratedMessage $_createMessage() => UpdateIncident._();
  @$core.override
  UpdateIncident createEmptyInstance() => UpdateIncident._();
  @$core.pragma('dart2js:noInline')
  static UpdateIncident getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateIncident>(
          UpdateIncident.$_createMessage);
  static UpdateIncident? _defaultInstance;

  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  UpdateIncident_SpecificLocationUpdate whichSpecificLocationUpdate() =>
      _UpdateIncident_SpecificLocationUpdateByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  void clearSpecificLocationUpdate() => $_clearField($_whichOneof(0));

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
  $core.bool get clearSpecificLocation => $_getBF(5);
  @$pb.TagNumber(6)
  set clearSpecificLocation($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasClearSpecificLocation() => $_has(5);
  @$pb.TagNumber(6)
  void clearClearSpecificLocation() => $_clearField(6);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
