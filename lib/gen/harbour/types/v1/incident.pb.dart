// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/incident.proto.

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

import 'file.pb.dart' as $3;
import 'incident.pbenum.dart';
import 'location.pb.dart' as $0;
import 'user.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'incident.pbenum.dart';

enum Incident_SpecificLocation { berth, wharf, terminal, notSet }

class Incident extends $pb.GeneratedMessage {
  factory Incident({
    $fixnum.Int64? id,
    $core.String? description,
    $0.LocationReference? port,
    $0.LocationReference? berth,
    $0.LocationReference? wharf,
    $0.LocationReference? terminal,
    $1.UserReference? createdBy,
    $2.Timestamp? createdAt,
  }) {
    final result = Incident._();
    if (id != null) result.id = id;
    if (description != null) result.description = description;
    if (port != null) result.port = port;
    if (berth != null) result.berth = berth;
    if (wharf != null) result.wharf = wharf;
    if (terminal != null) result.terminal = terminal;
    if (createdBy != null) result.createdBy = createdBy;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  Incident._();

  factory Incident.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Incident()..mergeFromBuffer(data, registry);
  factory Incident.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Incident()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Incident_SpecificLocation>
      _Incident_SpecificLocationByTag = {
    4: Incident_SpecificLocation.berth,
    5: Incident_SpecificLocation.wharf,
    6: Incident_SpecificLocation.terminal,
    0: Incident_SpecificLocation.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Incident',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: Incident.$_createMessage)
    ..oo(0, [4, 5, 6])
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOM<$0.LocationReference>(3, _omitFieldNames ? '' : 'port',
        subBuilder: $0.LocationReference.$_createMessage)
    ..aOM<$0.LocationReference>(4, _omitFieldNames ? '' : 'berth',
        subBuilder: $0.LocationReference.$_createMessage)
    ..aOM<$0.LocationReference>(5, _omitFieldNames ? '' : 'wharf',
        subBuilder: $0.LocationReference.$_createMessage)
    ..aOM<$0.LocationReference>(6, _omitFieldNames ? '' : 'terminal',
        subBuilder: $0.LocationReference.$_createMessage)
    ..aOM<$1.UserReference>(7, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $1.UserReference.$_createMessage)
    ..aOM<$2.Timestamp>(8, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $2.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Incident clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Incident copyWith(void Function(Incident) updates) =>
      super.copyWith((message) => updates(message as Incident)) as Incident;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Incident() / Incident.new instead')
  static Incident create() => Incident._();
  static $pb.GeneratedMessage $_createMessage() => Incident._();
  @$core.override
  Incident createEmptyInstance() => Incident._();
  @$core.pragma('dart2js:noInline')
  static Incident getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Incident>(Incident.$_createMessage);
  static Incident? _defaultInstance;

  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  Incident_SpecificLocation whichSpecificLocation() =>
      _Incident_SpecificLocationByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  void clearSpecificLocation() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.LocationReference get port => $_getN(2);
  @$pb.TagNumber(3)
  set port($0.LocationReference value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPort() => $_has(2);
  @$pb.TagNumber(3)
  void clearPort() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.LocationReference ensurePort() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.LocationReference get berth => $_getN(3);
  @$pb.TagNumber(4)
  set berth($0.LocationReference value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBerth() => $_has(3);
  @$pb.TagNumber(4)
  void clearBerth() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.LocationReference ensureBerth() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.LocationReference get wharf => $_getN(4);
  @$pb.TagNumber(5)
  set wharf($0.LocationReference value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasWharf() => $_has(4);
  @$pb.TagNumber(5)
  void clearWharf() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.LocationReference ensureWharf() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.LocationReference get terminal => $_getN(5);
  @$pb.TagNumber(6)
  set terminal($0.LocationReference value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTerminal() => $_has(5);
  @$pb.TagNumber(6)
  void clearTerminal() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.LocationReference ensureTerminal() => $_ensure(5);

  @$pb.TagNumber(7)
  $1.UserReference get createdBy => $_getN(6);
  @$pb.TagNumber(7)
  set createdBy($1.UserReference value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedBy() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedBy() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.UserReference ensureCreatedBy() => $_ensure(6);

  @$pb.TagNumber(8)
  $2.Timestamp get createdAt => $_getN(7);
  @$pb.TagNumber(8)
  set createdAt($2.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasCreatedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreatedAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $2.Timestamp ensureCreatedAt() => $_ensure(7);
}

class IncidentLog extends $pb.GeneratedMessage {
  factory IncidentLog({
    $fixnum.Int64? id,
    IncidentStatus? status,
    $core.String? description,
    $core.String? remarks,
    $2.Timestamp? createdAt,
    $core.Iterable<$3.ImageEvidenceReference>? images,
    $1.UserReference? createdBy,
  }) {
    final result = IncidentLog._();
    if (id != null) result.id = id;
    if (status != null) result.status = status;
    if (description != null) result.description = description;
    if (remarks != null) result.remarks = remarks;
    if (createdAt != null) result.createdAt = createdAt;
    if (images != null) result.images.addAll(images);
    if (createdBy != null) result.createdBy = createdBy;
    return result;
  }

  IncidentLog._();

  factory IncidentLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentLog()..mergeFromBuffer(data, registry);
  factory IncidentLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IncidentLog',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: IncidentLog.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aE<IncidentStatus>(2, _omitFieldNames ? '' : 'status',
        enumValues: IncidentStatus.values)
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'remarks')
    ..aOM<$2.Timestamp>(5, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $2.Timestamp.$_createMessage)
    ..pPM<$3.ImageEvidenceReference>(6, _omitFieldNames ? '' : 'images',
        subBuilder: $3.ImageEvidenceReference.$_createMessage)
    ..aOM<$1.UserReference>(7, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $1.UserReference.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentLog copyWith(void Function(IncidentLog) updates) =>
      super.copyWith((message) => updates(message as IncidentLog))
          as IncidentLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IncidentLog() / IncidentLog.new instead')
  static IncidentLog create() => IncidentLog._();
  static $pb.GeneratedMessage $_createMessage() => IncidentLog._();
  @$core.override
  IncidentLog createEmptyInstance() => IncidentLog._();
  @$core.pragma('dart2js:noInline')
  static IncidentLog getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IncidentLog>(
          IncidentLog.$_createMessage);
  static IncidentLog? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  IncidentStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(IncidentStatus value) => $_setField(2, value);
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
  $pb.PbList<$3.ImageEvidenceReference> get images => $_getList(5);

  @$pb.TagNumber(7)
  $1.UserReference get createdBy => $_getN(6);
  @$pb.TagNumber(7)
  set createdBy($1.UserReference value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedBy() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedBy() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.UserReference ensureCreatedBy() => $_ensure(6);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
