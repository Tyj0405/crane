// This is a generated file - do not edit.
//
// Generated from harbour/container/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $15;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class ContainerServiceBase extends $pb.GeneratedService {
  $async.Future<$15.ListContainersResponse> listContainers(
      $pb.ServerContext ctx, $15.ListContainersRequest request);
  $async.Future<$15.GetContainerResponse> getContainer(
      $pb.ServerContext ctx, $15.GetContainerRequest request);
  $async.Future<$15.CreateContainerResponse> createContainer(
      $pb.ServerContext ctx, $15.CreateContainerRequest request);
  $async.Future<$15.UpdateContainerResponse> updateContainer(
      $pb.ServerContext ctx, $15.UpdateContainerRequest request);
  $async.Future<$15.ListContainerSizesResponse> listContainerSizes(
      $pb.ServerContext ctx, $15.ListContainerSizesRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListContainers':
        return $15.ListContainersRequest();
      case 'GetContainer':
        return $15.GetContainerRequest();
      case 'CreateContainer':
        return $15.CreateContainerRequest();
      case 'UpdateContainer':
        return $15.UpdateContainerRequest();
      case 'ListContainerSizes':
        return $15.ListContainerSizesRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListContainers':
        return listContainers(ctx, request as $15.ListContainersRequest);
      case 'GetContainer':
        return getContainer(ctx, request as $15.GetContainerRequest);
      case 'CreateContainer':
        return createContainer(ctx, request as $15.CreateContainerRequest);
      case 'UpdateContainer':
        return updateContainer(ctx, request as $15.UpdateContainerRequest);
      case 'ListContainerSizes':
        return listContainerSizes(
            ctx, request as $15.ListContainerSizesRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => ContainerServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => ContainerServiceBase$messageJson;
}
