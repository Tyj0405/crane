// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/file.proto.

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

class ImageEvidenceAttachment extends $pb.GeneratedMessage {
  factory ImageEvidenceAttachment({
    $fixnum.Int64? fileId,
    $core.String? remarks,
  }) {
    final result = ImageEvidenceAttachment._();
    if (fileId != null) result.fileId = fileId;
    if (remarks != null) result.remarks = remarks;
    return result;
  }

  ImageEvidenceAttachment._();

  factory ImageEvidenceAttachment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImageEvidenceAttachment()..mergeFromBuffer(data, registry);
  factory ImageEvidenceAttachment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImageEvidenceAttachment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImageEvidenceAttachment',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ImageEvidenceAttachment.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'fileId')
    ..aOS(2, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImageEvidenceAttachment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImageEvidenceAttachment copyWith(
          void Function(ImageEvidenceAttachment) updates) =>
      super.copyWith((message) => updates(message as ImageEvidenceAttachment))
          as ImageEvidenceAttachment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ImageEvidenceAttachment() / ImageEvidenceAttachment.new instead')
  static ImageEvidenceAttachment create() => ImageEvidenceAttachment._();
  static $pb.GeneratedMessage $_createMessage() => ImageEvidenceAttachment._();
  @$core.override
  ImageEvidenceAttachment createEmptyInstance() => ImageEvidenceAttachment._();
  @$core.pragma('dart2js:noInline')
  static ImageEvidenceAttachment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImageEvidenceAttachment>(
          ImageEvidenceAttachment.$_createMessage);
  static ImageEvidenceAttachment? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get fileId => $_getI64(0);
  @$pb.TagNumber(1)
  set fileId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFileId() => $_has(0);
  @$pb.TagNumber(1)
  void clearFileId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get remarks => $_getSZ(1);
  @$pb.TagNumber(2)
  set remarks($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemarks() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemarks() => $_clearField(2);
}

class FileReference extends $pb.GeneratedMessage {
  factory FileReference({
    $fixnum.Int64? id,
    $core.String? filename,
    $core.String? url,
    $core.String? mimetype,
    $core.int? sizeKb,
  }) {
    final result = FileReference._();
    if (id != null) result.id = id;
    if (filename != null) result.filename = filename;
    if (url != null) result.url = url;
    if (mimetype != null) result.mimetype = mimetype;
    if (sizeKb != null) result.sizeKb = sizeKb;
    return result;
  }

  FileReference._();

  factory FileReference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FileReference()..mergeFromBuffer(data, registry);
  factory FileReference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FileReference()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FileReference',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: FileReference.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'filename')
    ..aOS(3, _omitFieldNames ? '' : 'url')
    ..aOS(4, _omitFieldNames ? '' : 'mimetype')
    ..aI(5, _omitFieldNames ? '' : 'sizeKb')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FileReference clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FileReference copyWith(void Function(FileReference) updates) =>
      super.copyWith((message) => updates(message as FileReference))
          as FileReference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FileReference() / FileReference.new instead')
  static FileReference create() => FileReference._();
  static $pb.GeneratedMessage $_createMessage() => FileReference._();
  @$core.override
  FileReference createEmptyInstance() => FileReference._();
  @$core.pragma('dart2js:noInline')
  static FileReference getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FileReference>(
          FileReference.$_createMessage);
  static FileReference? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get filename => $_getSZ(1);
  @$pb.TagNumber(2)
  set filename($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFilename() => $_has(1);
  @$pb.TagNumber(2)
  void clearFilename() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get url => $_getSZ(2);
  @$pb.TagNumber(3)
  set url($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get mimetype => $_getSZ(3);
  @$pb.TagNumber(4)
  set mimetype($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMimetype() => $_has(3);
  @$pb.TagNumber(4)
  void clearMimetype() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get sizeKb => $_getIZ(4);
  @$pb.TagNumber(5)
  set sizeKb($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSizeKb() => $_has(4);
  @$pb.TagNumber(5)
  void clearSizeKb() => $_clearField(5);
}

class ImageEvidenceReference extends $pb.GeneratedMessage {
  factory ImageEvidenceReference({
    FileReference? file,
    $core.String? remarks,
  }) {
    final result = ImageEvidenceReference._();
    if (file != null) result.file = file;
    if (remarks != null) result.remarks = remarks;
    return result;
  }

  ImageEvidenceReference._();

  factory ImageEvidenceReference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImageEvidenceReference()..mergeFromBuffer(data, registry);
  factory ImageEvidenceReference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImageEvidenceReference()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImageEvidenceReference',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.types.v1'),
      createEmptyInstance: ImageEvidenceReference.$_createMessage)
    ..aOM<FileReference>(1, _omitFieldNames ? '' : 'file',
        subBuilder: FileReference.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImageEvidenceReference clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImageEvidenceReference copyWith(
          void Function(ImageEvidenceReference) updates) =>
      super.copyWith((message) => updates(message as ImageEvidenceReference))
          as ImageEvidenceReference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ImageEvidenceReference() / ImageEvidenceReference.new instead')
  static ImageEvidenceReference create() => ImageEvidenceReference._();
  static $pb.GeneratedMessage $_createMessage() => ImageEvidenceReference._();
  @$core.override
  ImageEvidenceReference createEmptyInstance() => ImageEvidenceReference._();
  @$core.pragma('dart2js:noInline')
  static ImageEvidenceReference getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImageEvidenceReference>(
          ImageEvidenceReference.$_createMessage);
  static ImageEvidenceReference? _defaultInstance;

  @$pb.TagNumber(1)
  FileReference get file => $_getN(0);
  @$pb.TagNumber(1)
  set file(FileReference value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFile() => $_has(0);
  @$pb.TagNumber(1)
  void clearFile() => $_clearField(1);
  @$pb.TagNumber(1)
  FileReference ensureFile() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get remarks => $_getSZ(1);
  @$pb.TagNumber(2)
  set remarks($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemarks() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemarks() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
