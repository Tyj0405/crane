// This is a generated file - do not edit.
//
// Generated from harbour/tenant/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $2;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class TenantServiceBase extends $pb.GeneratedService {
  $async.Future<$2.RegisterTenantResponse> registerTenant(
      $pb.ServerContext ctx, $2.RegisterTenantRequest request);
  $async.Future<$2.RequestTenantDeletionResponse> requestTenantDeletion(
      $pb.ServerContext ctx, $2.RequestTenantDeletionRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'RegisterTenant':
        return $2.RegisterTenantRequest();
      case 'RequestTenantDeletion':
        return $2.RequestTenantDeletionRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'RegisterTenant':
        return registerTenant(ctx, request as $2.RegisterTenantRequest);
      case 'RequestTenantDeletion':
        return requestTenantDeletion(
            ctx, request as $2.RequestTenantDeletionRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => TenantServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => TenantServiceBase$messageJson;
}
