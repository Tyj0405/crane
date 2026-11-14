// This is a generated file - do not edit.
//
// Generated from harbour/notification/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $6;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class UserNotificationServiceBase extends $pb.GeneratedService {
  $async.Future<$6.ListMyNotificationsResponse> listMyNotifications(
      $pb.ServerContext ctx, $6.ListMyNotificationsRequest request);
  $async.Future<$6.MarkNotificationReadResponse> markNotificationRead(
      $pb.ServerContext ctx, $6.MarkNotificationReadRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListMyNotifications':
        return $6.ListMyNotificationsRequest();
      case 'MarkNotificationRead':
        return $6.MarkNotificationReadRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListMyNotifications':
        return listMyNotifications(
            ctx, request as $6.ListMyNotificationsRequest);
      case 'MarkNotificationRead':
        return markNotificationRead(
            ctx, request as $6.MarkNotificationReadRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json =>
      UserNotificationServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => UserNotificationServiceBase$messageJson;
}

abstract class AdminNotificationServiceBase extends $pb.GeneratedService {
  $async.Future<$6.ListNotificationsResponse> listNotifications(
      $pb.ServerContext ctx, $6.ListNotificationsRequest request);
  $async.Future<$6.GetNotificationResponse> getNotification(
      $pb.ServerContext ctx, $6.GetNotificationRequest request);
  $async.Future<$6.CreateNotificationResponse> createNotification(
      $pb.ServerContext ctx, $6.CreateNotificationRequest request);
  $async.Future<$6.DispatchNotificationResponse> dispatchNotification(
      $pb.ServerContext ctx, $6.DispatchNotificationRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListNotifications':
        return $6.ListNotificationsRequest();
      case 'GetNotification':
        return $6.GetNotificationRequest();
      case 'CreateNotification':
        return $6.CreateNotificationRequest();
      case 'DispatchNotification':
        return $6.DispatchNotificationRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListNotifications':
        return listNotifications(ctx, request as $6.ListNotificationsRequest);
      case 'GetNotification':
        return getNotification(ctx, request as $6.GetNotificationRequest);
      case 'CreateNotification':
        return createNotification(ctx, request as $6.CreateNotificationRequest);
      case 'DispatchNotification':
        return dispatchNotification(
            ctx, request as $6.DispatchNotificationRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json =>
      AdminNotificationServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => AdminNotificationServiceBase$messageJson;
}
