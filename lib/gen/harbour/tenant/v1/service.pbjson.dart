// This is a generated file - do not edit.
//
// Generated from harbour/tenant/v1/service.proto.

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

import '../../account/v1/register_account.pbjson.dart' as $1;
import 'register_tenant.pbjson.dart' as $0;

@$core.Deprecated('Use registerTenantRequestDescriptor instead')
const RegisterTenantRequest$json = {
  '1': 'RegisterTenantRequest',
  '2': [
    {
      '1': 'tenant',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.harbour.tenant.v1.RegisterTenantInformation',
      '10': 'tenant'
    },
    {
      '1': 'root_user',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.harbour.account.v1.RegisterUser',
      '10': 'rootUser'
    },
  ],
};

/// Descriptor for `RegisterTenantRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerTenantRequestDescriptor = $convert.base64Decode(
    'ChVSZWdpc3RlclRlbmFudFJlcXVlc3QSRAoGdGVuYW50GAEgASgLMiwuaGFyYm91ci50ZW5hbn'
    'QudjEuUmVnaXN0ZXJUZW5hbnRJbmZvcm1hdGlvblIGdGVuYW50Ej0KCXJvb3RfdXNlchgCIAEo'
    'CzIgLmhhcmJvdXIuYWNjb3VudC52MS5SZWdpc3RlclVzZXJSCHJvb3RVc2Vy');

@$core.Deprecated('Use registerTenantResponseDescriptor instead')
const RegisterTenantResponse$json = {
  '1': 'RegisterTenantResponse',
};

/// Descriptor for `RegisterTenantResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerTenantResponseDescriptor =
    $convert.base64Decode('ChZSZWdpc3RlclRlbmFudFJlc3BvbnNl');

@$core.Deprecated('Use requestTenantDeletionRequestDescriptor instead')
const RequestTenantDeletionRequest$json = {
  '1': 'RequestTenantDeletionRequest',
  '2': [
    {'1': 'tenant_id', '3': 1, '4': 1, '5': 3, '10': 'tenantId'},
  ],
};

/// Descriptor for `RequestTenantDeletionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List requestTenantDeletionRequestDescriptor =
    $convert.base64Decode(
        'ChxSZXF1ZXN0VGVuYW50RGVsZXRpb25SZXF1ZXN0EhsKCXRlbmFudF9pZBgBIAEoA1IIdGVuYW'
        '50SWQ=');

@$core.Deprecated('Use requestTenantDeletionResponseDescriptor instead')
const RequestTenantDeletionResponse$json = {
  '1': 'RequestTenantDeletionResponse',
};

/// Descriptor for `RequestTenantDeletionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List requestTenantDeletionResponseDescriptor =
    $convert.base64Decode('Ch1SZXF1ZXN0VGVuYW50RGVsZXRpb25SZXNwb25zZQ==');

const $core.Map<$core.String, $core.dynamic> TenantServiceBase$json = {
  '1': 'TenantService',
  '2': [
    {
      '1': 'RegisterTenant',
      '2': '.harbour.tenant.v1.RegisterTenantRequest',
      '3': '.harbour.tenant.v1.RegisterTenantResponse',
      '4': {}
    },
    {
      '1': 'RequestTenantDeletion',
      '2': '.harbour.tenant.v1.RequestTenantDeletionRequest',
      '3': '.harbour.tenant.v1.RequestTenantDeletionResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use tenantServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    TenantServiceBase$messageJson = {
  '.harbour.tenant.v1.RegisterTenantRequest': RegisterTenantRequest$json,
  '.harbour.tenant.v1.RegisterTenantInformation':
      $0.RegisterTenantInformation$json,
  '.harbour.account.v1.RegisterUser': $1.RegisterUser$json,
  '.harbour.tenant.v1.RegisterTenantResponse': RegisterTenantResponse$json,
  '.harbour.tenant.v1.RequestTenantDeletionRequest':
      RequestTenantDeletionRequest$json,
  '.harbour.tenant.v1.RequestTenantDeletionResponse':
      RequestTenantDeletionResponse$json,
};

/// Descriptor for `TenantService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List tenantServiceDescriptor = $convert.base64Decode(
    'Cg1UZW5hbnRTZXJ2aWNlEmcKDlJlZ2lzdGVyVGVuYW50EiguaGFyYm91ci50ZW5hbnQudjEuUm'
    'VnaXN0ZXJUZW5hbnRSZXF1ZXN0GikuaGFyYm91ci50ZW5hbnQudjEuUmVnaXN0ZXJUZW5hbnRS'
    'ZXNwb25zZSIAEnwKFVJlcXVlc3RUZW5hbnREZWxldGlvbhIvLmhhcmJvdXIudGVuYW50LnYxLl'
    'JlcXVlc3RUZW5hbnREZWxldGlvblJlcXVlc3QaMC5oYXJib3VyLnRlbmFudC52MS5SZXF1ZXN0'
    'VGVuYW50RGVsZXRpb25SZXNwb25zZSIA');
