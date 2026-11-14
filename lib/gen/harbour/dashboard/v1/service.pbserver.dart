// This is a generated file - do not edit.
//
// Generated from harbour/dashboard/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $17;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class UserDashboardServiceBase extends $pb.GeneratedService {
  $async.Future<$17.GetOperationalOverviewResponse> getOperationalOverview(
      $pb.ServerContext ctx, $17.GetOperationalOverviewRequest request);
  $async.Future<$17.SetMyDashboardPreferenceResponse> setMyDashboardPreference(
      $pb.ServerContext ctx, $17.SetMyDashboardPreferenceRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'GetOperationalOverview':
        return $17.GetOperationalOverviewRequest();
      case 'SetMyDashboardPreference':
        return $17.SetMyDashboardPreferenceRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'GetOperationalOverview':
        return getOperationalOverview(
            ctx, request as $17.GetOperationalOverviewRequest);
      case 'SetMyDashboardPreference':
        return setMyDashboardPreference(
            ctx, request as $17.SetMyDashboardPreferenceRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json =>
      UserDashboardServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => UserDashboardServiceBase$messageJson;
}

abstract class DashboardServiceBase extends $pb.GeneratedService {
  $async.Future<$17.ListDashboardsResponse> listDashboards(
      $pb.ServerContext ctx, $17.ListDashboardsRequest request);
  $async.Future<$17.GetDashboardResponse> getDashboard(
      $pb.ServerContext ctx, $17.GetDashboardRequest request);
  $async.Future<$17.CreateDashboardResponse> createDashboard(
      $pb.ServerContext ctx, $17.CreateDashboardRequest request);
  $async.Future<$17.UpdateDashboardResponse> updateDashboard(
      $pb.ServerContext ctx, $17.UpdateDashboardRequest request);
  $async.Future<$17.SetPortDefaultDashboardPreferenceResponse>
      setPortDefaultDashboardPreference($pb.ServerContext ctx,
          $17.SetPortDefaultDashboardPreferenceRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListDashboards':
        return $17.ListDashboardsRequest();
      case 'GetDashboard':
        return $17.GetDashboardRequest();
      case 'CreateDashboard':
        return $17.CreateDashboardRequest();
      case 'UpdateDashboard':
        return $17.UpdateDashboardRequest();
      case 'SetPortDefaultDashboardPreference':
        return $17.SetPortDefaultDashboardPreferenceRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListDashboards':
        return listDashboards(ctx, request as $17.ListDashboardsRequest);
      case 'GetDashboard':
        return getDashboard(ctx, request as $17.GetDashboardRequest);
      case 'CreateDashboard':
        return createDashboard(ctx, request as $17.CreateDashboardRequest);
      case 'UpdateDashboard':
        return updateDashboard(ctx, request as $17.UpdateDashboardRequest);
      case 'SetPortDefaultDashboardPreference':
        return setPortDefaultDashboardPreference(
            ctx, request as $17.SetPortDefaultDashboardPreferenceRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => DashboardServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => DashboardServiceBase$messageJson;
}
