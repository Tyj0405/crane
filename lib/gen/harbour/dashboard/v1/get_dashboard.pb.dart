// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/get_dashboard.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/dashboard.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class DashboardSummary extends $pb.GeneratedMessage {
  factory DashboardSummary({
    $0.Dashboard? info,
    $core.bool? isMyPreference,
    $core.bool? isPortDefault,
  }) {
    final result = DashboardSummary._();
    if (info != null) result.info = info;
    if (isMyPreference != null) result.isMyPreference = isMyPreference;
    if (isPortDefault != null) result.isPortDefault = isPortDefault;
    return result;
  }

  DashboardSummary._();

  factory DashboardSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardSummary()..mergeFromBuffer(data, registry);
  factory DashboardSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DashboardSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: DashboardSummary.$_createMessage)
    ..aOM<$0.Dashboard>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.Dashboard.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'isMyPreference')
    ..aOB(3, _omitFieldNames ? '' : 'isPortDefault')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardSummary copyWith(void Function(DashboardSummary) updates) =>
      super.copyWith((message) => updates(message as DashboardSummary))
          as DashboardSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DashboardSummary() / DashboardSummary.new instead')
  static DashboardSummary create() => DashboardSummary._();
  static $pb.GeneratedMessage $_createMessage() => DashboardSummary._();
  @$core.override
  DashboardSummary createEmptyInstance() => DashboardSummary._();
  @$core.pragma('dart2js:noInline')
  static DashboardSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DashboardSummary>(
          DashboardSummary.$_createMessage);
  static DashboardSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Dashboard get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.Dashboard value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Dashboard ensureInfo() => $_ensure(0);

  /// Derived from the two preference relationship tables for the current caller
  /// and the dashboard's port.
  @$pb.TagNumber(2)
  $core.bool get isMyPreference => $_getBF(1);
  @$pb.TagNumber(2)
  set isMyPreference($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsMyPreference() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsMyPreference() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isPortDefault => $_getBF(2);
  @$pb.TagNumber(3)
  set isPortDefault($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsPortDefault() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsPortDefault() => $_clearField(3);
}

class DashboardDetails extends $pb.GeneratedMessage {
  factory DashboardDetails({
    $0.Dashboard? dashboard,
    $core.Iterable<$0.DashboardLayout>? layouts,
    $core.bool? isMyPreference,
    $core.bool? isPortDefault,
  }) {
    final result = DashboardDetails._();
    if (dashboard != null) result.dashboard = dashboard;
    if (layouts != null) result.layouts.addAll(layouts);
    if (isMyPreference != null) result.isMyPreference = isMyPreference;
    if (isPortDefault != null) result.isPortDefault = isPortDefault;
    return result;
  }

  DashboardDetails._();

  factory DashboardDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardDetails()..mergeFromBuffer(data, registry);
  factory DashboardDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DashboardDetails',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: DashboardDetails.$_createMessage)
    ..aOM<$0.Dashboard>(1, _omitFieldNames ? '' : 'dashboard',
        subBuilder: $0.Dashboard.$_createMessage)
    ..pPM<$0.DashboardLayout>(2, _omitFieldNames ? '' : 'layouts',
        subBuilder: $0.DashboardLayout.$_createMessage)
    ..aOB(3, _omitFieldNames ? '' : 'isMyPreference')
    ..aOB(4, _omitFieldNames ? '' : 'isPortDefault')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardDetails copyWith(void Function(DashboardDetails) updates) =>
      super.copyWith((message) => updates(message as DashboardDetails))
          as DashboardDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DashboardDetails() / DashboardDetails.new instead')
  static DashboardDetails create() => DashboardDetails._();
  static $pb.GeneratedMessage $_createMessage() => DashboardDetails._();
  @$core.override
  DashboardDetails createEmptyInstance() => DashboardDetails._();
  @$core.pragma('dart2js:noInline')
  static DashboardDetails getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DashboardDetails>(
          DashboardDetails.$_createMessage);
  static DashboardDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Dashboard get dashboard => $_getN(0);
  @$pb.TagNumber(1)
  set dashboard($0.Dashboard value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDashboard() => $_has(0);
  @$pb.TagNumber(1)
  void clearDashboard() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Dashboard ensureDashboard() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.DashboardLayout> get layouts => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get isMyPreference => $_getBF(2);
  @$pb.TagNumber(3)
  set isMyPreference($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsMyPreference() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsMyPreference() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isPortDefault => $_getBF(3);
  @$pb.TagNumber(4)
  set isPortDefault($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsPortDefault() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsPortDefault() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
