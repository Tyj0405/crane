// This is a generated file - do not edit.
//
// Generated from harbour/cargo/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $14;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class CargoServiceBase extends $pb.GeneratedService {
  $async.Future<$14.ListCargosResponse> listCargos(
      $pb.ServerContext ctx, $14.ListCargosRequest request);
  $async.Future<$14.GetCargoResponse> getCargo(
      $pb.ServerContext ctx, $14.GetCargoRequest request);
  $async.Future<$14.CreateCargoResponse> createCargo(
      $pb.ServerContext ctx, $14.CreateCargoRequest request);
  $async.Future<$14.UpdateCargoResponse> updateCargo(
      $pb.ServerContext ctx, $14.UpdateCargoRequest request);
  $async.Future<$14.ListUnitOfMeasuresResponse> listUnitOfMeasures(
      $pb.ServerContext ctx, $14.ListUnitOfMeasuresRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListCargos':
        return $14.ListCargosRequest();
      case 'GetCargo':
        return $14.GetCargoRequest();
      case 'CreateCargo':
        return $14.CreateCargoRequest();
      case 'UpdateCargo':
        return $14.UpdateCargoRequest();
      case 'ListUnitOfMeasures':
        return $14.ListUnitOfMeasuresRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListCargos':
        return listCargos(ctx, request as $14.ListCargosRequest);
      case 'GetCargo':
        return getCargo(ctx, request as $14.GetCargoRequest);
      case 'CreateCargo':
        return createCargo(ctx, request as $14.CreateCargoRequest);
      case 'UpdateCargo':
        return updateCargo(ctx, request as $14.UpdateCargoRequest);
      case 'ListUnitOfMeasures':
        return listUnitOfMeasures(
            ctx, request as $14.ListUnitOfMeasuresRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => CargoServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => CargoServiceBase$messageJson;
}
