// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/update_shipping_list_info.proto.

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

class UpdateShippingListInfo extends $pb.GeneratedMessage {
  factory UpdateShippingListInfo({
    $fixnum.Int64? portId,
    $fixnum.Int64? companyId,
    $fixnum.Int64? shippingCompanyId,
    $core.String? remarks,
  }) {
    final result = UpdateShippingListInfo._();
    if (portId != null) result.portId = portId;
    if (companyId != null) result.companyId = companyId;
    if (shippingCompanyId != null) result.shippingCompanyId = shippingCompanyId;
    if (remarks != null) result.remarks = remarks;
    return result;
  }

  UpdateShippingListInfo._();

  factory UpdateShippingListInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListInfo()..mergeFromBuffer(data, registry);
  factory UpdateShippingListInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingListInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: UpdateShippingListInfo.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'portId')
    ..aInt64(2, _omitFieldNames ? '' : 'companyId')
    ..aInt64(3, _omitFieldNames ? '' : 'shippingCompanyId')
    ..aOS(4, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListInfo copyWith(
          void Function(UpdateShippingListInfo) updates) =>
      super.copyWith((message) => updates(message as UpdateShippingListInfo))
          as UpdateShippingListInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingListInfo() / UpdateShippingListInfo.new instead')
  static UpdateShippingListInfo create() => UpdateShippingListInfo._();
  static $pb.GeneratedMessage $_createMessage() => UpdateShippingListInfo._();
  @$core.override
  UpdateShippingListInfo createEmptyInstance() => UpdateShippingListInfo._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingListInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingListInfo>(
          UpdateShippingListInfo.$_createMessage);
  static UpdateShippingListInfo? _defaultInstance;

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
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
