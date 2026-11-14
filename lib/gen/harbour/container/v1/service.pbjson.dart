// This is a generated file - do not edit.
//
// Generated from harbour/container/v1/service.proto.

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

import 'package:protobuf/well_known_types/google/protobuf/timestamp.pbjson.dart'
    as $11;

import '../../cargo/v1/get_cargo.pbjson.dart' as $6;
import '../../shipping/list/v1/get_shipping_list.pbjson.dart' as $7;
import '../../shipping/movement/v1/get_shipping_movement.pbjson.dart' as $13;
import '../../types/v1/address.pbjson.dart' as $12;
import '../../types/v1/cargo.pbjson.dart' as $5;
import '../../types/v1/company.pbjson.dart' as $10;
import '../../types/v1/container.pbjson.dart' as $4;
import '../../types/v1/location.pbjson.dart' as $9;
import '../../types/v1/pagination.pbjson.dart' as $0;
import '../../types/v1/shipping.pbjson.dart' as $8;
import '../../types/v1/vessel.pbjson.dart' as $14;
import 'create_container.pbjson.dart' as $2;
import 'get_container.pbjson.dart' as $1;
import 'update_container.pbjson.dart' as $3;

@$core.Deprecated('Use listContainersRequestDescriptor instead')
const ListContainersRequest$json = {
  '1': 'ListContainersRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'query', '17': true},
    {'1': 'size_id', '3': 2, '4': 3, '5': 3, '10': 'sizeId'},
    {'1': 'cargo_id', '3': 3, '4': 3, '5': 3, '10': 'cargoId'},
    {
      '1': 'pagination',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationRequest',
      '10': 'pagination'
    },
  ],
  '8': [
    {'1': '_query'},
  ],
};

/// Descriptor for `ListContainersRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listContainersRequestDescriptor = $convert.base64Decode(
    'ChVMaXN0Q29udGFpbmVyc1JlcXVlc3QSGQoFcXVlcnkYASABKAlIAFIFcXVlcnmIAQESFwoHc2'
    'l6ZV9pZBgCIAMoA1IGc2l6ZUlkEhkKCGNhcmdvX2lkGAMgAygDUgdjYXJnb0lkEkMKCnBhZ2lu'
    'YXRpb24YBCABKAsyIy5oYXJib3VyLnR5cGVzLnYxLlBhZ2luYXRpb25SZXF1ZXN0UgpwYWdpbm'
    'F0aW9uQggKBl9xdWVyeQ==');

@$core.Deprecated('Use listContainersResponseDescriptor instead')
const ListContainersResponse$json = {
  '1': 'ListContainersResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.container.v1.CargoContainerSummary',
      '10': 'results'
    },
    {
      '1': 'pagination',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationResponse',
      '10': 'pagination'
    },
  ],
};

/// Descriptor for `ListContainersResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listContainersResponseDescriptor = $convert.base64Decode(
    'ChZMaXN0Q29udGFpbmVyc1Jlc3BvbnNlEkUKB3Jlc3VsdHMYASADKAsyKy5oYXJib3VyLmNvbn'
    'RhaW5lci52MS5DYXJnb0NvbnRhaW5lclN1bW1hcnlSB3Jlc3VsdHMSRAoKcGFnaW5hdGlvbhgC'
    'IAEoCzIkLmhhcmJvdXIudHlwZXMudjEuUGFnaW5hdGlvblJlc3BvbnNlUgpwYWdpbmF0aW9u');

@$core.Deprecated('Use getContainerRequestDescriptor instead')
const GetContainerRequest$json = {
  '1': 'GetContainerRequest',
  '2': [
    {'1': 'container_id', '3': 1, '4': 1, '5': 3, '10': 'containerId'},
  ],
};

/// Descriptor for `GetContainerRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getContainerRequestDescriptor = $convert.base64Decode(
    'ChNHZXRDb250YWluZXJSZXF1ZXN0EiEKDGNvbnRhaW5lcl9pZBgBIAEoA1ILY29udGFpbmVySW'
    'Q=');

@$core.Deprecated('Use getContainerResponseDescriptor instead')
const GetContainerResponse$json = {
  '1': 'GetContainerResponse',
  '2': [
    {
      '1': 'details',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.container.v1.CargoContainerDetails',
      '10': 'details'
    },
  ],
};

/// Descriptor for `GetContainerResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getContainerResponseDescriptor = $convert.base64Decode(
    'ChRHZXRDb250YWluZXJSZXNwb25zZRJFCgdkZXRhaWxzGAEgASgLMisuaGFyYm91ci5jb250YW'
    'luZXIudjEuQ2FyZ29Db250YWluZXJEZXRhaWxzUgdkZXRhaWxz');

