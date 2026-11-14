// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/dashboard.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart' as $2;

import 'location.pb.dart' as $0;
import 'user.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Dashboard extends $pb.GeneratedMessage {
  factory Dashboard({
    $fixnum.Int64? id,
    $core.String? name,
    $0.LocationReference? port,
    $1.UserReference? createdBy,
  }) {
    final result = Dashboard._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (port != null) result.port = port;
    if (createdBy != null) result.createdBy = createdBy;
    return result;
  }

  Dashboard._();

  factory Dashboard.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Dashboard()..mergeFromBuffer(data, registry);
  factory Dashboard.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Dashboard()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Dashboard',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: Dashboard.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOM<$0.LocationReference>(3, _omitFieldNames ? '' : 'port',
        subBuilder: $0.LocationReference.$_createMessage)
    ..aOM<$1.UserReference>(4, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $1.UserReference.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Dashboard clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Dashboard copyWith(void Function(Dashboard) updates) =>
      super.copyWith((message) => updates(message as Dashboard)) as Dashboard;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Dashboard() / Dashboard.new instead')
  static Dashboard create() => Dashboard._();
  static $pb.GeneratedMessage $_createMessage() => Dashboard._();
  @$core.override
  Dashboard createEmptyInstance() => Dashboard._();
  @$core.pragma('dart2js:noInline')
  static Dashboard getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Dashboard>(Dashboard.$_createMessage);
  static Dashboard? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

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
  $1.UserReference get createdBy => $_getN(3);
  @$pb.TagNumber(4)
  set createdBy($1.UserReference value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedBy() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedBy() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.UserReference ensureCreatedBy() => $_ensure(3);
}

class DashboardLayout extends $pb.GeneratedMessage {
  factory DashboardLayout({
    $fixnum.Int64? id,
    $core.String? component,
    $core.String? title,
    $core.int? position,
    $2.Struct? data,
  }) {
    final result = DashboardLayout._();
    if (id != null) result.id = id;
    if (component != null) result.component = component;
    if (title != null) result.title = title;
    if (position != null) result.position = position;
    if (data != null) result.data = data;
    return result;
  }

  DashboardLayout._();

  factory DashboardLayout.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardLayout()..mergeFromBuffer(data, registry);
  factory DashboardLayout.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardLayout()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DashboardLayout',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: DashboardLayout.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'component')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aI(4, _omitFieldNames ? '' : 'position', fieldType: $pb.PbFieldType.OU3)
    ..aOM<$2.Struct>(5, _omitFieldNames ? '' : 'data',
        subBuilder: $2.Struct.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardLayout clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardLayout copyWith(void Function(DashboardLayout) updates) =>
      super.copyWith((message) => updates(message as DashboardLayout))
          as DashboardLayout;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DashboardLayout() / DashboardLayout.new instead')
  static DashboardLayout create() => DashboardLayout._();
  static $pb.GeneratedMessage $_createMessage() => DashboardLayout._();
  @$core.override
  DashboardLayout createEmptyInstance() => DashboardLayout._();
  @$core.pragma('dart2js:noInline')
  static DashboardLayout getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DashboardLayout>(
          DashboardLayout.$_createMessage);
  static DashboardLayout? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get component => $_getSZ(1);
  @$pb.TagNumber(2)
  set component($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasComponent() => $_has(1);
  @$pb.TagNumber(2)
  void clearComponent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get position => $_getIZ(3);
  @$pb.TagNumber(4)
  set position($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPosition() => $_has(3);
  @$pb.TagNumber(4)
  void clearPosition() => $_clearField(4);

  @$pb.TagNumber(5)
  $2.Struct get data => $_getN(4);
  @$pb.TagNumber(5)
  set data($2.Struct value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasData() => $_has(4);
  @$pb.TagNumber(5)
  void clearData() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.Struct ensureData() => $_ensure(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
