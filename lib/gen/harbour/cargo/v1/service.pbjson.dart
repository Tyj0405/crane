// This is a generated file - do not edit.
//
// Generated from harbour/cargo/v1/service.proto.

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
    as $10;

import '../../shipping/list/v1/get_shipping_list.pbjson.dart' as $11;
import '../../shipping/movement/v1/get_shipping_movement.pbjson.dart' as $7;
import '../../types/v1/address.pbjson.dart' as $13;
import '../../types/v1/cargo.pbjson.dart' as $4;
import '../../types/v1/company.pbjson.dart' as $5;
import '../../types/v1/container.pbjson.dart' as $6;
import '../../types/v1/location.pbjson.dart' as $12;
import '../../types/v1/pagination.pbjson.dart' as $0;
import '../../types/v1/shipping.pbjson.dart' as $8;
import '../../types/v1/vessel.pbjson.dart' as $9;
import 'create_cargo.pbjson.dart' as $2;
import 'get_cargo.pbjson.dart' as $1;
import 'update_cargo.pbjson.dart' as $3;

@$core.Deprecated('Use listCargosRequestDescriptor instead')
const ListCargosRequest$json = {
  '1': 'ListCargosRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'query', '17': true},
    {
      '1': 'unit_of_measure_id',
      '3': 2,
      '4': 1,
      '5': 3,
      '9': 1,
      '10': 'unitOfMeasureId',
      '17': true
    },
    {
      '1': 'company_id',
      '3': 3,
      '4': 1,
      '5': 3,
      '9': 2,
      '10': 'companyId',
      '17': true
    },
    {
      '1': 'vessel_id',
      '3': 4,
      '4': 1,
      '5': 3,
      '9': 3,
      '10': 'vesselId',
      '17': true
    },
    {
      '1': 'container_id',
      '3': 5,
      '4': 1,
      '5': 3,
      '9': 4,
      '10': 'containerId',
      '17': true
    },
    {
      '1': 'latest_stage',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.harbour.types.v1.CargoMovementStage',
      '9': 5,
      '10': 'latestStage',
      '17': true
    },
    {
      '1': 'pagination',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.harbour.types.v1.PaginationRequest',
      '10': 'pagination'
    },
  ],
  '8': [
    {'1': '_query'},
    {'1': '_unit_of_measure_id'},
    {'1': '_company_id'},
    {'1': '_vessel_id'},
    {'1': '_container_id'},
    {'1': '_latest_stage'},
  ],
};

/// Descriptor for `ListCargosRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCargosRequestDescriptor = $convert.base64Decode(
    'ChFMaXN0Q2FyZ29zUmVxdWVzdBIZCgVxdWVyeRgBIAEoCUgAUgVxdWVyeYgBARIwChJ1bml0X2'
    '9mX21lYXN1cmVfaWQYAiABKANIAVIPdW5pdE9mTWVhc3VyZUlkiAEBEiIKCmNvbXBhbnlfaWQY'
    'AyABKANIAlIJY29tcGFueUlkiAEBEiAKCXZlc3NlbF9pZBgEIAEoA0gDUgh2ZXNzZWxJZIgBAR'
    'ImCgxjb250YWluZXJfaWQYBSABKANIBFILY29udGFpbmVySWSIAQESTAoMbGF0ZXN0X3N0YWdl'
    'GAYgASgOMiQuaGFyYm91ci50eXBlcy52MS5DYXJnb01vdmVtZW50U3RhZ2VIBVILbGF0ZXN0U3'
    'RhZ2WIAQESQwoKcGFnaW5hdGlvbhgHIAEoCzIjLmhhcmJvdXIudHlwZXMudjEuUGFnaW5hdGlv'
    'blJlcXVlc3RSCnBhZ2luYXRpb25CCAoGX3F1ZXJ5QhUKE191bml0X29mX21lYXN1cmVfaWRCDQ'
    'oLX2NvbXBhbnlfaWRCDAoKX3Zlc3NlbF9pZEIPCg1fY29udGFpbmVyX2lkQg8KDV9sYXRlc3Rf'
    'c3RhZ2U=');

