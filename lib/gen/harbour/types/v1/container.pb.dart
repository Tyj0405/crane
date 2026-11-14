// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/container.proto.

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

class CargoContainer extends $pb.GeneratedMessage {
  factory CargoContainer({
    $fixnum.Int64? id,
    $core.String? cin,
    ContainerStandardizedSize? size,
  }) {
    final result = CargoContainer._();
    if (id != null) result.id = id;
    if (cin != null) result.cin = cin;
    if (size != null) result.size = size;
    return result;
  }

  CargoContainer._();

  factory CargoContainer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoContainer()..mergeFromBuffer(data, registry);
  factory CargoContainer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoContainer()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CargoContainer',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: CargoContainer.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'cin')
    ..aOM<ContainerStandardizedSize>(3, _omitFieldNames ? '' : 'size',
        subBuilder: ContainerStandardizedSize.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoContainer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoContainer copyWith(void Function(CargoContainer) updates) =>
      super.copyWith((message) => updates(message as CargoContainer))
          as CargoContainer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CargoContainer() / CargoContainer.new instead')
  static CargoContainer create() => CargoContainer._();
  static $pb.GeneratedMessage $_createMessage() => CargoContainer._();
  @$core.override
  CargoContainer createEmptyInstance() => CargoContainer._();
  @$core.pragma('dart2js:noInline')
  static CargoContainer getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CargoContainer>(
          CargoContainer.$_createMessage);
  static CargoContainer? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cin => $_getSZ(1);
  @$pb.TagNumber(2)
  set cin($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCin() => $_has(1);
  @$pb.TagNumber(2)
  void clearCin() => $_clearField(2);

  @$pb.TagNumber(3)
  ContainerStandardizedSize get size => $_getN(2);
  @$pb.TagNumber(3)
  set size(ContainerStandardizedSize value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);
  @$pb.TagNumber(3)
  ContainerStandardizedSize ensureSize() => $_ensure(2);
}

class ContainerStandardizedSize extends $pb.GeneratedMessage {
  factory ContainerStandardizedSize({
    $fixnum.Int64? id,
    $core.int? widthFt,
    $core.int? lengthFt,
    $core.int? heightFt,
  }) {
    final result = ContainerStandardizedSize._();
    if (id != null) result.id = id;
    if (widthFt != null) result.widthFt = widthFt;
    if (lengthFt != null) result.lengthFt = lengthFt;
    if (heightFt != null) result.heightFt = heightFt;
    return result;
  }

  ContainerStandardizedSize._();

  factory ContainerStandardizedSize.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContainerStandardizedSize()..mergeFromBuffer(data, registry);
  factory ContainerStandardizedSize.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContainerStandardizedSize()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContainerStandardizedSize',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ContainerStandardizedSize.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'widthFt')
    ..aI(3, _omitFieldNames ? '' : 'lengthFt')
    ..aI(4, _omitFieldNames ? '' : 'heightFt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContainerStandardizedSize clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContainerStandardizedSize copyWith(
          void Function(ContainerStandardizedSize) updates) =>
      super.copyWith((message) => updates(message as ContainerStandardizedSize))
          as ContainerStandardizedSize;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContainerStandardizedSize() / ContainerStandardizedSize.new instead')
  static ContainerStandardizedSize create() => ContainerStandardizedSize._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContainerStandardizedSize._();
  @$core.override
  ContainerStandardizedSize createEmptyInstance() =>
      ContainerStandardizedSize._();
  @$core.pragma('dart2js:noInline')
  static ContainerStandardizedSize getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContainerStandardizedSize>(
          ContainerStandardizedSize.$_createMessage);
  static ContainerStandardizedSize? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get widthFt => $_getIZ(1);
  @$pb.TagNumber(2)
  set widthFt($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWidthFt() => $_has(1);
  @$pb.TagNumber(2)
  void clearWidthFt() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get lengthFt => $_getIZ(2);
  @$pb.TagNumber(3)
  set lengthFt($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLengthFt() => $_has(2);
  @$pb.TagNumber(3)
  void clearLengthFt() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get heightFt => $_getIZ(3);
  @$pb.TagNumber(4)
  set heightFt($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHeightFt() => $_has(3);
  @$pb.TagNumber(4)
  void clearHeightFt() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
