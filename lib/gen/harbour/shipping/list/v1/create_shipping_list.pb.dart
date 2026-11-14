// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/create_shipping_list.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../../types/v1/file.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CreateShippingListInfo extends $pb.GeneratedMessage {
  factory CreateShippingListInfo({
    $fixnum.Int64? portId,
    $fixnum.Int64? companyId,
    $fixnum.Int64? shippingCompanyId,
    $core.String? remarks,
    $core.Iterable<AttachedShippingRoute>? routes,
    $core.Iterable<AttachedShippingListItem>? items,
  }) {
    final result = CreateShippingListInfo._();
    if (portId != null) result.portId = portId;
    if (companyId != null) result.companyId = companyId;
    if (shippingCompanyId != null) result.shippingCompanyId = shippingCompanyId;
    if (remarks != null) result.remarks = remarks;
    if (routes != null) result.routes.addAll(routes);
    if (items != null) result.items.addAll(items);
    return result;
  }

  CreateShippingListInfo._();

  factory CreateShippingListInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateShippingListInfo()..mergeFromBuffer(data, registry);
  factory CreateShippingListInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateShippingListInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateShippingListInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: CreateShippingListInfo.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'portId')
    ..aInt64(2, _omitFieldNames ? '' : 'companyId')
    ..aInt64(3, _omitFieldNames ? '' : 'shippingCompanyId')
    ..aOS(4, _omitFieldNames ? '' : 'remarks')
    ..pPM<AttachedShippingRoute>(5, _omitFieldNames ? '' : 'routes',
        subBuilder: AttachedShippingRoute.$_createMessage)
    ..pPM<AttachedShippingListItem>(6, _omitFieldNames ? '' : 'items',
        subBuilder: AttachedShippingListItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateShippingListInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateShippingListInfo copyWith(
          void Function(CreateShippingListInfo) updates) =>
      super.copyWith((message) => updates(message as CreateShippingListInfo))
          as CreateShippingListInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateShippingListInfo() / CreateShippingListInfo.new instead')
  static CreateShippingListInfo create() => CreateShippingListInfo._();
  static $pb.GeneratedMessage $_createMessage() => CreateShippingListInfo._();
  @$core.override
  CreateShippingListInfo createEmptyInstance() => CreateShippingListInfo._();
  @$core.pragma('dart2js:noInline')
  static CreateShippingListInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateShippingListInfo>(
          CreateShippingListInfo.$_createMessage);
  static CreateShippingListInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get portId => $_getI64(0);
  @$pb.TagNumber(1)
  set portId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPortId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPortId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get companyId => $_getI64(1);
  @$pb.TagNumber(2)
  set companyId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCompanyId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCompanyId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get shippingCompanyId => $_getI64(2);
  @$pb.TagNumber(3)
  set shippingCompanyId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShippingCompanyId() => $_has(2);
  @$pb.TagNumber(3)
  void clearShippingCompanyId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get remarks => $_getSZ(3);
  @$pb.TagNumber(4)
  set remarks($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRemarks() => $_has(3);
  @$pb.TagNumber(4)
  void clearRemarks() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<AttachedShippingRoute> get routes => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<AttachedShippingListItem> get items => $_getList(5);
}

class AttachedShippingRoute extends $pb.GeneratedMessage {
  factory AttachedShippingRoute({
    $core.int? orderNo,
    $fixnum.Int64? addressId,
    $core.String? callsign,
  }) {
    final result = AttachedShippingRoute._();
    if (orderNo != null) result.orderNo = orderNo;
    if (addressId != null) result.addressId = addressId;
    if (callsign != null) result.callsign = callsign;
    return result;
  }

  AttachedShippingRoute._();

  factory AttachedShippingRoute.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachedShippingRoute()..mergeFromBuffer(data, registry);
  factory AttachedShippingRoute.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachedShippingRoute()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachedShippingRoute',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: AttachedShippingRoute.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'orderNo')
    ..aInt64(2, _omitFieldNames ? '' : 'addressId')
    ..aOS(3, _omitFieldNames ? '' : 'callsign')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachedShippingRoute clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachedShippingRoute copyWith(
          void Function(AttachedShippingRoute) updates) =>
      super.copyWith((message) => updates(message as AttachedShippingRoute))
          as AttachedShippingRoute;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AttachedShippingRoute() / AttachedShippingRoute.new instead')
  static AttachedShippingRoute create() => AttachedShippingRoute._();
  static $pb.GeneratedMessage $_createMessage() => AttachedShippingRoute._();
  @$core.override
  AttachedShippingRoute createEmptyInstance() => AttachedShippingRoute._();
  @$core.pragma('dart2js:noInline')
  static AttachedShippingRoute getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachedShippingRoute>(
          AttachedShippingRoute.$_createMessage);
  static AttachedShippingRoute? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get orderNo => $_getIZ(0);
  @$pb.TagNumber(1)
  set orderNo($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOrderNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrderNo() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get addressId => $_getI64(1);
  @$pb.TagNumber(2)
  set addressId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAddressId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddressId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get callsign => $_getSZ(2);
  @$pb.TagNumber(3)
  set callsign($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCallsign() => $_has(2);
  @$pb.TagNumber(3)
  void clearCallsign() => $_clearField(3);
}

class AttachedShippingListItem extends $pb.GeneratedMessage {
  factory AttachedShippingListItem({
    $fixnum.Int64? cargoId,
    $core.String? remarks,
    $core.Iterable<$0.ImageEvidenceAttachment>? images,
  }) {
    final result = AttachedShippingListItem._();
    if (cargoId != null) result.cargoId = cargoId;
    if (remarks != null) result.remarks = remarks;
    if (images != null) result.images.addAll(images);
    return result;
  }

  AttachedShippingListItem._();

  factory AttachedShippingListItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachedShippingListItem()..mergeFromBuffer(data, registry);
  factory AttachedShippingListItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachedShippingListItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachedShippingListItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: AttachedShippingListItem.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'cargoId')
    ..aOS(2, _omitFieldNames ? '' : 'remarks')
    ..pPM<$0.ImageEvidenceAttachment>(3, _omitFieldNames ? '' : 'images',
        subBuilder: $0.ImageEvidenceAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachedShippingListItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachedShippingListItem copyWith(
          void Function(AttachedShippingListItem) updates) =>
      super.copyWith((message) => updates(message as AttachedShippingListItem))
          as AttachedShippingListItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AttachedShippingListItem() / AttachedShippingListItem.new instead')
  static AttachedShippingListItem create() => AttachedShippingListItem._();
  static $pb.GeneratedMessage $_createMessage() => AttachedShippingListItem._();
  @$core.override
  AttachedShippingListItem createEmptyInstance() =>
      AttachedShippingListItem._();
  @$core.pragma('dart2js:noInline')
  static AttachedShippingListItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachedShippingListItem>(
          AttachedShippingListItem.$_createMessage);
  static AttachedShippingListItem? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get cargoId => $_getI64(0);
  @$pb.TagNumber(1)
  set cargoId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCargoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCargoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get remarks => $_getSZ(1);
  @$pb.TagNumber(2)
  set remarks($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemarks() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemarks() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$0.ImageEvidenceAttachment> get images => $_getList(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
