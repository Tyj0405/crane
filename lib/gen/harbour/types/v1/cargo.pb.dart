// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/cargo.proto.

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

export 'cargo.pbenum.dart';

class UnitOfMeasure extends $pb.GeneratedMessage {
  factory UnitOfMeasure({
    $fixnum.Int64? id,
    $core.String? abbreviation,
    $core.String? description,
  }) {
    final result = UnitOfMeasure._();
    if (id != null) result.id = id;
    if (abbreviation != null) result.abbreviation = abbreviation;
    if (description != null) result.description = description;
    return result;
  }

  UnitOfMeasure._();

  factory UnitOfMeasure.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnitOfMeasure()..mergeFromBuffer(data, registry);
  factory UnitOfMeasure.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnitOfMeasure()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnitOfMeasure',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: UnitOfMeasure.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'abbreviation')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnitOfMeasure clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnitOfMeasure copyWith(void Function(UnitOfMeasure) updates) =>
      super.copyWith((message) => updates(message as UnitOfMeasure))
          as UnitOfMeasure;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnitOfMeasure() / UnitOfMeasure.new instead')
  static UnitOfMeasure create() => UnitOfMeasure._();
  static $pb.GeneratedMessage $_createMessage() => UnitOfMeasure._();
  @$core.override
  UnitOfMeasure createEmptyInstance() => UnitOfMeasure._();
  @$core.pragma('dart2js:noInline')
  static UnitOfMeasure getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnitOfMeasure>(
          UnitOfMeasure.$_createMessage);
  static UnitOfMeasure? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get abbreviation => $_getSZ(1);
  @$pb.TagNumber(2)
  set abbreviation($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAbbreviation() => $_has(1);
  @$pb.TagNumber(2)
  void clearAbbreviation() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);
}

class Cargo extends $pb.GeneratedMessage {
  factory Cargo({
    $fixnum.Int64? id,
    $core.String? name,
    $core.String? description,
    $core.double? quantity,
    UnitOfMeasure? unitOfMeasure,
    $core.double? unitHeightM,
    $core.double? unitWidthM,
    $core.double? unitLengthM,
  }) {
    final result = Cargo._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (quantity != null) result.quantity = quantity;
    if (unitOfMeasure != null) result.unitOfMeasure = unitOfMeasure;
    if (unitHeightM != null) result.unitHeightM = unitHeightM;
    if (unitWidthM != null) result.unitWidthM = unitWidthM;
    if (unitLengthM != null) result.unitLengthM = unitLengthM;
    return result;
  }

  Cargo._();

  factory Cargo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Cargo()..mergeFromBuffer(data, registry);
  factory Cargo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Cargo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Cargo',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: Cargo.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aD(4, _omitFieldNames ? '' : 'quantity')
    ..aOM<UnitOfMeasure>(5, _omitFieldNames ? '' : 'unitOfMeasure',
        subBuilder: UnitOfMeasure.$_createMessage)
    ..aD(6, _omitFieldNames ? '' : 'unitHeightM')
    ..aD(7, _omitFieldNames ? '' : 'unitWidthM')
    ..aD(8, _omitFieldNames ? '' : 'unitLengthM')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Cargo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Cargo copyWith(void Function(Cargo) updates) =>
      super.copyWith((message) => updates(message as Cargo)) as Cargo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Cargo() / Cargo.new instead')
  static Cargo create() => Cargo._();
  static $pb.GeneratedMessage $_createMessage() => Cargo._();
  @$core.override
  Cargo createEmptyInstance() => Cargo._();
  @$core.pragma('dart2js:noInline')
  static Cargo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Cargo>(Cargo.$_createMessage);
  static Cargo? _defaultInstance;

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
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get quantity => $_getN(3);
  @$pb.TagNumber(4)
  set quantity($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasQuantity() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantity() => $_clearField(4);

  @$pb.TagNumber(5)
  UnitOfMeasure get unitOfMeasure => $_getN(4);
  @$pb.TagNumber(5)
  set unitOfMeasure(UnitOfMeasure value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUnitOfMeasure() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnitOfMeasure() => $_clearField(5);
  @$pb.TagNumber(5)
  UnitOfMeasure ensureUnitOfMeasure() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.double get unitHeightM => $_getN(5);
  @$pb.TagNumber(6)
  set unitHeightM($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnitHeightM() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnitHeightM() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get unitWidthM => $_getN(6);
  @$pb.TagNumber(7)
  set unitWidthM($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUnitWidthM() => $_has(6);
  @$pb.TagNumber(7)
  void clearUnitWidthM() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get unitLengthM => $_getN(7);
  @$pb.TagNumber(8)
  set unitLengthM($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUnitLengthM() => $_has(7);
  @$pb.TagNumber(8)
  void clearUnitLengthM() => $_clearField(8);
}

class CargoReference extends $pb.GeneratedMessage {
  factory CargoReference({
    $fixnum.Int64? id,
    $core.String? name,
  }) {
    final result = CargoReference._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    return result;
  }

  CargoReference._();

  factory CargoReference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoReference()..mergeFromBuffer(data, registry);
  factory CargoReference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoReference()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CargoReference',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: CargoReference.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoReference clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoReference copyWith(void Function(CargoReference) updates) =>
      super.copyWith((message) => updates(message as CargoReference))
          as CargoReference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CargoReference() / CargoReference.new instead')
  static CargoReference create() => CargoReference._();
  static $pb.GeneratedMessage $_createMessage() => CargoReference._();
  @$core.override
  CargoReference createEmptyInstance() => CargoReference._();
  @$core.pragma('dart2js:noInline')
  static CargoReference getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CargoReference>(
          CargoReference.$_createMessage);
  static CargoReference? _defaultInstance;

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
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
