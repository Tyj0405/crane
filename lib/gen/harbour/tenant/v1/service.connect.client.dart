//
//  Generated code. Do not modify.
//  source: harbour/tenant/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourtenantv1service;
import "service.connect.spec.dart" as specs;

extension type TenantServiceClient (connect.Transport _transport) {
  Future<harbourtenantv1service.RegisterTenantResponse> registerTenant(
    harbourtenantv1service.RegisterTenantRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TenantService.registerTenant,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourtenantv1service.RequestTenantDeletionResponse> requestTenantDeletion(
    harbourtenantv1service.RequestTenantDeletionRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TenantService.requestTenantDeletion,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
