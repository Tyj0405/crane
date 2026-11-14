// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/address.proto.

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

class AddressReference extends $pb.GeneratedMessage {
  factory AddressReference({
    $fixnum.Int64? id,
    $core.String? formattedAddress,
  }) {
    final result = AddressReference._();
    if (id != null) result.id = id;
    if (formattedAddress != null) result.formattedAddress = formattedAddress;
    return result;
  }

  AddressReference._();

  factory AddressReference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddressReference()..mergeFromBuffer(data, registry);
  factory AddressReference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddressReference()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddressReference',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: AddressReference.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'formattedAddress')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddressReference clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddressReference copyWith(void Function(AddressReference) updates) =>
      super.copyWith((message) => updates(message as AddressReference))
          as AddressReference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddressReference() / AddressReference.new instead')
  static AddressReference create() => AddressReference._();
  static $pb.GeneratedMessage $_createMessage() => AddressReference._();
  @$core.override
  AddressReference createEmptyInstance() => AddressReference._();
  @$core.pragma('dart2js:noInline')
  static AddressReference getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddressReference>(
          AddressReference.$_createMessage);
  static AddressReference? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get formattedAddress => $_getSZ(1);
  @$pb.TagNumber(2)
  set formattedAddress($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFormattedAddress() => $_has(1);
  @$pb.TagNumber(2)
  void clearFormattedAddress() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
