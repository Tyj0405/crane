//
//  Generated code. Do not modify.
//  source: harbour/container/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourcontainerv1service;

abstract final class ContainerService {
  /// Fully-qualified name of the ContainerService service.
  static const name = 'harbour.container.v1.ContainerService';

  static const listContainers = connect.Spec(
    '/$name/ListContainers',
    connect.StreamType.unary,
    harbourcontainerv1service.ListContainersRequest.new,
    harbourcontainerv1service.ListContainersResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  static const getContainer = connect.Spec(
    '/$name/GetContainer',
    connect.StreamType.unary,
    harbourcontainerv1service.GetContainerRequest.new,
    harbourcontainerv1service.GetContainerResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  static const createContainer = connect.Spec(
    '/$name/CreateContainer',
    connect.StreamType.unary,
    harbourcontainerv1service.CreateContainerRequest.new,
    harbourcontainerv1service.CreateContainerResponse.new,
  );

  static const updateContainer = connect.Spec(
    '/$name/UpdateContainer',
    connect.StreamType.unary,
    harbourcontainerv1service.UpdateContainerRequest.new,
    harbourcontainerv1service.UpdateContainerResponse.new,
  );

  static const listContainerSizes = connect.Spec(
    '/$name/ListContainerSizes',
    connect.StreamType.unary,
    harbourcontainerv1service.ListContainerSizesRequest.new,
    harbourcontainerv1service.ListContainerSizesResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );
}
