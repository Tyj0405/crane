// This is a generated file - do not edit.
//
// Generated from harbour/notification/v1/dispatch_notification.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class NotificationRecipient extends $pb.GeneratedMessage {
  factory NotificationRecipient({
    $fixnum.Int64? userId,
    $core.bool? isImportant,
  }) {
    final result = NotificationRecipient._();
    if (userId != null) result.userId = userId;
    if (isImportant != null) result.isImportant = isImportant;
    return result;
  }

  NotificationRecipient._();

  factory NotificationRecipient.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationRecipient()..mergeFromBuffer(data, registry);
  factory NotificationRecipient.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationRecipient()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotificationRecipient',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.notification.v1'),
      createEmptyInstance: NotificationRecipient.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'userId')
    ..aOB(2, _omitFieldNames ? '' : 'isImportant')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationRecipient clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationRecipient copyWith(
          void Function(NotificationRecipient) updates) =>
      super.copyWith((message) => updates(message as NotificationRecipient))
          as NotificationRecipient;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NotificationRecipient() / NotificationRecipient.new instead')
  static NotificationRecipient create() => NotificationRecipient._();
  static $pb.GeneratedMessage $_createMessage() => NotificationRecipient._();
  @$core.override
  NotificationRecipient createEmptyInstance() => NotificationRecipient._();
  @$core.pragma('dart2js:noInline')
  static NotificationRecipient getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationRecipient>(
          NotificationRecipient.$_createMessage);
  static NotificationRecipient? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get userId => $_getI64(0);
  @$pb.TagNumber(1)
  set userId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isImportant => $_getBF(1);
  @$pb.TagNumber(2)
  set isImportant($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsImportant() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsImportant() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
