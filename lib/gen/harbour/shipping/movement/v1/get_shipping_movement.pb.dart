// This is a generated file - do not edit.
//
// Generated from harbour/shipping/movement/v1/get_shipping_movement.proto.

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

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ShippingMovementSummary extends $pb.GeneratedMessage {
  factory ShippingMovementSummary({
    $0.ShippingMovement? shippingMovement,
    $core.Iterable<$1.CargoReference>? items,
    $core.int? evidenceCount,
  }) {
    final result = ShippingMovementSummary._();
    if (shippingMovement != null) result.shippingMovement = shippingMovement;
    if (items != null) result.items.addAll(items);
    if (evidenceCount != null) result.evidenceCount = evidenceCount;
    return result;
  }

  ShippingMovementSummary._();

  factory ShippingMovementSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovementSummary()..mergeFromBuffer(data, registry);
  factory ShippingMovementSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovementSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingMovementSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: ShippingMovementSummary.$_createMessage)
    ..aOM<$0.ShippingMovement>(1, _omitFieldNames ? '' : 'shippingMovement',
        subBuilder: $0.ShippingMovement.$_createMessage)
    ..pPM<$1.CargoReference>(2, _omitFieldNames ? '' : 'items',
        subBuilder: $1.CargoReference.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'evidenceCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovementSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovementSummary copyWith(
          void Function(ShippingMovementSummary) updates) =>
      super.copyWith((message) => updates(message as ShippingMovementSummary))
          as ShippingMovementSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ShippingMovementSummary() / ShippingMovementSummary.new instead')
  static ShippingMovementSummary create() => ShippingMovementSummary._();
  static $pb.GeneratedMessage $_createMessage() => ShippingMovementSummary._();
  @$core.override
  ShippingMovementSummary createEmptyInstance() => ShippingMovementSummary._();
  @$core.pragma('dart2js:noInline')
  static ShippingMovementSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShippingMovementSummary>(
          ShippingMovementSummary.$_createMessage);
  static ShippingMovementSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.ShippingMovement get shippingMovement => $_getN(0);
  @$pb.TagNumber(1)
  set shippingMovement($0.ShippingMovement value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasShippingMovement() => $_has(0);
  @$pb.TagNumber(1)
  void clearShippingMovement() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ShippingMovement ensureShippingMovement() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$1.CargoReference> get items => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get evidenceCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set evidenceCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEvidenceCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearEvidenceCount() => $_clearField(3);
}

class ShippingMovementDetails extends $pb.GeneratedMessage {
  factory ShippingMovementDetails({
    $0.ShippingMovement? shippingMovement,
    $core.Iterable<$0.ShippingMovementItem>? items,
  }) {
    final result = ShippingMovementDetails._();
    if (shippingMovement != null) result.shippingMovement = shippingMovement;
    if (items != null) result.items.addAll(items);
    return result;
  }

  ShippingMovementDetails._();

  factory ShippingMovementDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovementDetails()..mergeFromBuffer(data, registry);
  factory ShippingMovementDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShippingMovementDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShippingMovementDetails',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: ShippingMovementDetails.$_createMessage)
    ..aOM<$0.ShippingMovement>(1, _omitFieldNames ? '' : 'shippingMovement',
        subBuilder: $0.ShippingMovement.$_createMessage)
    ..pPM<$0.ShippingMovementItem>(2, _omitFieldNames ? '' : 'items',
        subBuilder: $0.ShippingMovementItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovementDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShippingMovementDetails copyWith(
          void Function(ShippingMovementDetails) updates) =>
      super.copyWith((message) => updates(message as ShippingMovementDetails))
          as ShippingMovementDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ShippingMovementDetails() / ShippingMovementDetails.new instead')
  static ShippingMovementDetails create() => ShippingMovementDetails._();
  static $pb.GeneratedMessage $_createMessage() => ShippingMovementDetails._();
  @$core.override
  ShippingMovementDetails createEmptyInstance() => ShippingMovementDetails._();
  @$core.pragma('dart2js:noInline')
  static ShippingMovementDetails getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShippingMovementDetails>(
          ShippingMovementDetails.$_createMessage);
  static ShippingMovementDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.ShippingMovement get shippingMovement => $_getN(0);
  @$pb.TagNumber(1)
  set shippingMovement($0.ShippingMovement value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasShippingMovement() => $_has(0);
  @$pb.TagNumber(1)
  void clearShippingMovement() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ShippingMovement ensureShippingMovement() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.ShippingMovementItem> get items => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
