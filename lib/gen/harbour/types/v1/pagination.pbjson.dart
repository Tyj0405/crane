// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/pagination.proto.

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

@$core.Deprecated('Use paginationRequestDescriptor instead')
const PaginationRequest$json = {
  '1': 'PaginationRequest',
  '2': [
    {'1': 'page', '3': 1, '4': 1, '5': 13, '8': {}, '10': 'page'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 13, '8': {}, '10': 'pageSize'},
  ],
};

/// Descriptor for `PaginationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paginationRequestDescriptor = $convert.base64Decode(
    'ChFQYWdpbmF0aW9uUmVxdWVzdBIbCgRwYWdlGAEgASgNQge6SAQqAiAAUgRwYWdlEicKCXBhZ2'
    'Vfc2l6ZRgCIAEoDUIKukgHKgUYyAEgAFIIcGFnZVNpemU=');

@$core.Deprecated('Use paginationResponseDescriptor instead')
const PaginationResponse$json = {
  '1': 'PaginationResponse',
  '2': [
    {
      '1': 'number_of_results',
      '3': 1,
      '4': 1,
      '5': 13,
      '10': 'numberOfResults'
    },
    {'1': 'current_page', '3': 2, '4': 1, '5': 13, '10': 'currentPage'},
    {'1': 'total_page', '3': 3, '4': 1, '5': 13, '10': 'totalPage'},
    {'1': 'total_count', '3': 4, '4': 1, '5': 13, '10': 'totalCount'},
  ],
};

/// Descriptor for `PaginationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paginationResponseDescriptor = $convert.base64Decode(
    'ChJQYWdpbmF0aW9uUmVzcG9uc2USKgoRbnVtYmVyX29mX3Jlc3VsdHMYASABKA1SD251bWJlck'
    '9mUmVzdWx0cxIhCgxjdXJyZW50X3BhZ2UYAiABKA1SC2N1cnJlbnRQYWdlEh0KCnRvdGFsX3Bh'
    'Z2UYAyABKA1SCXRvdGFsUGFnZRIfCgt0b3RhbF9jb3VudBgEIAEoDVIKdG90YWxDb3VudA==');
