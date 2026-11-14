// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/cargo.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Derived from the newest onloading/unloading record. This is not a database
/// enum or a cargos table column.
class CargoMovementStage extends $pb.ProtobufEnum {
  static const CargoMovementStage CARGO_MOVEMENT_STAGE_UNSPECIFIED =
      CargoMovementStage._(
          0, _omitEnumNames ? '' : 'CARGO_MOVEMENT_STAGE_UNSPECIFIED');
  static const CargoMovementStage CARGO_MOVEMENT_STAGE_REGISTERED =
      CargoMovementStage._(
          1, _omitEnumNames ? '' : 'CARGO_MOVEMENT_STAGE_REGISTERED');
  static const CargoMovementStage CARGO_MOVEMENT_STAGE_ONLOADING =
      CargoMovementStage._(
          2, _omitEnumNames ? '' : 'CARGO_MOVEMENT_STAGE_ONLOADING');
  static const CargoMovementStage CARGO_MOVEMENT_STAGE_UNLOADING =
      CargoMovementStage._(
          3, _omitEnumNames ? '' : 'CARGO_MOVEMENT_STAGE_UNLOADING');

  static const $core.List<CargoMovementStage> values = <CargoMovementStage>[
    CARGO_MOVEMENT_STAGE_UNSPECIFIED,
    CARGO_MOVEMENT_STAGE_REGISTERED,
    CARGO_MOVEMENT_STAGE_ONLOADING,
    CARGO_MOVEMENT_STAGE_UNLOADING,
  ];

  static final $core.List<CargoMovementStage?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CargoMovementStage? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CargoMovementStage._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
