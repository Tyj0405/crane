// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/shipping.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class ShippingMovementType extends $pb.ProtobufEnum {
  static const ShippingMovementType SHIPPING_MOVEMENT_TYPE_UNSPECIFIED =
      ShippingMovementType._(
          0, _omitEnumNames ? '' : 'SHIPPING_MOVEMENT_TYPE_UNSPECIFIED');
  static const ShippingMovementType SHIPPING_MOVEMENT_TYPE_ONLOADING =
      ShippingMovementType._(
          1, _omitEnumNames ? '' : 'SHIPPING_MOVEMENT_TYPE_ONLOADING');
  static const ShippingMovementType SHIPPING_MOVEMENT_TYPE_UNLOADING =
      ShippingMovementType._(
          2, _omitEnumNames ? '' : 'SHIPPING_MOVEMENT_TYPE_UNLOADING');

  static const $core.List<ShippingMovementType> values = <ShippingMovementType>[
    SHIPPING_MOVEMENT_TYPE_UNSPECIFIED,
    SHIPPING_MOVEMENT_TYPE_ONLOADING,
    SHIPPING_MOVEMENT_TYPE_UNLOADING,
  ];

  static final $core.List<ShippingMovementType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ShippingMovementType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ShippingMovementType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
