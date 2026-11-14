//
//  Generated code. Do not modify.
//  source: harbour/notification/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbournotificationv1service;
import "service.connect.spec.dart" as specs;

/// UserNotificationService contains operations available to an authenticated
/// notification recipient.
extension type UserNotificationServiceClient (connect.Transport _transport) {
  /// Returns notifications dispatched to the authenticated user.
  Future<harbournotificationv1service.ListMyNotificationsResponse> listMyNotifications(
    harbournotificationv1service.ListMyNotificationsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.UserNotificationService.listMyNotifications,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Marks one of the authenticated user's notifications as read.
  Future<harbournotificationv1service.MarkNotificationReadResponse> markNotificationRead(
    harbournotificationv1service.MarkNotificationReadRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.UserNotificationService.markNotificationRead,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
/// AdminNotificationService contains notification management operations that
/// require administrator access.
extension type AdminNotificationServiceClient (connect.Transport _transport) {
  /// Returns notifications created for management purposes.
  Future<harbournotificationv1service.ListNotificationsResponse> listNotifications(
    harbournotificationv1service.ListNotificationsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AdminNotificationService.listNotifications,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Returns one notification and all of its dispatch records.
  Future<harbournotificationv1service.GetNotificationResponse> getNotification(
    harbournotificationv1service.GetNotificationRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AdminNotificationService.getNotification,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Creates a notification and dispatches it to the first group of recipients
  /// in one operation.
  Future<harbournotificationv1service.CreateNotificationResponse> createNotification(
    harbournotificationv1service.CreateNotificationRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AdminNotificationService.createNotification,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Dispatches an existing notification to additional users.
  Future<harbournotificationv1service.DispatchNotificationResponse> dispatchNotification(
    harbournotificationv1service.DispatchNotificationRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.AdminNotificationService.dispatchNotification,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