@$core.Deprecated('Use listCargosResponseDescriptor instead')
const ListCargosResponse$json = {
  '1': 'ListCargosResponse',
  '2': [
    {
      '1': 'cargos',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.cargo.v1.CargoSummary',
      '10': 'cargos'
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

/// Descriptor for `ListCargosResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCargosResponseDescriptor = $convert.base64Decode(
    'ChJMaXN0Q2FyZ29zUmVzcG9uc2USNgoGY2FyZ29zGAEgAygLMh4uaGFyYm91ci5jYXJnby52MS'
    '5DYXJnb1N1bW1hcnlSBmNhcmdvcxJECgpwYWdpbmF0aW9uGAIgASgLMiQuaGFyYm91ci50eXBl'
    'cy52MS5QYWdpbmF0aW9uUmVzcG9uc2VSCnBhZ2luYXRpb24=');

@$core.Deprecated('Use getCargoRequestDescriptor instead')
const GetCargoRequest$json = {
  '1': 'GetCargoRequest',
  '2': [
    {'1': 'cargo_id', '3': 1, '4': 1, '5': 3, '10': 'cargoId'},
  ],
};

/// Descriptor for `GetCargoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCargoRequestDescriptor = $convert.base64Decode(
    'Cg9HZXRDYXJnb1JlcXVlc3QSGQoIY2FyZ29faWQYASABKANSB2NhcmdvSWQ=');

@$core.Deprecated('Use getCargoResponseDescriptor instead')
const GetCargoResponse$json = {
  '1': 'GetCargoResponse',
  '2': [
    {
      '1': 'details',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.cargo.v1.CargoDetails',
      '10': 'details'
    },
  ],
};

/// Descriptor for `GetCargoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCargoResponseDescriptor = $convert.base64Decode(
    'ChBHZXRDYXJnb1Jlc3BvbnNlEjgKB2RldGFpbHMYASABKAsyHi5oYXJib3VyLmNhcmdvLnYxLk'
    'NhcmdvRGV0YWlsc1IHZGV0YWlscw==');

@$core.Deprecated('Use createCargoRequestDescriptor instead')
const CreateCargoRequest$json = {
  '1': 'CreateCargoRequest',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.cargo.v1.CreateCargo',
      '10': 'info'
    },
  ],
};

/// Descriptor for `CreateCargoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCargoRequestDescriptor = $convert.base64Decode(
    'ChJDcmVhdGVDYXJnb1JlcXVlc3QSMQoEaW5mbxgBIAEoCzIdLmhhcmJvdXIuY2FyZ28udjEuQ3'
    'JlYXRlQ2FyZ29SBGluZm8=');

@$core.Deprecated('Use createCargoResponseDescriptor instead')
const CreateCargoResponse$json = {
  '1': 'CreateCargoResponse',
  '2': [
    {'1': 'created_id', '3': 1, '4': 1, '5': 3, '10': 'createdId'},
  ],
};

/// Descriptor for `CreateCargoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCargoResponseDescriptor = $convert.base64Decode(
    'ChNDcmVhdGVDYXJnb1Jlc3BvbnNlEh0KCmNyZWF0ZWRfaWQYASABKANSCWNyZWF0ZWRJZA==');

@$core.Deprecated('Use updateCargoRequestDescriptor instead')
const UpdateCargoRequest$json = {
  '1': 'UpdateCargoRequest',
  '2': [
    {'1': 'cargo_id', '3': 1, '4': 1, '5': 3, '10': 'cargoId'},
    {
      '1': 'info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.cargo.v1.UpdateCargo',
      '10': 'info'
    },
  ],
};

