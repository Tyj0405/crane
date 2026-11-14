// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/notification.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $1;

import 'user.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Notification extends $pb.GeneratedMessage {
  factory Notification({
    $fixnum.Int64? id,
    $core.String? title,
    $core.String? content,
    $0.UserReference? createdBy,
    $1.Timestamp? createdAt,
  }) {
    final result = Notification._();
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (content != null) result.content = content;
    if (createdBy != null) result.createdBy = createdBy;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  Notification._();

  factory Notification.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromBuffer(data, registry);
  factory Notification.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Notification',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: Notification.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'content')
    ..aOM<$0.UserReference>(4, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.UserReference.$_createMessage)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification copyWith(void Function(Notification) updates) =>
      super.copyWith((message) => updates(message as Notification))
          as Notification;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Notification() / Notification.new instead')
  static Notification create() => Notification._();
  static $pb.GeneratedMessage $_createMessage() => Notification._();
  @$core.override
  Notification createEmptyInstance() => Notification._();
  @$core.pragma('dart2js:noInline')
  static Notification getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Notification>(
          Notification.$_createMessage);
  static Notification? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get content => $_getSZ(2);
  @$pb.TagNumber(3)
  set content($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearContent() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.UserReference get createdBy => $_getN(3);
  @$pb.TagNumber(4)
  set createdBy($0.UserReference value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedBy() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedBy() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.UserReference ensureCreatedBy() => $_ensure(3);

  @$pb.TagNumber(5)
  $1.Timestamp get createdAt => $_getN(4);
  @$pb.TagNumber(5)
  set createdAt($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureCreatedAt() => $_ensure(4);
}

class NotificationDispatch extends $pb.GeneratedMessage {
  factory NotificationDispatch({
    $0.UserReference? user,
    $core.bool? isImportant,
    $1.Timestamp? sentAt,
    $1.Timestamp? readAt,
  }) {
    final result = NotificationDispatch._();
    if (user != null) result.user = user;
    if (isImportant != null) result.isImportant = isImportant;
    if (sentAt != null) result.sentAt = sentAt;
    if (readAt != null) result.readAt = readAt;
    return result;
  }

  NotificationDispatch._();

  factory NotificationDispatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationDispatch()..mergeFromBuffer(data, registry);
  factory NotificationDispatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationDispatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotificationDispatch',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: NotificationDispatch.$_createMessage)
    ..aOM<$0.UserReference>(1, _omitFieldNames ? '' : 'user',
        subBuilder: $0.UserReference.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'isImportant')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'sentAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'readAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationDispatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationDispatch copyWith(void Function(NotificationDispatch) updates) =>
      super.copyWith((message) => updates(message as NotificationDispatch))
          as NotificationDispatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NotificationDispatch() / NotificationDispatch.new instead')
  static NotificationDispatch create() => NotificationDispatch._();
  static $pb.GeneratedMessage $_createMessage() => NotificationDispatch._();
  @$core.override
  NotificationDispatch createEmptyInstance() => NotificationDispatch._();
  @$core.pragma('dart2js:noInline')
  static NotificationDispatch getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationDispatch>(
          NotificationDispatch.$_createMessage);
  static NotificationDispatch? _defaultInstance;

  @$pb.TagNumber(1)
  $0.UserReference get user => $_getN(0);
  @$pb.TagNumber(1)
  set user($0.UserReference value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasUser() => $_has(0);
  @$pb.TagNumber(1)
  void clearUser() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.UserReference ensureUser() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get isImportant => $_getBF(1);
  @$pb.TagNumber(2)
  set isImportant($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsImportant() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsImportant() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Timestamp get sentAt => $_getN(2);
  @$pb.TagNumber(3)
  set sentAt($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSentAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearSentAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureSentAt() => $_ensure(2);

  @$pb.TagNumber(4)
  $1.Timestamp get readAt => $_getN(3);
  @$pb.TagNumber(4)
  set readAt($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasReadAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearReadAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureReadAt() => $_ensure(3);
}

class UserNotification extends $pb.GeneratedMessage {
  factory UserNotification({
    Notification? notification,
    $core.bool? isImportant,
    $1.Timestamp? sentAt,
    $1.Timestamp? readAt,
  }) {
    final result = UserNotification._();
    if (notification != null) result.notification = notification;
    if (isImportant != null) result.isImportant = isImportant;
    if (sentAt != null) result.sentAt = sentAt;
    if (readAt != null) result.readAt = readAt;
    return result;
  }

  UserNotification._();

  factory UserNotification.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserNotification()..mergeFromBuffer(data, registry);
  factory UserNotification.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserNotification()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserNotification',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: UserNotification.$_createMessage)
    ..aOM<Notification>(1, _omitFieldNames ? '' : 'notification',
        subBuilder: Notification.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'isImportant')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'sentAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'readAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserNotification clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserNotification copyWith(void Function(UserNotification) updates) =>
      super.copyWith((message) => updates(message as UserNotification))
          as UserNotification;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UserNotification() / UserNotification.new instead')
  static UserNotification create() => UserNotification._();
  static $pb.GeneratedMessage $_createMessage() => UserNotification._();
  @$core.override
  UserNotification createEmptyInstance() => UserNotification._();
  @$core.pragma('dart2js:noInline')
  static UserNotification getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserNotification>(
          UserNotification.$_createMessage);
  static UserNotification? _defaultInstance;

  @$pb.TagNumber(1)
  Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification(Notification value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => $_clearField(1);
  @$pb.TagNumber(1)
  Notification ensureNotification() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get isImportant => $_getBF(1);
  @$pb.TagNumber(2)
  set isImportant($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsImportant() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsImportant() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Timestamp get sentAt => $_getN(2);
  @$pb.TagNumber(3)
  set sentAt($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSentAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearSentAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureSentAt() => $_ensure(2);

  @$pb.TagNumber(4)
  $1.Timestamp get readAt => $_getN(3);
  @$pb.TagNumber(4)
  set readAt($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasReadAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearReadAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureReadAt() => $_ensure(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
