// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/get_shipping_list.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../../types/v1/cargo.pb.dart' as $1;
import '../../../types/v1/shipping.pb.dart' as $0;
import '../../movement/v1/get_shipping_movement.pb.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ShippingListSummary extends $pb.GeneratedMessage {
  factory ShippingListSummary({
    $0.ShippingList? info,
    $core.Iterable<$1.CargoReference>? cargos,
    $core.int? evidenceCount,
  }) {
    final result = ShippingListSummary._();
    if (info != null) result.info = info;
    if (cargos != null) result.cargos.addAll(cargos);
    if (evidenceCount != null) result.evidenceCount = evidenceCount;
    return result;
  }

  ShippingListSummary._();

  factory ShippingListSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingListSummary()..mergeFromBuffer(data, registry);
  factory ShippingListSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingListSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingListSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: ShippingListSummary.$_createMessage)
    ..aOM<$0.ShippingList>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.ShippingList.$_createMessage)
    ..pPM<$1.CargoReference>(2, _omitFieldNames ? '' : 'cargos',
        subBuilder: $1.CargoReference.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'evidenceCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingListSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingListSummary copyWith(void Function(ShippingListSummary) updates) =>
      super.copyWith((message) => updates(message as ShippingListSummary))
          as ShippingListSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ShippingListSummary() / ShippingListSummary.new instead')
  static ShippingListSummary create() => ShippingListSummary._();
  static $pb.GeneratedMessage $_createMessage() => ShippingListSummary._();
  @$core.override
  ShippingListSummary createEmptyInstance() => ShippingListSummary._();
  @$core.pragma('dart2js:noInline')
  static ShippingListSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShippingListSummary>(
          ShippingListSummary.$_createMessage);
  static ShippingListSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.ShippingList get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.ShippingList value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ShippingList ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$1.CargoReference> get cargos => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get evidenceCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set evidenceCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEvidenceCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearEvidenceCount() => $_clearField(3);
}

class ShippingListDetails extends $pb.GeneratedMessage {
  factory ShippingListDetails({
    $0.ShippingList? info,
    $core.Iterable<$0.ShippingListItem>? items,
    $core.Iterable<$2.ShippingMovementDetails>? movements,
  }) {
    final result = ShippingListDetails._();
    if (info != null) result.info = info;
    if (items != null) result.items.addAll(items);
    if (movements != null) result.movements.addAll(movements);
    return result;
  }

  ShippingListDetails._();

  factory ShippingListDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingListDetails()..mergeFromBuffer(data, registry);
  factory ShippingListDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingListDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingListDetails',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: ShippingListDetails.$_createMessage)
    ..aOM<$0.ShippingList>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.ShippingList.$_createMessage)
    ..pPM<$0.ShippingListItem>(2, _omitFieldNames ? '' : 'items',
        subBuilder: $0.ShippingListItem.$_createMessage)
    ..pPM<$2.ShippingMovementDetails>(3, _omitFieldNames ? '' : 'movements',
        subBuilder: $2.ShippingMovementDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingListDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingListDetails copyWith(void Function(ShippingListDetails) updates) =>
      super.copyWith((message) => updates(message as ShippingListDetails))
          as ShippingListDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ShippingListDetails() / ShippingListDetails.new instead')
  static ShippingListDetails create() => ShippingListDetails._();
  static $pb.GeneratedMessage $_createMessage() => ShippingListDetails._();
  @$core.override
  ShippingListDetails createEmptyInstance() => ShippingListDetails._();
  @$core.pragma('dart2js:noInline')
  static ShippingListDetails getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShippingListDetails>(
          ShippingListDetails.$_createMessage);
  static ShippingListDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.ShippingList get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.ShippingList value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ShippingList ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.ShippingListItem> get items => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$2.ShippingMovementDetails> get movements => $_getList(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
