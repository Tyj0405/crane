// This is a generated file - do not edit.
//
// Generated from harbour/container/v1/get_container.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../cargo/v1/get_cargo.pb.dart' as $2;
import '../../types/v1/cargo.pb.dart' as $1;
import '../../types/v1/container.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CargoContainerSummary extends $pb.GeneratedMessage {
  factory CargoContainerSummary({
    $0.CargoContainer? info,
    $core.Iterable<$1.CargoReference>? cargos,
  }) {
    final result = CargoContainerSummary._();
    if (info != null) result.info = info;
    if (cargos != null) result.cargos.addAll(cargos);
    return result;
  }

  CargoContainerSummary._();

  factory CargoContainerSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoContainerSummary()..mergeFromBuffer(data, registry);
  factory CargoContainerSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoContainerSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CargoContainerSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: CargoContainerSummary.$_createMessage)
    ..aOM<$0.CargoContainer>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.CargoContainer.$_createMessage)
    ..pPM<$1.CargoReference>(2, _omitFieldNames ? '' : 'cargos',
        subBuilder: $1.CargoReference.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoContainerSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoContainerSummary copyWith(
          void Function(CargoContainerSummary) updates) =>
      super.copyWith((message) => updates(message as CargoContainerSummary))
          as CargoContainerSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CargoContainerSummary() / CargoContainerSummary.new instead')
  static CargoContainerSummary create() => CargoContainerSummary._();
  static $pb.GeneratedMessage $_createMessage() => CargoContainerSummary._();
  @$core.override
  CargoContainerSummary createEmptyInstance() => CargoContainerSummary._();
  @$core.pragma('dart2js:noInline')
  static CargoContainerSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CargoContainerSummary>(
          CargoContainerSummary.$_createMessage);
  static CargoContainerSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.CargoContainer get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.CargoContainer value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.CargoContainer ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$1.CargoReference> get cargos => $_getList(1);
}

class CargoContainerDetails extends $pb.GeneratedMessage {
  factory CargoContainerDetails({
    $0.CargoContainer? info,
    $core.Iterable<$2.CargoDetails>? cargos,
  }) {
    final result = CargoContainerDetails._();
    if (info != null) result.info = info;
    if (cargos != null) result.cargos.addAll(cargos);
    return result;
  }

  CargoContainerDetails._();

  factory CargoContainerDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoContainerDetails()..mergeFromBuffer(data, registry);
  factory CargoContainerDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CargoContainerDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CargoContainerDetails',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: CargoContainerDetails.$_createMessage)
    ..aOM<$0.CargoContainer>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $0.CargoContainer.$_createMessage)
    ..pPM<$2.CargoDetails>(2, _omitFieldNames ? '' : 'cargos',
        subBuilder: $2.CargoDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoContainerDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CargoContainerDetails copyWith(
          void Function(CargoContainerDetails) updates) =>
      super.copyWith((message) => updates(message as CargoContainerDetails))
          as CargoContainerDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CargoContainerDetails() / CargoContainerDetails.new instead')
  static CargoContainerDetails create() => CargoContainerDetails._();
  static $pb.GeneratedMessage $_createMessage() => CargoContainerDetails._();
  @$core.override
  CargoContainerDetails createEmptyInstance() => CargoContainerDetails._();
  @$core.pragma('dart2js:noInline')
  static CargoContainerDetails getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CargoContainerDetails>(
          CargoContainerDetails.$_createMessage);
  static CargoContainerDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.CargoContainer get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($0.CargoContainer value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.CargoContainer ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$2.CargoDetails> get cargos => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
