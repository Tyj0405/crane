// This is a generated file - do not edit.
//
// Generated from harbour/cargo/v1/create_cargo.proto.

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

class CreateCargo extends $pb.GeneratedMessage {
  factory CreateCargo({
    $core.String? name,
    $core.String? description,
    $core.double? quantity,
    $fixnum.Int64? unitOfMeasureId,
    $core.double? unitHeightM,
    $core.double? unitWidthM,
    $core.double? unitLengthM,
  }) {
    final result = CreateCargo._();
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (quantity != null) result.quantity = quantity;
    if (unitOfMeasureId != null) result.unitOfMeasureId = unitOfMeasureId;
    if (unitHeightM != null) result.unitHeightM = unitHeightM;
    if (unitWidthM != null) result.unitWidthM = unitWidthM;
    if (unitLengthM != null) result.unitLengthM = unitLengthM;
    return result;
  }

  CreateCargo._();

  factory CreateCargo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCargo()..mergeFromBuffer(data, registry);
  factory CreateCargo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCargo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateCargo',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: CreateCargo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aD(3, _omitFieldNames ? '' : 'quantity')
    ..aInt64(4, _omitFieldNames ? '' : 'unitOfMeasureId')
    ..aD(5, _omitFieldNames ? '' : 'unitHeightM')
    ..aD(6, _omitFieldNames ? '' : 'unitWidthM')
    ..aD(7, _omitFieldNames ? '' : 'unitLengthM')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCargo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCargo copyWith(void Function(CreateCargo) updates) =>
      super.copyWith((message) => updates(message as CreateCargo))
          as CreateCargo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateCargo() / CreateCargo.new instead')
  static CreateCargo create() => CreateCargo._();
  static $pb.GeneratedMessage $_createMessage() => CreateCargo._();
  @$core.override
  CreateCargo createEmptyInstance() => CreateCargo._();
  @$core.pragma('dart2js:noInline')
  static CreateCargo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateCargo>(
          CreateCargo.$_createMessage);
  static CreateCargo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get quantity => $_getN(2);
  @$pb.TagNumber(3)
  set quantity($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasQuantity() => $_has(2);
  @$pb.TagNumber(3)
  void clearQuantity() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get unitOfMeasureId => $_getI64(3);
  @$pb.TagNumber(4)
  set unitOfMeasureId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUnitOfMeasureId() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnitOfMeasureId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get unitHeightM => $_getN(4);
  @$pb.TagNumber(5)
  set unitHeightM($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnitHeightM() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnitHeightM() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get unitWidthM => $_getN(5);
  @$pb.TagNumber(6)
  set unitWidthM($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnitWidthM() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnitWidthM() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get unitLengthM => $_getN(6);
  @$pb.TagNumber(7)
  set unitLengthM($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUnitLengthM() => $_has(6);
  @$pb.TagNumber(7)
  void clearUnitLengthM() => $_clearField(7);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
