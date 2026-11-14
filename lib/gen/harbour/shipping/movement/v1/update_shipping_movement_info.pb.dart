// This is a generated file - do not edit.
//
// Generated from harbour/shipping/movement/v1/update_shipping_movement_info.proto.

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

class UpdateShippingMovementInfo extends $pb.GeneratedMessage {
  factory UpdateShippingMovementInfo({
    $fixnum.Int64? vesselId,
    $core.String? remarks,
  }) {
    final result = UpdateShippingMovementInfo._();
    if (vesselId != null) result.vesselId = vesselId;
    if (remarks != null) result.remarks = remarks;
    return result;
  }

  UpdateShippingMovementInfo._();

  factory UpdateShippingMovementInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementInfo()..mergeFromBuffer(data, registry);
  factory UpdateShippingMovementInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingMovementInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: UpdateShippingMovementInfo.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'vesselId')
    ..aOS(2, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementInfo copyWith(
          void Function(UpdateShippingMovementInfo) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateShippingMovementInfo))
          as UpdateShippingMovementInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingMovementInfo() / UpdateShippingMovementInfo.new instead')
  static UpdateShippingMovementInfo create() => UpdateShippingMovementInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingMovementInfo._();
  @$core.override
  UpdateShippingMovementInfo createEmptyInstance() =>
      UpdateShippingMovementInfo._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingMovementInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingMovementInfo>(
          UpdateShippingMovementInfo.$_createMessage);
  static UpdateShippingMovementInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get vesselId => $_getI64(0);
  @$pb.TagNumber(1)
  set vesselId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVesselId() => $_has(0);
  @$pb.TagNumber(1)
  void clearVesselId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get remarks => $_getSZ(1);
  @$pb.TagNumber(2)
  set remarks($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemarks() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemarks() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
