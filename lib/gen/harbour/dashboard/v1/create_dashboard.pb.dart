// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/create_dashboard.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CreateDashboard extends $pb.GeneratedMessage {
  factory CreateDashboard({
    $core.String? name,
    $fixnum.Int64? portId,
    $core.Iterable<DashboardLayoutInput>? layouts,
  }) {
    final result = CreateDashboard._();
    if (name != null) result.name = name;
    if (portId != null) result.portId = portId;
    if (layouts != null) result.layouts.addAll(layouts);
    return result;
  }

  CreateDashboard._();

  factory CreateDashboard.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDashboard()..mergeFromBuffer(data, registry);
  factory CreateDashboard.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDashboard()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDashboard',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: CreateDashboard.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aInt64(2, _omitFieldNames ? '' : 'portId')
    ..pPM<DashboardLayoutInput>(3, _omitFieldNames ? '' : 'layouts',
        subBuilder: DashboardLayoutInput.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDashboard clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDashboard copyWith(void Function(CreateDashboard) updates) =>
      super.copyWith((message) => updates(message as CreateDashboard))
          as CreateDashboard;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateDashboard() / CreateDashboard.new instead')
  static CreateDashboard create() => CreateDashboard._();
  static $pb.GeneratedMessage $_createMessage() => CreateDashboard._();
  @$core.override
  CreateDashboard createEmptyInstance() => CreateDashboard._();
  @$core.pragma('dart2js:noInline')
  static CreateDashboard getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateDashboard>(
          CreateDashboard.$_createMessage);
  static CreateDashboard? _defaultInstance;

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

  @$pb.TagNumber(3)
  $pb.PbList<DashboardLayoutInput> get layouts => $_getList(2);
}

class DashboardLayoutInput extends $pb.GeneratedMessage {
  factory DashboardLayoutInput({
    $fixnum.Int64? componentId,
    $core.String? title,
    $core.int? position,
    $0.Struct? data,
  }) {
    final result = DashboardLayoutInput._();
    if (componentId != null) result.componentId = componentId;
    if (title != null) result.title = title;
    if (position != null) result.position = position;
    if (data != null) result.data = data;
    return result;
  }

  DashboardLayoutInput._();

  factory DashboardLayoutInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardLayoutInput()..mergeFromBuffer(data, registry);
  factory DashboardLayoutInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DashboardLayoutInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DashboardLayoutInput',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.dashboard.v1'),
      createEmptyInstance: DashboardLayoutInput.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'componentId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aI(3, _omitFieldNames ? '' : 'position', fieldType: $pb.PbFieldType.OU3)
    ..aOM<$0.Struct>(4, _omitFieldNames ? '' : 'data',
        subBuilder: $0.Struct.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardLayoutInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DashboardLayoutInput copyWith(void Function(DashboardLayoutInput) updates) =>
      super.copyWith((message) => updates(message as DashboardLayoutInput))
          as DashboardLayoutInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DashboardLayoutInput() / DashboardLayoutInput.new instead')
  static DashboardLayoutInput create() => DashboardLayoutInput._();
  static $pb.GeneratedMessage $_createMessage() => DashboardLayoutInput._();
  @$core.override
  DashboardLayoutInput createEmptyInstance() => DashboardLayoutInput._();
  @$core.pragma('dart2js:noInline')
  static DashboardLayoutInput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DashboardLayoutInput>(
          DashboardLayoutInput.$_createMessage);
  static DashboardLayoutInput? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get componentId => $_getI64(0);
  @$pb.TagNumber(1)
  set componentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasComponentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearComponentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get position => $_getIZ(2);
  @$pb.TagNumber(3)
  set position($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPosition() => $_has(2);
  @$pb.TagNumber(3)
  void clearPosition() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Struct get data => $_getN(3);
  @$pb.TagNumber(4)
  set data($0.Struct value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasData() => $_has(3);
  @$pb.TagNumber(4)
  void clearData() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Struct ensureData() => $_ensure(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
