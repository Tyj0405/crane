// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/vessel.proto.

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

class VesselReference extends $pb.GeneratedMessage {
  factory VesselReference({
    $fixnum.Int64? id,
    $core.String? name,
  }) {
    final result = VesselReference._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    return result;
  }

  VesselReference._();

  factory VesselReference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VesselReference()..mergeFromBuffer(data, registry);
  factory VesselReference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VesselReference()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VesselReference',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: VesselReference.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VesselReference clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VesselReference copyWith(void Function(VesselReference) updates) =>
      super.copyWith((message) => updates(message as VesselReference))
          as VesselReference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VesselReference() / VesselReference.new instead')
  static VesselReference create() => VesselReference._();
  static $pb.GeneratedMessage $_createMessage() => VesselReference._();
  @$core.override
  VesselReference createEmptyInstance() => VesselReference._();
  @$core.pragma('dart2js:noInline')
  static VesselReference getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VesselReference>(
          VesselReference.$_createMessage);
  static VesselReference? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
