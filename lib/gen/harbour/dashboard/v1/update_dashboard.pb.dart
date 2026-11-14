// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/update_dashboard.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'create_dashboard.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class UpdateDashboard extends $pb.GeneratedMessage {
  factory UpdateDashboard({
    $core.String? name,
    $fixnum.Int64? portId,
    $core.Iterable<$0.DashboardLayoutInput>? layouts,
  }) {
    final result = UpdateDashboard._();
    if (name != null) result.name = name;
    if (portId != null) result.portId = portId;
    if (layouts != null) result.layouts.addAll(layouts);
    return result;
  }

  UpdateDashboard._();

  factory UpdateDashboard.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDashboard()..mergeFromBuffer(data, registry);
  factory UpdateDashboard.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDashboard()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDashboard',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: UpdateDashboard.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aInt64(2, _omitFieldNames ? '' : 'portId')
    ..pPM<$0.DashboardLayoutInput>(3, _omitFieldNames ? '' : 'layouts',
        subBuilder: $0.DashboardLayoutInput.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDashboard clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDashboard copyWith(void Function(UpdateDashboard) updates) =>
      super.copyWith((message) => updates(message as UpdateDashboard))
          as UpdateDashboard;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateDashboard() / UpdateDashboard.new instead')
  static UpdateDashboard create() => UpdateDashboard._();
  static $pb.GeneratedMessage $_createMessage() => UpdateDashboard._();
  @$core.override
  UpdateDashboard createEmptyInstance() => UpdateDashboard._();
  @$core.pragma('dart2js:noInline')
  static UpdateDashboard getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateDashboard>(
          UpdateDashboard.$_createMessage);
  static UpdateDashboard? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get portId => $_getI64(1);
  @$pb.TagNumber(2)
  set portId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPortId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPortId() => $_clearField(2);

  /// This list is the complete desired layout. Components omitted from the list
  /// are removed, and the position values define the new display order.
  @$pb.TagNumber(3)
  $pb.PbList<$0.DashboardLayoutInput> get layouts => $_getList(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
