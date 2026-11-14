// This is a generated file - do not edit.
//
// Generated from harbour/shipping/movement/v1/process_shipping_movement.proto.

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

class AttachedShippingMovementItem extends $pb.GeneratedMessage {
  factory AttachedShippingMovementItem({
    $fixnum.Int64? cargoId,
    $core.String? remarks,
    $core.Iterable<$0.ImageEvidenceAttachment>? images,
  }) {
    final result = AttachedShippingMovementItem._();
    if (cargoId != null) result.cargoId = cargoId;
    if (remarks != null) result.remarks = remarks;
    if (images != null) result.images.addAll(images);
    return result;
  }

  AttachedShippingMovementItem._();

  factory AttachedShippingMovementItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachedShippingMovementItem()..mergeFromBuffer(data, registry);
  factory AttachedShippingMovementItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttachedShippingMovementItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachedShippingMovementItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: AttachedShippingMovementItem.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'cargoId')
    ..aOS(2, _omitFieldNames ? '' : 'remarks')
    ..pPM<$0.ImageEvidenceAttachment>(3, _omitFieldNames ? '' : 'images',
        subBuilder: $0.ImageEvidenceAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachedShippingMovementItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachedShippingMovementItem copyWith(
          void Function(AttachedShippingMovementItem) updates) =>
      super.copyWith(
              (message) => updates(message as AttachedShippingMovementItem))
          as AttachedShippingMovementItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AttachedShippingMovementItem() / AttachedShippingMovementItem.new instead')
  static AttachedShippingMovementItem create() =>
      AttachedShippingMovementItem._();
  static $pb.GeneratedMessage $_createMessage() =>
      AttachedShippingMovementItem._();
  @$core.override
  AttachedShippingMovementItem createEmptyInstance() =>
      AttachedShippingMovementItem._();
  @$core.pragma('dart2js:noInline')
  static AttachedShippingMovementItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachedShippingMovementItem>(
          AttachedShippingMovementItem.$_createMessage);
  static AttachedShippingMovementItem? _defaultInstance;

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
