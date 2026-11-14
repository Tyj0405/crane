// This is a generated file - do not edit.
//
// Generated from harbour/shipping/common/v1/update_shipping_item.proto.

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

class UpdateShippingItem extends $pb.GeneratedMessage {
  factory UpdateShippingItem({
    $fixnum.Int64? cargoId,
    $core.String? remarks,
    $core.Iterable<$0.ImageEvidenceAttachment>? images,
  }) {
    final result = UpdateShippingItem._();
    if (cargoId != null) result.cargoId = cargoId;
    if (remarks != null) result.remarks = remarks;
    if (images != null) result.images.addAll(images);
    return result;
  }

  UpdateShippingItem._();

  factory UpdateShippingItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingItem()..mergeFromBuffer(data, registry);
  factory UpdateShippingItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.common.v1'),
      createEmptyInstance: UpdateShippingItem.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'cargoId')
    ..aOS(2, _omitFieldNames ? '' : 'remarks')
    ..pPM<$0.ImageEvidenceAttachment>(3, _omitFieldNames ? '' : 'images',
        subBuilder: $0.ImageEvidenceAttachment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingItem copyWith(void Function(UpdateShippingItem) updates) =>
      super.copyWith((message) => updates(message as UpdateShippingItem))
          as UpdateShippingItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateShippingItem() / UpdateShippingItem.new instead')
  static UpdateShippingItem create() => UpdateShippingItem._();
  static $pb.GeneratedMessage $_createMessage() => UpdateShippingItem._();
  @$core.override
  UpdateShippingItem createEmptyInstance() => UpdateShippingItem._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingItem>(
          UpdateShippingItem.$_createMessage);
  static UpdateShippingItem? _defaultInstance;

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