/// Descriptor for `UpdateCargoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateCargoRequestDescriptor = $convert.base64Decode(
    'ChJVcGRhdGVDYXJnb1JlcXVlc3QSGQoIY2FyZ29faWQYASABKANSB2NhcmdvSWQSMQoEaW5mbx'
    'gCIAEoCzIdLmhhcmJvdXIuY2FyZ28udjEuVXBkYXRlQ2FyZ29SBGluZm8=');

@$core.Deprecated('Use updateCargoResponseDescriptor instead')
const UpdateCargoResponse$json = {
  '1': 'UpdateCargoResponse',
};

/// Descriptor for `UpdateCargoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateCargoResponseDescriptor =
    $convert.base64Decode('ChNVcGRhdGVDYXJnb1Jlc3BvbnNl');

@$core.Deprecated('Use listUnitOfMeasuresRequestDescriptor instead')
const ListUnitOfMeasuresRequest$json = {
  '1': 'ListUnitOfMeasuresRequest',
};

/// Descriptor for `ListUnitOfMeasuresRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listUnitOfMeasuresRequestDescriptor =
    $convert.base64Decode('ChlMaXN0VW5pdE9mTWVhc3VyZXNSZXF1ZXN0');

@$core.Deprecated('Use listUnitOfMeasuresResponseDescriptor instead')
const ListUnitOfMeasuresResponse$json = {
  '1': 'ListUnitOfMeasuresResponse',
  '2': [
    {
      '1': 'unit_of_measures',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.harbour.types.v1.UnitOfMeasure',
      '10': 'unitOfMeasures'
    },
  ],
};

/// Descriptor for `ListUnitOfMeasuresResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listUnitOfMeasuresResponseDescriptor =
    $convert.base64Decode(
        'ChpMaXN0VW5pdE9mTWVhc3VyZXNSZXNwb25zZRJJChB1bml0X29mX21lYXN1cmVzGAEgAygLMh'
        '8uaGFyYm91ci50eXBlcy52MS5Vbml0T2ZNZWFzdXJlUg51bml0T2ZNZWFzdXJlcw==');

const $core.Map<$core.String, $core.dynamic> CargoServiceBase$json = {
  '1': 'CargoService',
  '2': [
    {
      '1': 'ListCargos',
      '2': '.harbour.cargo.v1.ListCargosRequest',
      '3': '.harbour.cargo.v1.ListCargosResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetCargo',
      '2': '.harbour.cargo.v1.GetCargoRequest',
      '3': '.harbour.cargo.v1.GetCargoResponse',
      '4': {'34': 1},
    },
    {
      '1': 'CreateCargo',
      '2': '.harbour.cargo.v1.CreateCargoRequest',
      '3': '.harbour.cargo.v1.CreateCargoResponse',
      '4': {}
    },
    {
      '1': 'UpdateCargo',
      '2': '.harbour.cargo.v1.UpdateCargoRequest',
      '3': '.harbour.cargo.v1.UpdateCargoResponse',
      '4': {}
    },
    {
      '1': 'ListUnitOfMeasures',
      '2': '.harbour.cargo.v1.ListUnitOfMeasuresRequest',
      '3': '.harbour.cargo.v1.ListUnitOfMeasuresResponse',
      '4': {'34': 1},
    },
  ],
};

