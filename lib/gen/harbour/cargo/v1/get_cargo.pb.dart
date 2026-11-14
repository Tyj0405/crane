// This is a generated file - do not edit.
//
// Generated from harbour/cargo/v1/get_cargo.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../shipping/list/v1/get_shipping_list.pb.dart' as $4;
import '../../shipping/movement/v1/get_shipping_movement.pb.dart' as $3;
import '../../types/v1/cargo.pb.dart' as $0;
import '../../types/v1/company.pb.dart' as $1;
import '../../types/v1/container.pb.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CargoSummary extends $pb.GeneratedMessage {
  factory CargoSummary({
    $0.Cargo? cargo,
    $core.Iterable<$1.CompanyReference>? companies,
    $core.Iterable<$2.CargoContainer>? containers,
    $0.CargoMovementStage? latestStage,
    $3.ShippingMovementSummary? latestMovement,
  }) {
    final result = CargoSummary._();
    if (cargo != null) result.cargo = cargo;
    if (companies != null) result.companies.addAll(companies);
    if (containers != null) result.containers.addAll(containers);
    if (latestStage != null) result.latestStage = latestStage;
    if (latestMovement != null) result.latestMovement = latestMovement;
    return result;
  }

  CargoSummary._();

  factory CargoSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoSummary()..mergeFromBuffer(data, registry);
  factory CargoSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CargoSummary',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: CargoSummary.$_createMessage)
    ..aOM<$0.Cargo>(1, _omitFieldNames ? '' : 'cargo',
        subBuilder: $0.Cargo.$_createMessage)
    ..pPM<$1.CompanyReference>(2, _omitFieldNames ? '' : 'companies',
        subBuilder: $1.CompanyReference.$_createMessage)
    ..pPM<$2.CargoContainer>(3, _omitFieldNames ? '' : 'containers',
        subBuilder: $2.CargoContainer.$_createMessage)
    ..aE<$0.CargoMovementStage>(4, _omitFieldNames ? '' : 'latestStage',
        enumValues: $0.CargoMovementStage.values)
    ..aOM<$3.ShippingMovementSummary>(
        5, _omitFieldNames ? '' : 'latestMovement',
        subBuilder: $3.ShippingMovementSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoSummary copyWith(void Function(CargoSummary) updates) =>
      super.copyWith((message) => updates(message as CargoSummary))
          as CargoSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CargoSummary() / CargoSummary.new instead')
  static CargoSummary create() => CargoSummary._();
  static $pb.GeneratedMessage $_createMessage() => CargoSummary._();
  @$core.override
  CargoSummary createEmptyInstance() => CargoSummary._();
  @$core.pragma('dart2js:noInline')
  static CargoSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CargoSummary>(
          CargoSummary.$_createMessage);
  static CargoSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Cargo get cargo => $_getN(0);
  @$pb.TagNumber(1)
  set cargo($0.Cargo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCargo() => $_has(0);
  @$pb.TagNumber(1)
  void clearCargo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Cargo ensureCargo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$1.CompanyReference> get companies => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$2.CargoContainer> get containers => $_getList(2);

  @$pb.TagNumber(4)
  $0.CargoMovementStage get latestStage => $_getN(3);
  @$pb.TagNumber(4)
  set latestStage($0.CargoMovementStage value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLatestStage() => $_has(3);
  @$pb.TagNumber(4)
  void clearLatestStage() => $_clearField(4);

  @$pb.TagNumber(5)
  $3.ShippingMovementSummary get latestMovement => $_getN(4);
  @$pb.TagNumber(5)
  set latestMovement($3.ShippingMovementSummary value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestMovement() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestMovement() => $_clearField(5);
  @$pb.TagNumber(5)
  $3.ShippingMovementSummary ensureLatestMovement() => $_ensure(4);
}

class CargoDetails extends $pb.GeneratedMessage {
  factory CargoDetails({
    $0.Cargo? cargo,
    $core.Iterable<$2.CargoContainer>? containers,
    $4.ShippingListSummary? shippingList,
    $core.Iterable<$3.ShippingMovementSummary>? shippingMovements,
  }) {
    final result = CargoDetails._();
    if (cargo != null) result.cargo = cargo;
    if (containers != null) result.containers.addAll(containers);
    if (shippingList != null) result.shippingList = shippingList;
    if (shippingMovements != null)
      result.shippingMovements.addAll(shippingMovements);
    return result;
  }

  CargoDetails._();

  factory CargoDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoDetails()..mergeFromBuffer(data, registry);
  factory CargoDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CargoDetails',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: CargoDetails.$_createMessage)
    ..aOM<$0.Cargo>(1, _omitFieldNames ? '' : 'cargo',
        subBuilder: $0.Cargo.$_createMessage)
    ..pPM<$2.CargoContainer>(2, _omitFieldNames ? '' : 'containers',
        subBuilder: $2.CargoContainer.$_createMessage)
    ..aOM<$4.ShippingListSummary>(3, _omitFieldNames ? '' : 'shippingList',
        subBuilder: $4.ShippingListSummary.$_createMessage)
    ..pPM<$3.ShippingMovementSummary>(
        4, _omitFieldNames ? '' : 'shippingMovements',
        subBuilder: $3.ShippingMovementSummary.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoDetails copyWith(void Function(CargoDetails) updates) =>
      super.copyWith((message) => updates(message as CargoDetails))
          as CargoDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CargoDetails() / CargoDetails.new instead')
  static CargoDetails create() => CargoDetails._();
  static $pb.GeneratedMessage $_createMessage() => CargoDetails._();
  @$core.override
  CargoDetails createEmptyInstance() => CargoDetails._();
  @$core.pragma('dart2js:noInline')
  static CargoDetails getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CargoDetails>(
          CargoDetails.$_createMessage);
  static CargoDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Cargo get cargo => $_getN(0);
  @$pb.TagNumber(1)
  set cargo($0.Cargo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCargo() => $_has(0);
  @$pb.TagNumber(1)
  void clearCargo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Cargo ensureCargo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$2.CargoContainer> get containers => $_getList(1);

  @$pb.TagNumber(3)
  $4.ShippingListSummary get shippingList => $_getN(2);
  @$pb.TagNumber(3)
  set shippingList($4.ShippingListSummary value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasShippingList() => $_has(2);
  @$pb.TagNumber(3)
  void clearShippingList() => $_clearField(3);
  @$pb.TagNumber(3)
  $4.ShippingListSummary ensureShippingList() => $_ensure(2);

  @$pb.TagNumber(4)
  $pb.PbList<$3.ShippingMovementSummary> get shippingMovements => $_getList(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
