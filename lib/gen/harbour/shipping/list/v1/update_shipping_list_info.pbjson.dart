// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/update_shipping_list_info.proto.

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

@$core.Deprecated('Use updateShippingListInfoDescriptor instead')
const UpdateShippingListInfo$json = {
  '1': 'UpdateShippingListInfo',
  '2': [
    {
      '1': 'port_id',
      '3': 1,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'portId',
      '17': true
    },
    {
      '1': 'company_id',
      '3': 2,
      '4': 1,
      '5': 3,
      '9': 1,
      '10': 'companyId',
      '17': true
    },
    {
      '1': 'shipping_company_id',
      '3': 3,
      '4': 1,
      '5': 3,
      '9': 2,
      '10': 'shippingCompanyId',
      '17': true
    },
    {
      '1': 'remarks',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 3,
      '10': 'remarks',
      '17': true
    },
  ],
  '8': [
    {'1': '_port_id'},
    {'1': '_company_id'},
    {'1': '_shipping_company_id'},
    {'1': '_remarks'},
  ],
};

/// Descriptor for `UpdateShippingListInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateShippingListInfoDescriptor = $convert.base64Decode(
    'ChZVcGRhdGVTaGlwcGluZ0xpc3RJbmZvEhwKB3BvcnRfaWQYASABKANIAFIGcG9ydElkiAEBEi'
    'IKCmNvbXBhbnlfaWQYAiABKANIAVIJY29tcGFueUlkiAEBEjMKE3NoaXBwaW5nX2NvbXBhbnlf'
    'aWQYAyABKANIAlIRc2hpcHBpbmdDb21wYW55SWSIAQESHQoHcmVtYXJrcxgEIAEoCUgDUgdyZW'
    '1hcmtziAEBQgoKCF9wb3J0X2lkQg0KC19jb21wYW55X2lkQhYKFF9zaGlwcGluZ19jb21wYW55'
    'X2lkQgoKCF9yZW1hcmtz');