@$core.Deprecated('Use createContainerRequestDescriptor instead')
const CreateContainerRequest$json = {
  '1': 'CreateContainerRequest',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.container.v1.CreateContainer',
      '10': 'info'
    },
  ],
};

/// Descriptor for `CreateContainerRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createContainerRequestDescriptor =
    $convert.base64Decode(
        'ChZDcmVhdGVDb250YWluZXJSZXF1ZXN0EjkKBGluZm8YASABKAsyJS5oYXJib3VyLmNvbnRhaW'
        '5lci52MS5DcmVhdGVDb250YWluZXJSBGluZm8=');

@$core.Deprecated('Use createContainerResponseDescriptor instead')
const CreateContainerResponse$json = {
  '1': 'CreateContainerResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `CreateContainerResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createContainerResponseDescriptor =
    $convert.base64Decode(
        'ChdDcmVhdGVDb250YWluZXJSZXNwb25zZRIdCgpjcmVhdGVkX2lkGAEgASgDUgljcmVhdGVkSW'
        'Q=');

@$core.Deprecated('Use updateContainerRequestDescriptor instead')
const UpdateContainerRequest$json = {
  '1': 'UpdateContainerRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.container.v1.UpdateContainer',
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateContainerRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateContainerRequestDescriptor =
    $convert.base64Decode(
        'ChZVcGRhdGVDb250YWluZXJSZXF1ZXN0Eg4KAmlkGAEgASgDUgJpZBI5CgRpbmZvGAIgASgLMi'
        'UuaGFyYm91ci5jb250YWluZXIudjEuVXBkYXRlQ29udGFpbmVyUgRpbmZv');

@$core.Deprecated('Use updateContainerResponseDescriptor instead')
const UpdateContainerResponse$json = {
  '1': 'UpdateContainerResponse',
};

/// Descriptor for `UpdateContainerResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateContainerResponseDescriptor =
    $convert.base64Decode('ChdVcGRhdGVDb250YWluZXJSZXNwb25zZQ==');

@$core.Deprecated('Use listContainerSizesRequestDescriptor instead')
const ListContainerSizesRequest$json = {
  '1': 'ListContainerSizesRequest',
};

/// Descriptor for `ListContainerSizesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listContainerSizesRequestDescriptor =
    $convert.base64Decode('ChlMaXN0Q29udGFpbmVyU2l6ZXNSZXF1ZXN0');

@$core.Deprecated('Use listContainerSizesResponseDescriptor instead')
const ListContainerSizesResponse$json = {
  '1': 'ListContainerSizesResponse',
  '2': [
    {
      '1': 'results',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.ContainerStandardizedSize',
      '10': 'results'
    },
  ],
};

/// Descriptor for `ListContainerSizesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listContainerSizesResponseDescriptor =
    $convert.base64Decode(
        'ChpMaXN0Q29udGFpbmVyU2l6ZXNSZXNwb25zZRJFCgdyZXN1bHRzGAEgAygLMisuaGFyYm91ci'
        '50eXBlcy52MS5Db250YWluZXJTdGFuZGFyZGl6ZWRTaXplUgdyZXN1bHRz');

const $core.Map<$core.String, $core.dynamic> ContainerServiceBase$json = {
  '1': 'ContainerService',
  '2': [
    {
      '1': 'ListContainers',
      '2': '.harbour.container.v1.ListContainersRequest',
      '3': '.harbour.container.v1.ListContainersResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetContainer',
      '2': '.harbour.container.v1.GetContainerRequest',
      '3': '.harbour.container.v1.GetContainerResponse',
      '4': {'34': 1},
    },
    {
      '1': 'CreateContainer',
      '2': '.harbour.container.v1.CreateContainerRequest',
      '3': '.harbour.container.v1.CreateContainerResponse',
      '4': {}
    },
    {
      '1': 'UpdateContainer',
      '2': '.harbour.container.v1.UpdateContainerRequest',
      '3': '.harbour.container.v1.UpdateContainerResponse',
      '4': {}
    },
    {
      '1': 'ListContainerSizes',
      '2': '.harbour.container.v1.ListContainerSizesRequest',
      '3': '.harbour.container.v1.ListContainerSizesResponse',
      '4': {'34': 1},
    },
  ],
};

@$core.Deprecated('Use containerServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    ContainerServiceBase$messageJson = {
  '.harbour.container.v1.ListContainersRequest': ListContainersRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.container.v1.ListContainersResponse': ListContainersResponse$json,
  '.harbour.container.v1.CargoContainerSummary': $1.CargoContainerSummary$json,
  '.harbour.types.v1.CargoContainer': $4.CargoContainer$json,
  '.harbour.types.v1.ContainerStandardizedSize':
      $4.ContainerStandardizedSize$json,
  '.harbour.types.v1.CargoReference': $5.CargoReference$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.container.v1.GetContainerRequest': GetContainerRequest$json,
  '.harbour.container.v1.GetContainerResponse': GetContainerResponse$json,
  '.harbour.container.v1.CargoContainerDetails': $1.CargoContainerDetails$json,
  '.harbour.cargo.v1.CargoDetails': $6.CargoDetails$json,
  '.harbour.types.v1.Cargo': $5.Cargo$json,
  '.harbour.types.v1.UnitOfMeasure': $5.UnitOfMeasure$json,
  '.harbour.shipping.list.v1.ShippingListSummary': $7.ShippingListSummary$json,
  '.harbour.types.v1.ShippingList': $8.ShippingList$json,
  '.harbour.types.v1.LocationReference': $9.LocationReference$json,
  '.harbour.types.v1.CompanyReference': $10.CompanyReference$json,
  '.google.protobuf.Timestamp': $11.Timestamp$json,
  '.harbour.types.v1.ShippingRoute': $8.ShippingRoute$json,
  '.harbour.types.v1.AddressReference': $12.AddressReference$json,
  '.harbour.shipping.movement.v1.ShippingMovementSummary':
      $13.ShippingMovementSummary$json,
  '.harbour.types.v1.ShippingMovement': $8.ShippingMovement$json,
  '.harbour.types.v1.VesselReference': $14.VesselReference$json,
  '.harbour.container.v1.CreateContainerRequest': CreateContainerRequest$json,
  '.harbour.container.v1.CreateContainer': $2.CreateContainer$json,
  '.harbour.container.v1.CreateContainerResponse': CreateContainerResponse$json,
  '.harbour.container.v1.UpdateContainerRequest': UpdateContainerRequest$json,
  '.harbour.container.v1.UpdateContainer': $3.UpdateContainer$json,
  '.harbour.container.v1.UpdateContainerResponse': UpdateContainerResponse$json,
  '.harbour.container.v1.ListContainerSizesRequest':
      ListContainerSizesRequest$json,
  '.harbour.container.v1.ListContainerSizesResponse':
      ListContainerSizesResponse$json,
};

/// Descriptor for `ContainerService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List containerServiceDescriptor = $convert.base64Decode(
    'ChBDb250YWluZXJTZXJ2aWNlEnAKDkxpc3RDb250YWluZXJzEisuaGFyYm91ci5jb250YWluZX'
    'IudjEuTGlzdENvbnRhaW5lcnNSZXF1ZXN0GiwuaGFyYm91ci5jb250YWluZXIudjEuTGlzdENv'
    'bnRhaW5lcnNSZXNwb25zZSIDkAIBEmoKDEdldENvbnRhaW5lchIpLmhhcmJvdXIuY29udGFpbm'
    'VyLnYxLkdldENvbnRhaW5lclJlcXVlc3QaKi5oYXJib3VyLmNvbnRhaW5lci52MS5HZXRDb250'
    'YWluZXJSZXNwb25zZSIDkAIBEnAKD0NyZWF0ZUNvbnRhaW5lchIsLmhhcmJvdXIuY29udGFpbm'
    'VyLnYxLkNyZWF0ZUNvbnRhaW5lclJlcXVlc3QaLS5oYXJib3VyLmNvbnRhaW5lci52MS5DcmVh'
    'dGVDb250YWluZXJSZXNwb25zZSIAEnAKD1VwZGF0ZUNvbnRhaW5lchIsLmhhcmJvdXIuY29udG'
    'FpbmVyLnYxLlVwZGF0ZUNvbnRhaW5lclJlcXVlc3QaLS5oYXJib3VyLmNvbnRhaW5lci52MS5V'
    'cGRhdGVDb250YWluZXJSZXNwb25zZSIAEnwKEkxpc3RDb250YWluZXJTaXplcxIvLmhhcmJvdX'
    'IuY29udGFpbmVyLnYxLkxpc3RDb250YWluZXJTaXplc1JlcXVlc3QaMC5oYXJib3VyLmNvbnRh'
    'aW5lci52MS5MaXN0Q29udGFpbmVyU2l6ZXNSZXNwb25zZSIDkAIB');
