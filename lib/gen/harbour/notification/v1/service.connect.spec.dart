//
//  Generated code. Do not modify.
//  source: harbour/notification/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbournotificationv1service;

/// UserNotificationService contains operations available to an authenticated
/// notification recipient.
abstract final class UserNotificationService {
  /// Fully-qualified name of the UserNotificationService service.
  static const name = 'harbour.notification.v1.UserNotificationService';

  /// Returns notifications dispatched to the authenticated user.
  static const listMyNotifications = connect.Spec(
    '/$name/ListMyNotifications',
    connect.StreamType.unary,
    harbournotificationv1service.ListMyNotificationsRequest.new,
    harbournotificationv1service.ListMyNotificationsResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Marks one of the authenticated user's notifications as read.
  static const markNotificationRead = connect.Spec(
    '/$name/MarkNotificationRead',
    connect.StreamType.unary,
    harbournotificationv1service.MarkNotificationReadRequest.new,
    harbournotificationv1service.MarkNotificationReadResponse.new,
  );
}
/// AdminNotificationService contains notification management operations that
/// require administrator access.
abstract final class AdminNotificationService {
  /// Fully-qualified name of the AdminNotificationService service.
  static const name = 'harbour.notification.v1.AdminNotificationService';

  /// Returns notifications created for management purposes.
  static const listNotifications = connect.Spec(
    '/$name/ListNotifications',
    connect.StreamType.unary,
    harbournotificationv1service.ListNotificationsRequest.new,
    harbournotificationv1service.ListNotificationsResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Returns one notification and all of its dispatch records.
  static const getNotification = connect.Spec(
    '/$name/GetNotification',
    connect.StreamType.unary,
    harbournotificationv1service.GetNotificationRequest.new,
    harbournotificationv1service.GetNotificationResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Creates a notification and dispatches it to the first group of recipients
  /// in one operation.
  static const createNotification = connect.Spec(
    '/$name/CreateNotification',
    connect.StreamType.unary,
    harbournotificationv1service.CreateNotificationRequest.new,
    harbournotificationv1service.CreateNotificationResponse.new,
  );

  /// Dispatches an existing notification to additional users.
  static const dispatchNotification = connect.Spec(
    '/$name/DispatchNotification',
    connect.StreamType.unary,
    harbournotificationv1service.DispatchNotificationRequest.new,
    harbournotificationv1service.DispatchNotificationResponse.new,
  );
}