@$core.Deprecated('Use cargoServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    CargoServiceBase$messageJson = {
  '.harbour.cargo.v1.ListCargosRequest': ListCargosRequest$json,
  '.harbour.types.v1.PaginationRequest': $0.PaginationRequest$json,
  '.harbour.cargo.v1.ListCargosResponse': ListCargosResponse$json,
  '.harbour.cargo.v1.CargoSummary': $1.CargoSummary$json,
  '.harbour.types.v1.Cargo': $4.Cargo$json,
  '.harbour.types.v1.UnitOfMeasure': $4.UnitOfMeasure$json,
  '.harbour.types.v1.CompanyReference': $5.CompanyReference$json,
  '.harbour.types.v1.CargoContainer': $6.CargoContainer$json,
  '.harbour.types.v1.ContainerStandardizedSize':
      $6.ContainerStandardizedSize$json,
  '.harbour.shipping.movement.v1.ShippingMovementSummary':
      $7.ShippingMovementSummary$json,
  '.harbour.types.v1.ShippingMovement': $8.ShippingMovement$json,
  '.harbour.types.v1.VesselReference': $9.VesselReference$json,
  '.google.protobuf.Timestamp': $10.Timestamp$json,
  '.harbour.types.v1.CargoReference': $4.CargoReference$json,
  '.harbour.types.v1.PaginationResponse': $0.PaginationResponse$json,
  '.harbour.cargo.v1.GetCargoRequest': GetCargoRequest$json,
  '.harbour.cargo.v1.GetCargoResponse': GetCargoResponse$json,
  '.harbour.cargo.v1.CargoDetails': $1.CargoDetails$json,
  '.harbour.shipping.list.v1.ShippingListSummary': $11.ShippingListSummary$json,
  '.harbour.types.v1.ShippingList': $8.ShippingList$json,
  '.harbour.types.v1.LocationReference': $12.LocationReference$json,
  '.harbour.types.v1.ShippingRoute': $8.ShippingRoute$json,
  '.harbour.types.v1.AddressReference': $13.AddressReference$json,
  '.harbour.cargo.v1.CreateCargoRequest': CreateCargoRequest$json,
  '.harbour.cargo.v1.CreateCargo': $2.CreateCargo$json,
  '.harbour.cargo.v1.CreateCargoResponse': CreateCargoResponse$json,
  '.harbour.cargo.v1.UpdateCargoRequest': UpdateCargoRequest$json,
  '.harbour.cargo.v1.UpdateCargo': $3.UpdateCargo$json,
  '.harbour.cargo.v1.UpdateCargoResponse': UpdateCargoResponse$json,
  '.harbour.cargo.v1.ListUnitOfMeasuresRequest': ListUnitOfMeasuresRequest$json,
  '.harbour.cargo.v1.ListUnitOfMeasuresResponse':
      ListUnitOfMeasuresResponse$json,
};

/// Descriptor for `CargoService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List cargoServiceDescriptor = $convert.base64Decode(
    'CgxDYXJnb1NlcnZpY2USXAoKTGlzdENhcmdvcxIjLmhhcmJvdXIuY2FyZ28udjEuTGlzdENhcm'
    'dvc1JlcXVlc3QaJC5oYXJib3VyLmNhcmdvLnYxLkxpc3RDYXJnb3NSZXNwb25zZSIDkAIBElYK'
    'CEdldENhcmdvEiEuaGFyYm91ci5jYXJnby52MS5HZXRDYXJnb1JlcXVlc3QaIi5oYXJib3VyLm'
    'NhcmdvLnYxLkdldENhcmdvUmVzcG9uc2UiA5ACARJcCgtDcmVhdGVDYXJnbxIkLmhhcmJvdXIu'
    'Y2FyZ28udjEuQ3JlYXRlQ2FyZ29SZXF1ZXN0GiUuaGFyYm91ci5jYXJnby52MS5DcmVhdGVDYX'
    'Jnb1Jlc3BvbnNlIgASXAoLVXBkYXRlQ2FyZ28SJC5oYXJib3VyLmNhcmdvLnYxLlVwZGF0ZUNh'
    'cmdvUmVxdWVzdBolLmhhcmJvdXIuY2FyZ28udjEuVXBkYXRlQ2FyZ29SZXNwb25zZSIAEnQKEk'
    'xpc3RVbml0T2ZNZWFzdXJlcxIrLmhhcmJvdXIuY2FyZ28udjEuTGlzdFVuaXRPZk1lYXN1cmVz'
    'UmVxdWVzdBosLmhhcmJvdXIuY2FyZ28udjEuTGlzdFVuaXRPZk1lYXN1cmVzUmVzcG9uc2UiA5'
    'ACAQ==');
