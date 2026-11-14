// This is a generated file - do not edit.
//
// Generated from harbour/notification/v1/get_notification.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/notification.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class NotificationSummary extends $pb.GeneratedMessage {
  factory NotificationSummary({
    $0.Notification? notification,
    $core.int? recipientCount,
    $core.int? readCount,
  }) {
    final result = NotificationSummary._();
    if (notification != null) result.notification = notification;
    if (recipientCount != null) result.recipientCount = recipientCount;
    if (readCount != null) result.readCount = readCount;
    return result;
  }

  NotificationSummary._();

  factory NotificationSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationSummary()..mergeFromBuffer(data, registry);
  factory NotificationSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotificationSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: NotificationSummary.$_createMessage)
    ..aOM<$0.Notification>(1, _omitFieldNames ? '' : 'notification',
        subBuilder: $0.Notification.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'recipientCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'readCount', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationSummary copyWith(void Function(NotificationSummary) updates) =>
      super.copyWith((message) => updates(message as NotificationSummary))
          as NotificationSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use NotificationSummary() / NotificationSummary.new instead')
  static NotificationSummary create() => NotificationSummary._();
  static $pb.GeneratedMessage $_createMessage() => NotificationSummary._();
  @$core.override
  NotificationSummary createEmptyInstance() => NotificationSummary._();
  @$core.pragma('dart2js:noInline')
  static NotificationSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationSummary>(
          NotificationSummary.$_createMessage);
  static NotificationSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification($0.Notification value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Notification ensureNotification() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get recipientCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set recipientCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRecipientCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecipientCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get readCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set readCount($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReadCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearReadCount() => $_clearField(3);
}

class NotificationDetails extends $pb.GeneratedMessage {
  factory NotificationDetails({
    $0.Notification? notification,
    $core.Iterable<$0.NotificationDispatch>? dispatches,
  }) {
    final result = NotificationDetails._();
    if (notification != null) result.notification = notification;
    if (dispatches != null) result.dispatches.addAll(dispatches);
    return result;
  }

  NotificationDetails._();

  factory NotificationDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationDetails()..mergeFromBuffer(data, registry);
  factory NotificationDetails.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotificationDetails',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: NotificationDetails.$_createMessage)
    ..aOM<$0.Notification>(1, _omitFieldNames ? '' : 'notification',
        subBuilder: $0.Notification.$_createMessage)
    ..pPM<$0.NotificationDispatch>(2, _omitFieldNames ? '' : 'dispatches',
        subBuilder: $0.NotificationDispatch.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationDetails copyWith(void Function(NotificationDetails) updates) =>
      super.copyWith((message) => updates(message as NotificationDetails))
          as NotificationDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use NotificationDetails() / NotificationDetails.new instead')
  static NotificationDetails create() => NotificationDetails._();
  static $pb.GeneratedMessage $_createMessage() => NotificationDetails._();
  @$core.override
  NotificationDetails createEmptyInstance() => NotificationDetails._();
  @$core.pragma('dart2js:noInline')
  static NotificationDetails getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationDetails>(
          NotificationDetails.$_createMessage);
  static NotificationDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification($0.Notification value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Notification ensureNotification() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.NotificationDispatch> get dispatches => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
