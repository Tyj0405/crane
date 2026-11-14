// This is a generated file - do not edit.
//
// Generated from harbour/container/v1/create_container.proto.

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

class CreateContainer extends $pb.GeneratedMessage {
  factory CreateContainer({
    $core.String? cin,
    $fixnum.Int64? sizeId,
    $core.Iterable<$fixnum.Int64>? cargoIds,
  }) {
    final result = CreateContainer._();
    if (cin != null) result.cin = cin;
    if (sizeId != null) result.sizeId = sizeId;
    if (cargoIds != null) result.cargoIds.addAll(cargoIds);
    return result;
  }

  CreateContainer._();

  factory CreateContainer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateContainer()..mergeFromBuffer(data, registry);
  factory CreateContainer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateContainer()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateContainer',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: CreateContainer.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'cin')
    ..aInt64(2, _omitFieldNames ? '' : 'sizeId')
    ..p<$fixnum.Int64>(3, _omitFieldNames ? '' : 'cargoIds', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateContainer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateContainer copyWith(void Function(CreateContainer) updates) =>
      super.copyWith((message) => updates(message as CreateContainer))
          as CreateContainer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateContainer() / CreateContainer.new instead')
  static CreateContainer create() => CreateContainer._();
  static $pb.GeneratedMessage $_createMessage() => CreateContainer._();
  @$core.override
  CreateContainer createEmptyInstance() => CreateContainer._();
  @$core.pragma('dart2js:noInline')
  static CreateContainer getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateContainer>(
          CreateContainer.$_createMessage);
  static CreateContainer? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get cin => $_getSZ(0);
  @$pb.TagNumber(1)
  set cin($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCin() => $_has(0);
  @$pb.TagNumber(1)
  void clearCin() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get sizeId => $_getI64(1);
  @$pb.TagNumber(2)
  set sizeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSizeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSizeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get cargoIds => $_getList(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
