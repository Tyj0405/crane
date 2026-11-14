// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/shipping.proto.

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
    as $3;

import 'address.pb.dart' as $0;
import 'cargo.pb.dart' as $4;
import 'company.pb.dart' as $2;
import 'file.pb.dart' as $5;
import 'location.pb.dart' as $1;
import 'shipping.pbenum.dart';
import 'vessel.pb.dart' as $6;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'shipping.pbenum.dart';

class ShippingRoute extends $pb.GeneratedMessage {
  factory ShippingRoute({
    $core.int? orderNo,
    $0.AddressReference? address,
    $core.String? callsign,
  }) {
    final result = ShippingRoute._();
    if (orderNo != null) result.orderNo = orderNo;
    if (address != null) result.address = address;
    if (callsign != null) result.callsign = callsign;
    return result;
  }

  ShippingRoute._();

  factory ShippingRoute.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingRoute()..mergeFromBuffer(data, registry);
  factory ShippingRoute.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingRoute()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingRoute',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ShippingRoute.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'orderNo')
    ..aOM<$0.AddressReference>(2, _omitFieldNames ? '' : 'address',
        subBuilder: $0.AddressReference.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'callsign')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingRoute clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingRoute copyWith(void Function(ShippingRoute) updates) =>
      super.copyWith((message) => updates(message as ShippingRoute))
          as ShippingRoute;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShippingRoute() / ShippingRoute.new instead')
  static ShippingRoute create() => ShippingRoute._();
  static $pb.GeneratedMessage $_createMessage() => ShippingRoute._();
  @$core.override
  ShippingRoute createEmptyInstance() => ShippingRoute._();
  @$core.pragma('dart2js:noInline')
  static ShippingRoute getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShippingRoute>(
          ShippingRoute.$_createMessage);
  static ShippingRoute? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get orderNo => $_getIZ(0);
  @$pb.TagNumber(1)
  set orderNo($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOrderNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrderNo() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.AddressReference get address => $_getN(1);
  @$pb.TagNumber(2)
  set address($0.AddressReference value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAddress() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddress() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.AddressReference ensureAddress() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get callsign => $_getSZ(2);
  @$pb.TagNumber(3)
  set callsign($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCallsign() => $_has(2);
  @$pb.TagNumber(3)
  void clearCallsign() => $_clearField(3);
}

class ShippingList extends $pb.GeneratedMessage {
  factory ShippingList({
    $fixnum.Int64? id,
    $1.LocationReference? port,
    $2.CompanyReference? company,
    $2.CompanyReference? shippingCompany,
    $core.String? remarks,
    $3.Timestamp? createdAt,
    $core.Iterable<ShippingRoute>? routes,
  }) {
    final result = ShippingList._();
    if (id != null) result.id = id;
    if (port != null) result.port = port;
    if (company != null) result.company = company;
    if (shippingCompany != null) result.shippingCompany = shippingCompany;
    if (remarks != null) result.remarks = remarks;
    if (createdAt != null) result.createdAt = createdAt;
    if (routes != null) result.routes.addAll(routes);
    return result;
  }

  ShippingList._();

  factory ShippingList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingList()..mergeFromBuffer(data, registry);
  factory ShippingList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingList',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ShippingList.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$1.LocationReference>(2, _omitFieldNames ? '' : 'port',
        subBuilder: $1.LocationReference.$_createMessage)
    ..aOM<$2.CompanyReference>(3, _omitFieldNames ? '' : 'company',
        subBuilder: $2.CompanyReference.$_createMessage)
    ..aOM<$2.CompanyReference>(4, _omitFieldNames ? '' : 'shippingCompany',
        subBuilder: $2.CompanyReference.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'remarks')
    ..aOM<$3.Timestamp>(6, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $3.Timestamp.$_createMessage)
    ..pPM<ShippingRoute>(7, _omitFieldNames ? '' : 'routes',
        subBuilder: ShippingRoute.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingList copyWith(void Function(ShippingList) updates) =>
      super.copyWith((message) => updates(message as ShippingList))
          as ShippingList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShippingList() / ShippingList.new instead')
  static ShippingList create() => ShippingList._();
  static $pb.GeneratedMessage $_createMessage() => ShippingList._();
  @$core.override
  ShippingList createEmptyInstance() => ShippingList._();
  @$core.pragma('dart2js:noInline')
  static ShippingList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShippingList>(
          ShippingList.$_createMessage);
  static ShippingList? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.LocationReference get port => $_getN(1);
  @$pb.TagNumber(2)
  set port($1.LocationReference value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPort() => $_has(1);
  @$pb.TagNumber(2)
  void clearPort() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.LocationReference ensurePort() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.CompanyReference get company => $_getN(2);
  @$pb.TagNumber(3)
  set company($2.CompanyReference value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCompany() => $_has(2);
  @$pb.TagNumber(3)
  void clearCompany() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.CompanyReference ensureCompany() => $_ensure(2);

  @$pb.TagNumber(4)
  $2.CompanyReference get shippingCompany => $_getN(3);
  @$pb.TagNumber(4)
  set shippingCompany($2.CompanyReference value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasShippingCompany() => $_has(3);
  @$pb.TagNumber(4)
  void clearShippingCompany() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.CompanyReference ensureShippingCompany() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get remarks => $_getSZ(4);
  @$pb.TagNumber(5)
  set remarks($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRemarks() => $_has(4);
  @$pb.TagNumber(5)
  void clearRemarks() => $_clearField(5);

  @$pb.TagNumber(6)
  $3.Timestamp get createdAt => $_getN(5);
  @$pb.TagNumber(6)
  set createdAt($3.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $3.Timestamp ensureCreatedAt() => $_ensure(5);

  @$pb.TagNumber(7)
  $pb.PbList<ShippingRoute> get routes => $_getList(6);
}

class ShippingListItem extends $pb.GeneratedMessage {
  factory ShippingListItem({
    $fixnum.Int64? id,
    $4.CargoReference? cargo,
    $core.String? remarks,
    $core.Iterable<$5.ImageEvidenceReference>? images,
  }) {
    final result = ShippingListItem._();
    if (id != null) result.id = id;
    if (cargo != null) result.cargo = cargo;
    if (remarks != null) result.remarks = remarks;
    if (images != null) result.images.addAll(images);
    return result;
  }

  ShippingListItem._();

  factory ShippingListItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingListItem()..mergeFromBuffer(data, registry);
  factory ShippingListItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingListItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingListItem',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ShippingListItem.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$4.CargoReference>(2, _omitFieldNames ? '' : 'cargo',
        subBuilder: $4.CargoReference.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'remarks')
    ..pPM<$5.ImageEvidenceReference>(4, _omitFieldNames ? '' : 'images',
        subBuilder: $5.ImageEvidenceReference.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingListItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingListItem copyWith(void Function(ShippingListItem) updates) =>
      super.copyWith((message) => updates(message as ShippingListItem))
          as ShippingListItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShippingListItem() / ShippingListItem.new instead')
  static ShippingListItem create() => ShippingListItem._();
  static $pb.GeneratedMessage $_createMessage() => ShippingListItem._();
  @$core.override
  ShippingListItem createEmptyInstance() => ShippingListItem._();
  @$core.pragma('dart2js:noInline')
  static ShippingListItem getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShippingListItem>(
          ShippingListItem.$_createMessage);
  static ShippingListItem? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $4.CargoReference get cargo => $_getN(1);
  @$pb.TagNumber(2)
  set cargo($4.CargoReference value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCargo() => $_has(1);
  @$pb.TagNumber(2)
  void clearCargo() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.CargoReference ensureCargo() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get remarks => $_getSZ(2);
  @$pb.TagNumber(3)
  set remarks($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemarks() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemarks() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$5.ImageEvidenceReference> get images => $_getList(3);
}

class ShippingMovement extends $pb.GeneratedMessage {
  factory ShippingMovement({
    $fixnum.Int64? id,
    ShippingMovementType? movementType,
    $fixnum.Int64? shippingLabelId,
    $6.VesselReference? vessel,
    $core.String? remarks,
    $3.Timestamp? createdAt,
  }) {
    final result = ShippingMovement._();
    if (id != null) result.id = id;
    if (movementType != null) result.movementType = movementType;
    if (shippingLabelId != null) result.shippingLabelId = shippingLabelId;
    if (vessel != null) result.vessel = vessel;
    if (remarks != null) result.remarks = remarks;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  ShippingMovement._();

  factory ShippingMovement.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovement()..mergeFromBuffer(data, registry);
  factory ShippingMovement.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovement()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingMovement',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ShippingMovement.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aE<ShippingMovementType>(2, _omitFieldNames ? '' : 'movementType',
        enumValues: ShippingMovementType.values)
    ..aInt64(3, _omitFieldNames ? '' : 'shippingLabelId')
    ..aOM<$6.VesselReference>(4, _omitFieldNames ? '' : 'vessel',
        subBuilder: $6.VesselReference.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'remarks')
    ..aOM<$3.Timestamp>(6, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $3.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovement clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovement copyWith(void Function(ShippingMovement) updates) =>
      super.copyWith((message) => updates(message as ShippingMovement))
          as ShippingMovement;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShippingMovement() / ShippingMovement.new instead')
  static ShippingMovement create() => ShippingMovement._();
  static $pb.GeneratedMessage $_createMessage() => ShippingMovement._();
  @$core.override
  ShippingMovement createEmptyInstance() => ShippingMovement._();
  @$core.pragma('dart2js:noInline')
  static ShippingMovement getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShippingMovement>(
          ShippingMovement.$_createMessage);
  static ShippingMovement? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  ShippingMovementType get movementType => $_getN(1);
  @$pb.TagNumber(2)
  set movementType(ShippingMovementType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMovementType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMovementType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get shippingLabelId => $_getI64(2);
  @$pb.TagNumber(3)
  set shippingLabelId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShippingLabelId() => $_has(2);
  @$pb.TagNumber(3)
  void clearShippingLabelId() => $_clearField(3);

  @$pb.TagNumber(4)
  $6.VesselReference get vessel => $_getN(3);
  @$pb.TagNumber(4)
  set vessel($6.VesselReference value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasVessel() => $_has(3);
  @$pb.TagNumber(4)
  void clearVessel() => $_clearField(4);
  @$pb.TagNumber(4)
  $6.VesselReference ensureVessel() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get remarks => $_getSZ(4);
  @$pb.TagNumber(5)
  set remarks($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRemarks() => $_has(4);
  @$pb.TagNumber(5)
  void clearRemarks() => $_clearField(5);

  @$pb.TagNumber(6)
  $3.Timestamp get createdAt => $_getN(5);
  @$pb.TagNumber(6)
  set createdAt($3.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $3.Timestamp ensureCreatedAt() => $_ensure(5);
}

class ShippingMovementItem extends $pb.GeneratedMessage {
  factory ShippingMovementItem({
    $fixnum.Int64? id,
    $4.CargoReference? cargo,
    $core.String? remarks,
    $core.Iterable<$5.ImageEvidenceReference>? images,
  }) {
    final result = ShippingMovementItem._();
    if (id != null) result.id = id;
    if (cargo != null) result.cargo = cargo;
    if (remarks != null) result.remarks = remarks;
    if (images != null) result.images.addAll(images);
    return result;
  }

  ShippingMovementItem._();

  factory ShippingMovementItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovementItem()..mergeFromBuffer(data, registry);
  factory ShippingMovementItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovementItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingMovementItem',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ShippingMovementItem.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$4.CargoReference>(2, _omitFieldNames ? '' : 'cargo',
        subBuilder: $4.CargoReference.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'remarks')
    ..pPM<$5.ImageEvidenceReference>(4, _omitFieldNames ? '' : 'images',
        subBuilder: $5.ImageEvidenceReference.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovementItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovementItem copyWith(void Function(ShippingMovementItem) updates) =>
      super.copyWith((message) => updates(message as ShippingMovementItem))
          as ShippingMovementItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ShippingMovementItem() / ShippingMovementItem.new instead')
  static ShippingMovementItem create() => ShippingMovementItem._();
  static $pb.GeneratedMessage $_createMessage() => ShippingMovementItem._();
  @$core.override
  ShippingMovementItem createEmptyInstance() => ShippingMovementItem._();
  @$core.pragma('dart2js:noInline')
  static ShippingMovementItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShippingMovementItem>(
          ShippingMovementItem.$_createMessage);
  static ShippingMovementItem? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $4.CargoReference get cargo => $_getN(1);
  @$pb.TagNumber(2)
  set cargo($4.CargoReference value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCargo() => $_has(1);
  @$pb.TagNumber(2)
  void clearCargo() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.CargoReference ensureCargo() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get remarks => $_getSZ(2);
  @$pb.TagNumber(3)
  set remarks($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRemarks() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemarks() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$5.ImageEvidenceReference> get images => $_getList(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
