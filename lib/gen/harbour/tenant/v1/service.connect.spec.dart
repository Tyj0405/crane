//
//  Generated code. Do not modify.
//  source: harbour/tenant/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourtenantv1service;

abstract final class TenantService {
  /// Fully-qualified name of the TenantService service.
  static const name = 'harbour.tenant.v1.TenantService';

  static const registerTenant = connect.Spec(
    '/$name/RegisterTenant',
    connect.StreamType.unary,
    harbourtenantv1service.RegisterTenantRequest.new,
    harbourtenantv1service.RegisterTenantResponse.new,
  );

  static const requestTenantDeletion = connect.Spec(
    '/$name/RequestTenantDeletion',
    connect.StreamType.unary,
    harbourtenantv1service.RequestTenantDeletionRequest.new,
    harbourtenantv1service.RequestTenantDeletionResponse.new,
  );
}
