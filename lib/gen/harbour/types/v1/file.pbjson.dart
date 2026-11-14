// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/file.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use imageEvidenceAttachmentDescriptor instead')
const ImageEvidenceAttachment$json = {
  '1': 'ImageEvidenceAttachment',
  '2': [
    {'1': 'file_id', '3': 1, '4': 1, '5': 3, '8': {}, '10': 'fileId'},
    {
      '1': 'remarks',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `ImageEvidenceAttachment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List imageEvidenceAttachmentDescriptor =
    $convert.base64Decode(
        'ChdJbWFnZUV2aWRlbmNlQXR0YWNobWVudBIgCgdmaWxlX2lkGAEgASgDQge6SAQiAiAAUgZmaW'
        'xlSWQSHQoHcmVtYXJrcxgCIAEoCUgAUgdyZW1hcmtziAEBQgoKCF9yZW1hcmtz');

@$core.Deprecated('Use fileReferenceDescriptor instead')
const FileReference$json = {
  '1': 'FileReference',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'filename', '3': 2, '4': 1, '5': 9, '10': 'filename'},
    {'1': 'url', '3': 3, '4': 1, '5': 9, '10': 'url'},
    {'1': 'mimetype', '3': 4, '4': 1, '5': 9, '10': 'mimetype'},
    {'1': 'size_kb', '3': 5, '4': 1, '5': 5, '10': 'sizeKb'},
  ],
};

/// Descriptor for `FileReference`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fileReferenceDescriptor = $convert.base64Decode(
    'Cg1GaWxlUmVmZXJlbmNlEg4KAmlkGAEgASgDUgJpZBIaCghmaWxlbmFtZRgCIAEoCVIIZmlsZW'
    '5hbWUSEAoDdXJsGAMgASgJUgN1cmwSGgoIbWltZXR5cGUYBCABKAlSCG1pbWV0eXBlEhcKB3Np'
    'emVfa2IYBSABKAVSBnNpemVLYg==');

@$core.Deprecated('Use imageEvidenceReferenceDescriptor instead')
const ImageEvidenceReference$json = {
  '1': 'ImageEvidenceReference',
  '2': [
    {
      '1': 'file',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.FileReference',
      '10': 'file'
    },
    {
      '1': 'remarks',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `ImageEvidenceReference`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List imageEvidenceReferenceDescriptor = $convert.base64Decode(
    'ChZJbWFnZUV2aWRlbmNlUmVmZXJlbmNlEjMKBGZpbGUYASABKAsyHy5oYXJib3VyLnR5cGVzLn'
    'YxLkZpbGVSZWZlcmVuY2VSBGZpbGUSHQoHcmVtYXJrcxgCIAEoCUgAUgdyZW1hcmtziAEBQgoK'
    'CF9yZW1hcmtz');
