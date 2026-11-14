// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/get_incident.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/incident.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class IncidentSummary extends $pb.GeneratedMessage {
  factory IncidentSummary({
    $0.Incident? info,
    $0.IncidentStatus? latestStatus,
    $core.int? evidenceCount,
  }) {
    final result = IncidentSummary._();
    if (info != null) result.info = info;
    if (latestStatus != null) result.latestStatus = latestStatus;
    if (evidenceCount != null) result.evidenceCount = evidenceCount;
    return result;
  }

  IncidentSummary._();

  factory IncidentSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentSummary()..mergeFromBuffer(data, registry);
  factory IncidentSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IncidentSummary',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: IncidentSummary.$_createMessage)
    ..aOM<$0.Incident>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.Incident.$_createMessage)
    ..aE<$0.IncidentStatus>(9, _omitFieldNames ? '' : 'latestStatus',
        enumValues: $0.IncidentStatus.values)
    ..aI(10, _omitFieldNames ? '' : 'evidenceCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentSummary copyWith(void Function(IncidentSummary) updates) =>
      super.copyWith((message) => updates(message as IncidentSummary))
          as IncidentSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IncidentSummary() / IncidentSummary.new instead')
  static IncidentSummary create() => IncidentSummary._();
  static $pb.GeneratedMessage $_createMessage() => IncidentSummary._();
  @$core.override
  IncidentSummary createEmptyInstance() => IncidentSummary._();
  @$core.pragma('dart2js:noInline')
  static IncidentSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IncidentSummary>(
          IncidentSummary.$_createMessage);
  static IncidentSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Incident get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.Incident value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Incident ensureInfo() => $_ensure(0);

  @$pb.TagNumber(9)
  $0.IncidentStatus get latestStatus => $_getN(1);
  @$pb.TagNumber(9)
  set latestStatus($0.IncidentStatus value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasLatestStatus() => $_has(1);
  @$pb.TagNumber(9)
  void clearLatestStatus() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get evidenceCount => $_getIZ(2);
  @$pb.TagNumber(10)
  set evidenceCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(10)
  $core.bool hasEvidenceCount() => $_has(2);
  @$pb.TagNumber(10)
  void clearEvidenceCount() => $_clearField(10);
}

class IncidentDetails extends $pb.GeneratedMessage {
  factory IncidentDetails({
    $0.Incident? info,
    $core.Iterable<$0.IncidentLog>? logs,
  }) {
    final result = IncidentDetails._();
    if (info != null) result.info = info;
    if (logs != null) result.logs.addAll(logs);
    return result;
  }

  IncidentDetails._();

  factory IncidentDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentDetails()..mergeFromBuffer(data, registry);
  factory IncidentDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IncidentDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IncidentDetails',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.incident.v1'),
      createEmptyInstance: IncidentDetails.$_createMessage)
    ..aOM<$0.Incident>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.Incident.$_createMessage)
    ..pPM<$0.IncidentLog>(2, _omitFieldNames ? '' : 'logs',
        subBuilder: $0.IncidentLog.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IncidentDetails copyWith(void Function(IncidentDetails) updates) =>
      super.copyWith((message) => updates(message as IncidentDetails))
          as IncidentDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IncidentDetails() / IncidentDetails.new instead')
  static IncidentDetails create() => IncidentDetails._();
  static $pb.GeneratedMessage $_createMessage() => IncidentDetails._();
  @$core.override
  IncidentDetails createEmptyInstance() => IncidentDetails._();
  @$core.pragma('dart2js:noInline')
  static IncidentDetails getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IncidentDetails>(
          IncidentDetails.$_createMessage);
  static IncidentDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Incident get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.Incident value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Incident ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.IncidentLog> get logs => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
