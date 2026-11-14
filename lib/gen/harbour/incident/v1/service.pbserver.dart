// This is a generated file - do not edit.
//
// Generated from harbour/incident/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $11;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class IncidentServiceBase extends $pb.GeneratedService {
  $async.Future<$11.ListIncidentsResponse> listIncidents(
      $pb.ServerContext ctx, $11.ListIncidentsRequest request);
  $async.Future<$11.GetIncidentResponse> getIncident(
      $pb.ServerContext ctx, $11.GetIncidentRequest request);
  $async.Future<$11.CreateIncidentResponse> createIncident(
      $pb.ServerContext ctx, $11.CreateIncidentRequest request);
  $async.Future<$11.UpdateIncidentResponse> updateIncident(
      $pb.ServerContext ctx, $11.UpdateIncidentRequest request);
  $async.Future<$11.DeleteIncidentResponse> deleteIncident(
      $pb.ServerContext ctx, $11.DeleteIncidentRequest request);
  $async.Future<$11.AppendIncidentLogResponse> appendIncidentLog(
      $pb.ServerContext ctx, $11.AppendIncidentLogRequest request);
  $async.Future<$11.UpdateIncidentLogResponse> updateIncidentLog(
      $pb.ServerContext ctx, $11.UpdateIncidentLogRequest request);
  $async.Future<$11.RemoveIncidentLogResponse> removeIncidentLog(
      $pb.ServerContext ctx, $11.RemoveIncidentLogRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListIncidents':
        return $11.ListIncidentsRequest();
      case 'GetIncident':
        return $11.GetIncidentRequest();
      case 'CreateIncident':
        return $11.CreateIncidentRequest();
      case 'UpdateIncident':
        return $11.UpdateIncidentRequest();
      case 'DeleteIncident':
        return $11.DeleteIncidentRequest();
      case 'AppendIncidentLog':
        return $11.AppendIncidentLogRequest();
      case 'UpdateIncidentLog':
        return $11.UpdateIncidentLogRequest();
      case 'RemoveIncidentLog':
        return $11.RemoveIncidentLogRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListIncidents':
        return listIncidents(ctx, request as $11.ListIncidentsRequest);
      case 'GetIncident':
        return getIncident(ctx, request as $11.GetIncidentRequest);
      case 'CreateIncident':
        return createIncident(ctx, request as $11.CreateIncidentRequest);
      case 'UpdateIncident':
        return updateIncident(ctx, request as $11.UpdateIncidentRequest);
      case 'DeleteIncident':
        return deleteIncident(ctx, request as $11.DeleteIncidentRequest);
      case 'AppendIncidentLog':
        return appendIncidentLog(ctx, request as $11.AppendIncidentLogRequest);
      case 'UpdateIncidentLog':
        return updateIncidentLog(ctx, request as $11.UpdateIncidentLogRequest);
      case 'RemoveIncidentLog':
        return removeIncidentLog(ctx, request as $11.RemoveIncidentLogRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => IncidentServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => IncidentServiceBase$messageJson;
}
