// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/create_shipping_list.proto.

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

@$core.Deprecated('Use createShippingListInfoDescriptor instead')
const CreateShippingListInfo$json = {
  '1': 'CreateShippingListInfo',
  '2': [
    {'1': 'port_id', '3': 1, '4': 1, '5': 3, '10': 'portId'},
    {'1': 'company_id', '3': 2, '4': 1, '5': 3, '10': 'companyId'},
    {
      '1': 'shipping_company_id',
      '3': 3,
      '4': 1,
      '5': 3,
      '10': 'shippingCompanyId'
    },
    {
      '1': 'remarks',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'routes',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.list.v1.AttachedShippingRoute',
      '10': 'routes'
    },
    {
      '1': 'items',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.harbour.shipping.list.v1.AttachedShippingListItem',
      '10': 'items'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `CreateShippingListInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createShippingListInfoDescriptor = $convert.base64Decode(
    'ChZDcmVhdGVTaGlwcGluZ0xpc3RJbmZvEhcKB3BvcnRfaWQYASABKANSBnBvcnRJZBIdCgpjb2'
    '1wYW55X2lkGAIgASgDUgljb21wYW55SWQSLgoTc2hpcHBpbmdfY29tcGFueV9pZBgDIAEoA1IR'
    'c2hpcHBpbmdDb21wYW55SWQSHQoHcmVtYXJrcxgEIAEoCUgAUgdyZW1hcmtziAEBEkcKBnJvdX'
    'RlcxgFIAMoCzIvLmhhcmJvdXIuc2hpcHBpbmcubGlzdC52MS5BdHRhY2hlZFNoaXBwaW5nUm91'
    'dGVSBnJvdXRlcxJICgVpdGVtcxgGIAMoCzIyLmhhcmJvdXIuc2hpcHBpbmcubGlzdC52MS5BdH'
    'RhY2hlZFNoaXBwaW5nTGlzdEl0ZW1SBWl0ZW1zQgoKCF9yZW1hcmtz');

@$core.Deprecated('Use attachedShippingRouteDescriptor instead')
const AttachedShippingRoute$json = {
  '1': 'AttachedShippingRoute',
  '2': [
    {'1': 'order_no', '3': 1, '4': 1, '5': 5, '10': 'orderNo'},
    {'1': 'address_id', '3': 2, '4': 1, '5': 3, '10': 'addressId'},
    {
      '1': 'callsign',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'callsign',
      '17': true
    },
  ],
  '8': [
    {'1': '_callsign'},
  ],
};

/// Descriptor for `AttachedShippingRoute`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachedShippingRouteDescriptor = $convert.base64Decode(
    'ChVBdHRhY2hlZFNoaXBwaW5nUm91dGUSGQoIb3JkZXJfbm8YASABKAVSB29yZGVyTm8SHQoKYW'
    'RkcmVzc19pZBgCIAEoA1IJYWRkcmVzc0lkEh8KCGNhbGxzaWduGAMgASgJSABSCGNhbGxzaWdu'
    'iAEBQgsKCV9jYWxsc2lnbg==');

@$core.Deprecated('Use attachedShippingListItemDescriptor instead')
const AttachedShippingListItem$json = {
  '1': 'AttachedShippingListItem',
  '2': [
    {'1': 'cargo_id', '3': 1, '4': 1, '5': 3, '10': 'cargoId'},
    {
      '1': 'remarks',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'remarks',
      '17': true
    },
    {
      '1': 'images',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ImageEvidenceAttachment',
      '10': 'images'
    },
  ],
  '8': [
    {'1': '_remarks'},
  ],
};

/// Descriptor for `AttachedShippingListItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachedShippingListItemDescriptor = $convert.base64Decode(
    'ChhBdHRhY2hlZFNoaXBwaW5nTGlzdEl0ZW0SGQoIY2FyZ29faWQYASABKANSB2NhcmdvSWQSHQ'
    'oHcmVtYXJrcxgCIAEoCUgAUgdyZW1hcmtziAEBEkEKBmltYWdlcxgDIAMoCzIpLmhhcmJvdXIu'
    'dHlwZXMudjEuSW1hZ2VFdmlkZW5jZUF0dGFjaG1lbnRSBmltYWdlc0IKCghfcmVtYXJrcw==');
