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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/notification.pb.dart' as $1;
import '../../types/v1/pagination.pb.dart' as $0;
import 'dispatch_notification.pb.dart' as $3;
import 'get_notification.pb.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListMyNotificationsRequest extends $pb.GeneratedMessage {
  factory ListMyNotificationsRequest({
    $core.bool? read,
    $core.bool? isImportant,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListMyNotificationsRequest._();
    if (read != null) result.read = read;
    if (isImportant != null) result.isImportant = isImportant;
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListMyNotificationsRequest._();

  factory ListMyNotificationsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNotificationsRequest()..mergeFromBuffer(data, registry);
  factory ListMyNotificationsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNotificationsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyNotificationsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: ListMyNotificationsRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'read')
    ..aOB(2, _omitFieldNames ? '' : 'isImportant')
    ..aOM<$0.PaginationRequest>(3, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNotificationsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNotificationsRequest copyWith(
          void Function(ListMyNotificationsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListMyNotificationsRequest))
          as ListMyNotificationsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMyNotificationsRequest() / ListMyNotificationsRequest.new instead')
  static ListMyNotificationsRequest create() => ListMyNotificationsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListMyNotificationsRequest._();
  @$core.override
  ListMyNotificationsRequest createEmptyInstance() =>
      ListMyNotificationsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListMyNotificationsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyNotificationsRequest>(
          ListMyNotificationsRequest.$_createMessage);
  static ListMyNotificationsRequest? _defaultInstance;

  /// When present, returns only read or only unread notifications.
  @$pb.TagNumber(1)
  $core.bool get read => $_getBF(0);
  @$pb.TagNumber(1)
  set read($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRead() => $_has(0);
  @$pb.TagNumber(1)
  void clearRead() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isImportant => $_getBF(1);
  @$pb.TagNumber(2)
  set isImportant($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsImportant() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsImportant() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.PaginationRequest get pagination => $_getN(2);
  @$pb.TagNumber(3)
  set pagination($0.PaginationRequest value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPagination() => $_has(2);
  @$pb.TagNumber(3)
  void clearPagination() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.PaginationRequest ensurePagination() => $_ensure(2);
}

class ListMyNotificationsResponse extends $pb.GeneratedMessage {
  factory ListMyNotificationsResponse({
    $core.Iterable<$1.UserNotification>? results,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListMyNotificationsResponse._();
    if (results != null) result.results.addAll(results);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListMyNotificationsResponse._();

  factory ListMyNotificationsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNotificationsResponse()..mergeFromBuffer(data, registry);
  factory ListMyNotificationsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyNotificationsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyNotificationsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: ListMyNotificationsResponse.$_createMessage)
    ..pPM<$1.UserNotification>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $1.UserNotification.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNotificationsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyNotificationsResponse copyWith(
          void Function(ListMyNotificationsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListMyNotificationsResponse))
          as ListMyNotificationsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMyNotificationsResponse() / ListMyNotificationsResponse.new instead')
  static ListMyNotificationsResponse create() =>
      ListMyNotificationsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListMyNotificationsResponse._();
  @$core.override
  ListMyNotificationsResponse createEmptyInstance() =>
      ListMyNotificationsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListMyNotificationsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyNotificationsResponse>(
          ListMyNotificationsResponse.$_createMessage);
  static ListMyNotificationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.UserNotification> get results => $_getList(0);

  @$pb.TagNumber(2)
  $0.PaginationResponse get pagination => $_getN(1);
  @$pb.TagNumber(2)
  set pagination($0.PaginationResponse value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPagination() => $_has(1);
  @$pb.TagNumber(2)
  void clearPagination() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.PaginationResponse ensurePagination() => $_ensure(1);
}

class MarkNotificationReadRequest extends $pb.GeneratedMessage {
  factory MarkNotificationReadRequest({
    $fixnum.Int64? notificationId,
  }) {
    final result = MarkNotificationReadRequest._();
    if (notificationId != null) result.notificationId = notificationId;
    return result;
  }

  MarkNotificationReadRequest._();

  factory MarkNotificationReadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkNotificationReadRequest()..mergeFromBuffer(data, registry);
  factory MarkNotificationReadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkNotificationReadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkNotificationReadRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: MarkNotificationReadRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'notificationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkNotificationReadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkNotificationReadRequest copyWith(
          void Function(MarkNotificationReadRequest) updates) =>
      super.copyWith(
              (message) => updates(message as MarkNotificationReadRequest))
          as MarkNotificationReadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarkNotificationReadRequest() / MarkNotificationReadRequest.new instead')
  static MarkNotificationReadRequest create() =>
      MarkNotificationReadRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      MarkNotificationReadRequest._();
  @$core.override
  MarkNotificationReadRequest createEmptyInstance() =>
      MarkNotificationReadRequest._();
  @$core.pragma('dart2js:noInline')
  static MarkNotificationReadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkNotificationReadRequest>(
          MarkNotificationReadRequest.$_createMessage);
  static MarkNotificationReadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get notificationId => $_getI64(0);
  @$pb.TagNumber(1)
  set notificationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationId() => $_clearField(1);
}

class MarkNotificationReadResponse extends $pb.GeneratedMessage {
  factory MarkNotificationReadResponse() => MarkNotificationReadResponse._();

  MarkNotificationReadResponse._();

  factory MarkNotificationReadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkNotificationReadResponse()..mergeFromBuffer(data, registry);
  factory MarkNotificationReadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkNotificationReadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkNotificationReadResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: MarkNotificationReadResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkNotificationReadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkNotificationReadResponse copyWith(
          void Function(MarkNotificationReadResponse) updates) =>
      super.copyWith(
              (message) => updates(message as MarkNotificationReadResponse))
          as MarkNotificationReadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarkNotificationReadResponse() / MarkNotificationReadResponse.new instead')
  static MarkNotificationReadResponse create() =>
      MarkNotificationReadResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      MarkNotificationReadResponse._();
  @$core.override
  MarkNotificationReadResponse createEmptyInstance() =>
      MarkNotificationReadResponse._();
  @$core.pragma('dart2js:noInline')
  static MarkNotificationReadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkNotificationReadResponse>(
          MarkNotificationReadResponse.$_createMessage);
  static MarkNotificationReadResponse? _defaultInstance;
}

class ListNotificationsRequest extends $pb.GeneratedMessage {
  factory ListNotificationsRequest({
    $core.String? query,
    $core.Iterable<$fixnum.Int64>? createdByUserId,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListNotificationsRequest._();
    if (query != null) result.query = query;
    if (createdByUserId != null) result.createdByUserId.addAll(createdByUserId);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListNotificationsRequest._();

  factory ListNotificationsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListNotificationsRequest()..mergeFromBuffer(data, registry);
  factory ListNotificationsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListNotificationsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListNotificationsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: ListNotificationsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..p<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'createdByUserId', $pb.PbFieldType.K6)
    ..aOM<$0.PaginationRequest>(3, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListNotificationsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListNotificationsRequest copyWith(
          void Function(ListNotificationsRequest) updates) =>
      super.copyWith((message) => updates(message as ListNotificationsRequest))
          as ListNotificationsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListNotificationsRequest() / ListNotificationsRequest.new instead')
  static ListNotificationsRequest create() => ListNotificationsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListNotificationsRequest._();
  @$core.override
  ListNotificationsRequest createEmptyInstance() =>
      ListNotificationsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListNotificationsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListNotificationsRequest>(
          ListNotificationsRequest.$_createMessage);
  static ListNotificationsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get createdByUserId => $_getList(1);

  @$pb.TagNumber(3)
  $0.PaginationRequest get pagination => $_getN(2);
  @$pb.TagNumber(3)
  set pagination($0.PaginationRequest value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPagination() => $_has(2);
  @$pb.TagNumber(3)
  void clearPagination() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.PaginationRequest ensurePagination() => $_ensure(2);
}

class ListNotificationsResponse extends $pb.GeneratedMessage {
  factory ListNotificationsResponse({
    $core.Iterable<$2.NotificationSummary>? notifications,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListNotificationsResponse._();
    if (notifications != null) result.notifications.addAll(notifications);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListNotificationsResponse._();

  factory ListNotificationsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListNotificationsResponse()..mergeFromBuffer(data, registry);
  factory ListNotificationsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListNotificationsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListNotificationsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: ListNotificationsResponse.$_createMessage)
    ..pPM<$2.NotificationSummary>(1, _omitFieldNames ? '' : 'notifications',
        subBuilder: $2.NotificationSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListNotificationsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListNotificationsResponse copyWith(
          void Function(ListNotificationsResponse) updates) =>
      super.copyWith((message) => updates(message as ListNotificationsResponse))
          as ListNotificationsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListNotificationsResponse() / ListNotificationsResponse.new instead')
  static ListNotificationsResponse create() => ListNotificationsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListNotificationsResponse._();
  @$core.override
  ListNotificationsResponse createEmptyInstance() =>
      ListNotificationsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListNotificationsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListNotificationsResponse>(
          ListNotificationsResponse.$_createMessage);
  static ListNotificationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$2.NotificationSummary> get notifications => $_getList(0);

  @$pb.TagNumber(2)
  $0.PaginationResponse get pagination => $_getN(1);
  @$pb.TagNumber(2)
  set pagination($0.PaginationResponse value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPagination() => $_has(1);
  @$pb.TagNumber(2)
  void clearPagination() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.PaginationResponse ensurePagination() => $_ensure(1);
}

class GetNotificationRequest extends $pb.GeneratedMessage {
  factory GetNotificationRequest({
    $fixnum.Int64? notificationId,
  }) {
    final result = GetNotificationRequest._();
    if (notificationId != null) result.notificationId = notificationId;
    return result;
  }

  GetNotificationRequest._();

  factory GetNotificationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNotificationRequest()..mergeFromBuffer(data, registry);
  factory GetNotificationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNotificationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNotificationRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: GetNotificationRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'notificationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNotificationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNotificationRequest copyWith(
          void Function(GetNotificationRequest) updates) =>
      super.copyWith((message) => updates(message as GetNotificationRequest))
          as GetNotificationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetNotificationRequest() / GetNotificationRequest.new instead')
  static GetNotificationRequest create() => GetNotificationRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetNotificationRequest._();
  @$core.override
  GetNotificationRequest createEmptyInstance() => GetNotificationRequest._();
  @$core.pragma('dart2js:noInline')
  static GetNotificationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetNotificationRequest>(
          GetNotificationRequest.$_createMessage);
  static GetNotificationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get notificationId => $_getI64(0);
  @$pb.TagNumber(1)
  set notificationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationId() => $_clearField(1);
}

class GetNotificationResponse extends $pb.GeneratedMessage {
  factory GetNotificationResponse({
    $2.NotificationDetails? details,
  }) {
    final result = GetNotificationResponse._();
    if (details != null) result.details = details;
    return result;
  }

  GetNotificationResponse._();

  factory GetNotificationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNotificationResponse()..mergeFromBuffer(data, registry);
  factory GetNotificationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNotificationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNotificationResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: GetNotificationResponse.$_createMessage)
    ..aOM<$2.NotificationDetails>(1, _omitFieldNames ? '' : 'details',
        subBuilder: $2.NotificationDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNotificationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNotificationResponse copyWith(
          void Function(GetNotificationResponse) updates) =>
      super.copyWith((message) => updates(message as GetNotificationResponse))
          as GetNotificationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetNotificationResponse() / GetNotificationResponse.new instead')
  static GetNotificationResponse create() => GetNotificationResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetNotificationResponse._();
  @$core.override
  GetNotificationResponse createEmptyInstance() => GetNotificationResponse._();
  @$core.pragma('dart2js:noInline')
  static GetNotificationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetNotificationResponse>(
          GetNotificationResponse.$_createMessage);
  static GetNotificationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $2.NotificationDetails get details => $_getN(0);
  @$pb.TagNumber(1)
  set details($2.NotificationDetails value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetails() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetails() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.NotificationDetails ensureDetails() => $_ensure(0);
}

class CreateNotificationRequest extends $pb.GeneratedMessage {
  factory CreateNotificationRequest({
    $core.String? title,
    $core.String? content,
    $core.Iterable<$3.NotificationRecipient>? recipients,
  }) {
    final result = CreateNotificationRequest._();
    if (title != null) result.title = title;
    if (content != null) result.content = content;
    if (recipients != null) result.recipients.addAll(recipients);
    return result;
  }

  CreateNotificationRequest._();

  factory CreateNotificationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateNotificationRequest()..mergeFromBuffer(data, registry);
  factory CreateNotificationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateNotificationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateNotificationRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: CreateNotificationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aOS(2, _omitFieldNames ? '' : 'content')
    ..pPM<$3.NotificationRecipient>(3, _omitFieldNames ? '' : 'recipients',
        subBuilder: $3.NotificationRecipient.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateNotificationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateNotificationRequest copyWith(
          void Function(CreateNotificationRequest) updates) =>
      super.copyWith((message) => updates(message as CreateNotificationRequest))
          as CreateNotificationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateNotificationRequest() / CreateNotificationRequest.new instead')
  static CreateNotificationRequest create() => CreateNotificationRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateNotificationRequest._();
  @$core.override
  CreateNotificationRequest createEmptyInstance() =>
      CreateNotificationRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateNotificationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateNotificationRequest>(
          CreateNotificationRequest.$_createMessage);
  static CreateNotificationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get content => $_getSZ(1);
  @$pb.TagNumber(2)
  set content($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);

  /// The first group of users who should receive the notification. The backend
  /// creates both the notification and these dispatch records transactionally.
  @$pb.TagNumber(3)
  $pb.PbList<$3.NotificationRecipient> get recipients => $_getList(2);
}

class CreateNotificationResponse extends $pb.GeneratedMessage {
  factory CreateNotificationResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = CreateNotificationResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  CreateNotificationResponse._();

  factory CreateNotificationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateNotificationResponse()..mergeFromBuffer(data, registry);
  factory CreateNotificationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateNotificationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateNotificationResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: CreateNotificationResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateNotificationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateNotificationResponse copyWith(
          void Function(CreateNotificationResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateNotificationResponse))
          as CreateNotificationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateNotificationResponse() / CreateNotificationResponse.new instead')
  static CreateNotificationResponse create() => CreateNotificationResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateNotificationResponse._();
  @$core.override
  CreateNotificationResponse createEmptyInstance() =>
      CreateNotificationResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateNotificationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateNotificationResponse>(
          CreateNotificationResponse.$_createMessage);
  static CreateNotificationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class DispatchNotificationRequest extends $pb.GeneratedMessage {
  factory DispatchNotificationRequest({
    $fixnum.Int64? notificationId,
    $core.Iterable<$3.NotificationRecipient>? recipients,
  }) {
    final result = DispatchNotificationRequest._();
    if (notificationId != null) result.notificationId = notificationId;
    if (recipients != null) result.recipients.addAll(recipients);
    return result;
  }

  DispatchNotificationRequest._();

  factory DispatchNotificationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DispatchNotificationRequest()..mergeFromBuffer(data, registry);
  factory DispatchNotificationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DispatchNotificationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DispatchNotificationRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: DispatchNotificationRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'notificationId')
    ..pPM<$3.NotificationRecipient>(2, _omitFieldNames ? '' : 'recipients',
        subBuilder: $3.NotificationRecipient.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DispatchNotificationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DispatchNotificationRequest copyWith(
          void Function(DispatchNotificationRequest) updates) =>
      super.copyWith(
              (message) => updates(message as DispatchNotificationRequest))
          as DispatchNotificationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DispatchNotificationRequest() / DispatchNotificationRequest.new instead')
  static DispatchNotificationRequest create() =>
      DispatchNotificationRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DispatchNotificationRequest._();
  @$core.override
  DispatchNotificationRequest createEmptyInstance() =>
      DispatchNotificationRequest._();
  @$core.pragma('dart2js:noInline')
  static DispatchNotificationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DispatchNotificationRequest>(
          DispatchNotificationRequest.$_createMessage);
  static DispatchNotificationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get notificationId => $_getI64(0);
  @$pb.TagNumber(1)
  set notificationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationId() => $_clearField(1);

  /// Additional recipients. A user who already received this notification must
  /// not be inserted again because the database uses a composite primary key.
  @$pb.TagNumber(2)
  $pb.PbList<$3.NotificationRecipient> get recipients => $_getList(1);
}

class DispatchNotificationResponse extends $pb.GeneratedMessage {
  factory DispatchNotificationResponse() => DispatchNotificationResponse._();

  DispatchNotificationResponse._();

  factory DispatchNotificationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DispatchNotificationResponse()..mergeFromBuffer(data, registry);
  factory DispatchNotificationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DispatchNotificationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DispatchNotificationResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: DispatchNotificationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DispatchNotificationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DispatchNotificationResponse copyWith(
          void Function(DispatchNotificationResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DispatchNotificationResponse))
          as DispatchNotificationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DispatchNotificationResponse() / DispatchNotificationResponse.new instead')
  static DispatchNotificationResponse create() =>
      DispatchNotificationResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DispatchNotificationResponse._();
  @$core.override
  DispatchNotificationResponse createEmptyInstance() =>
      DispatchNotificationResponse._();
  @$core.pragma('dart2js:noInline')
  static DispatchNotificationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DispatchNotificationResponse>(
          DispatchNotificationResponse.$_createMessage);
  static DispatchNotificationResponse? _defaultInstance;
}

/// UserNotificationService contains operations available to an authenticated
/// notification recipient.
class UserNotificationServiceApi {
  final $pb.RpcClient _client;

  UserNotificationServiceApi(this._client);

  /// Returns notifications dispatched to the authenticated user.
  $async.Future<ListMyNotificationsResponse> listMyNotifications(
          $pb.ClientContext? ctx, ListMyNotificationsRequest request) =>
      _client.invoke<ListMyNotificationsResponse>(
          ctx,
          'UserNotificationService',
          'ListMyNotifications',
          request,
          ListMyNotificationsResponse());

  /// Marks one of the authenticated user's notifications as read.
  $async.Future<MarkNotificationReadResponse> markNotificationRead(
          $pb.ClientContext? ctx, MarkNotificationReadRequest request) =>
      _client.invoke<MarkNotificationReadResponse>(
          ctx,
          'UserNotificationService',
          'MarkNotificationRead',
          request,
          MarkNotificationReadResponse());
}

/// AdminNotificationService contains notification management operations that
/// require administrator access.
class AdminNotificationServiceApi {
  final $pb.RpcClient _client;

  AdminNotificationServiceApi(this._client);

  /// Returns notifications created for management purposes.
  $async.Future<ListNotificationsResponse> listNotifications(
          $pb.ClientContext? ctx, ListNotificationsRequest request) =>
      _client.invoke<ListNotificationsResponse>(ctx, 'AdminNotificationService',
          'ListNotifications', request, ListNotificationsResponse());

  /// Returns one notification and all of its dispatch records.
  $async.Future<GetNotificationResponse> getNotification(
          $pb.ClientContext? ctx, GetNotificationRequest request) =>
      _client.invoke<GetNotificationResponse>(ctx, 'AdminNotificationService',
          'GetNotification', request, GetNotificationResponse());

  /// Creates a notification and dispatches it to the first group of recipients
  /// in one operation.
  $async.Future<CreateNotificationResponse> createNotification(
          $pb.ClientContext? ctx, CreateNotificationRequest request) =>
      _client.invoke<CreateNotificationResponse>(
          ctx,
          'AdminNotificationService',
          'CreateNotification',
          request,
          CreateNotificationResponse());

  /// Dispatches an existing notification to additional users.
  $async.Future<DispatchNotificationResponse> dispatchNotification(
          $pb.ClientContext? ctx, DispatchNotificationRequest request) =>
      _client.invoke<DispatchNotificationResponse>(
          ctx,
          'AdminNotificationService',
          'DispatchNotification',
          request,
          DispatchNotificationResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
