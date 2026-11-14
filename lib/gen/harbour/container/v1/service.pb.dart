// This is a generated file - do not edit.
//
// Generated from harbour/container/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../types/v1/container.pb.dart' as $4;
import '../../types/v1/pagination.pb.dart' as $0;
import 'create_container.pb.dart' as $2;
import 'get_container.pb.dart' as $1;
import 'update_container.pb.dart' as $3;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListContainersRequest extends $pb.GeneratedMessage {
  factory ListContainersRequest({
    $core.String? query,
    $core.Iterable<$fixnum.Int64>? sizeId,
    $core.Iterable<$fixnum.Int64>? cargoId,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListContainersRequest._();
    if (query != null) result.query = query;
    if (sizeId != null) result.sizeId.addAll(sizeId);
    if (cargoId != null) result.cargoId.addAll(cargoId);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListContainersRequest._();

  factory ListContainersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainersRequest()..mergeFromBuffer(data, registry);
  factory ListContainersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainersRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListContainersRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: ListContainersRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'sizeId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(3, _omitFieldNames ? '' : 'cargoId', $pb.PbFieldType.K6)
    ..aOM<$0.PaginationRequest>(4, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainersRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainersRequest copyWith(
          void Function(ListContainersRequest) updates) =>
      super.copyWith((message) => updates(message as ListContainersRequest))
          as ListContainersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListContainersRequest() / ListContainersRequest.new instead')
  static ListContainersRequest create() => ListContainersRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListContainersRequest._();
  @$core.override
  ListContainersRequest createEmptyInstance() => ListContainersRequest._();
  @$core.pragma('dart2js:noInline')
  static ListContainersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListContainersRequest>(
          ListContainersRequest.$_createMessage);
  static ListContainersRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get sizeId => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get cargoId => $_getList(2);

  @$pb.TagNumber(4)
  $0.PaginationRequest get pagination => $_getN(3);
  @$pb.TagNumber(4)
  set pagination($0.PaginationRequest value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPagination() => $_has(3);
  @$pb.TagNumber(4)
  void clearPagination() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.PaginationRequest ensurePagination() => $_ensure(3);
}

class ListContainersResponse extends $pb.GeneratedMessage {
  factory ListContainersResponse({
    $core.Iterable<$1.CargoContainerSummary>? results,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListContainersResponse._();
    if (results != null) result.results.addAll(results);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListContainersResponse._();

  factory ListContainersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainersResponse()..mergeFromBuffer(data, registry);
  factory ListContainersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainersResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListContainersResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: ListContainersResponse.$_createMessage)
    ..pPM<$1.CargoContainerSummary>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $1.CargoContainerSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainersResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainersResponse copyWith(
          void Function(ListContainersResponse) updates) =>
      super.copyWith((message) => updates(message as ListContainersResponse))
          as ListContainersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListContainersResponse() / ListContainersResponse.new instead')
  static ListContainersResponse create() => ListContainersResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListContainersResponse._();
  @$core.override
  ListContainersResponse createEmptyInstance() => ListContainersResponse._();
  @$core.pragma('dart2js:noInline')
  static ListContainersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListContainersResponse>(
          ListContainersResponse.$_createMessage);
  static ListContainersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.CargoContainerSummary> get results => $_getList(0);

  @$pb.TagNumber(2)
  $0.PaginationResponse get pagination => $_getN(1);
  @$pb.TagNumber(2)
  set pagination($0.PaginationResponse value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPagination() => $_has(1);
  @$pb.TagNumber(2)
  void clearPagination() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.PaginationResponse ensurePagination() => $_ensure(1);
}

class GetContainerRequest extends $pb.GeneratedMessage {
  factory GetContainerRequest({
    $fixnum.Int64? containerId,
  }) {
    final result = GetContainerRequest._();
    if (containerId != null) result.containerId = containerId;
    return result;
  }

  GetContainerRequest._();

  factory GetContainerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContainerRequest()..mergeFromBuffer(data, registry);
  factory GetContainerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContainerRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetContainerRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: GetContainerRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'containerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContainerRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContainerRequest copyWith(void Function(GetContainerRequest) updates) =>
      super.copyWith((message) => updates(message as GetContainerRequest))
          as GetContainerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetContainerRequest() / GetContainerRequest.new instead')
  static GetContainerRequest create() => GetContainerRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetContainerRequest._();
  @$core.override
  GetContainerRequest createEmptyInstance() => GetContainerRequest._();
  @$core.pragma('dart2js:noInline')
  static GetContainerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetContainerRequest>(
          GetContainerRequest.$_createMessage);
  static GetContainerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get containerId => $_getI64(0);
  @$pb.TagNumber(1)
  set containerId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasContainerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearContainerId() => $_clearField(1);
}

class GetContainerResponse extends $pb.GeneratedMessage {
  factory GetContainerResponse({
    $1.CargoContainerDetails? details,
  }) {
    final result = GetContainerResponse._();
    if (details != null) result.details = details;
    return result;
  }

  GetContainerResponse._();

  factory GetContainerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContainerResponse()..mergeFromBuffer(data, registry);
  factory GetContainerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetContainerResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetContainerResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: GetContainerResponse.$_createMessage)
    ..aOM<$1.CargoContainerDetails>(1, _omitFieldNames ? '' : 'details',
        subBuilder: $1.CargoContainerDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContainerResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetContainerResponse copyWith(void Function(GetContainerResponse) updates) =>
      super.copyWith((message) => updates(message as GetContainerResponse))
          as GetContainerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetContainerResponse() / GetContainerResponse.new instead')
  static GetContainerResponse create() => GetContainerResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetContainerResponse._();
  @$core.override
  GetContainerResponse createEmptyInstance() => GetContainerResponse._();
  @$core.pragma('dart2js:noInline')
  static GetContainerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetContainerResponse>(
          GetContainerResponse.$_createMessage);
  static GetContainerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.CargoContainerDetails get details => $_getN(0);
  @$pb.TagNumber(1)
  set details($1.CargoContainerDetails value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetails() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetails() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.CargoContainerDetails ensureDetails() => $_ensure(0);
}

class CreateContainerRequest extends $pb.GeneratedMessage {
  factory CreateContainerRequest({
    $2.CreateContainer? info,
  }) {
    final result = CreateContainerRequest._();
    if (info != null) result.info = info;
    return result;
  }

  CreateContainerRequest._();

  factory CreateContainerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateContainerRequest()..mergeFromBuffer(data, registry);
  factory CreateContainerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateContainerRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateContainerRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: CreateContainerRequest.$_createMessage)
    ..aOM<$2.CreateContainer>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $2.CreateContainer.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateContainerRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateContainerRequest copyWith(
          void Function(CreateContainerRequest) updates) =>
      super.copyWith((message) => updates(message as CreateContainerRequest))
          as CreateContainerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateContainerRequest() / CreateContainerRequest.new instead')
  static CreateContainerRequest create() => CreateContainerRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateContainerRequest._();
  @$core.override
  CreateContainerRequest createEmptyInstance() => CreateContainerRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateContainerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateContainerRequest>(
          CreateContainerRequest.$_createMessage);
  static CreateContainerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.CreateContainer get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($2.CreateContainer value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.CreateContainer ensureInfo() => $_ensure(0);
}

class CreateContainerResponse extends $pb.GeneratedMessage {
  factory CreateContainerResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = CreateContainerResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  CreateContainerResponse._();

  factory CreateContainerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateContainerResponse()..mergeFromBuffer(data, registry);
  factory CreateContainerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateContainerResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateContainerResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: CreateContainerResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateContainerResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateContainerResponse copyWith(
          void Function(CreateContainerResponse) updates) =>
      super.copyWith((message) => updates(message as CreateContainerResponse))
          as CreateContainerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateContainerResponse() / CreateContainerResponse.new instead')
  static CreateContainerResponse create() => CreateContainerResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateContainerResponse._();
  @$core.override
  CreateContainerResponse createEmptyInstance() => CreateContainerResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateContainerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateContainerResponse>(
          CreateContainerResponse.$_createMessage);
  static CreateContainerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateContainerRequest extends $pb.GeneratedMessage {
  factory UpdateContainerRequest({
    $fixnum.Int64? id,
    $3.UpdateContainer? info,
  }) {
    final result = UpdateContainerRequest._();
    if (id != null) result.id = id;
    if (info != null) result.info = info;
    return result;
  }

  UpdateContainerRequest._();

  factory UpdateContainerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateContainerRequest()..mergeFromBuffer(data, registry);
  factory UpdateContainerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateContainerRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateContainerRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: UpdateContainerRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$3.UpdateContainer>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $3.UpdateContainer.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateContainerRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateContainerRequest copyWith(
          void Function(UpdateContainerRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateContainerRequest))
          as UpdateContainerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateContainerRequest() / UpdateContainerRequest.new instead')
  static UpdateContainerRequest create() => UpdateContainerRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateContainerRequest._();
  @$core.override
  UpdateContainerRequest createEmptyInstance() => UpdateContainerRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateContainerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateContainerRequest>(
          UpdateContainerRequest.$_createMessage);
  static UpdateContainerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.UpdateContainer get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($3.UpdateContainer value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $3.UpdateContainer ensureInfo() => $_ensure(1);
}

class UpdateContainerResponse extends $pb.GeneratedMessage {
  factory UpdateContainerResponse() => UpdateContainerResponse._();

  UpdateContainerResponse._();

  factory UpdateContainerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateContainerResponse()..mergeFromBuffer(data, registry);
  factory UpdateContainerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateContainerResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateContainerResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: UpdateContainerResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateContainerResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateContainerResponse copyWith(
          void Function(UpdateContainerResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateContainerResponse))
          as UpdateContainerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateContainerResponse() / UpdateContainerResponse.new instead')
  static UpdateContainerResponse create() => UpdateContainerResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateContainerResponse._();
  @$core.override
  UpdateContainerResponse createEmptyInstance() => UpdateContainerResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateContainerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateContainerResponse>(
          UpdateContainerResponse.$_createMessage);
  static UpdateContainerResponse? _defaultInstance;
}

class ListContainerSizesRequest extends $pb.GeneratedMessage {
  factory ListContainerSizesRequest() => ListContainerSizesRequest._();

  ListContainerSizesRequest._();

  factory ListContainerSizesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainerSizesRequest()..mergeFromBuffer(data, registry);
  factory ListContainerSizesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainerSizesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListContainerSizesRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: ListContainerSizesRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainerSizesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainerSizesRequest copyWith(
          void Function(ListContainerSizesRequest) updates) =>
      super.copyWith((message) => updates(message as ListContainerSizesRequest))
          as ListContainerSizesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListContainerSizesRequest() / ListContainerSizesRequest.new instead')
  static ListContainerSizesRequest create() => ListContainerSizesRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListContainerSizesRequest._();
  @$core.override
  ListContainerSizesRequest createEmptyInstance() =>
      ListContainerSizesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListContainerSizesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListContainerSizesRequest>(
          ListContainerSizesRequest.$_createMessage);
  static ListContainerSizesRequest? _defaultInstance;
}

class ListContainerSizesResponse extends $pb.GeneratedMessage {
  factory ListContainerSizesResponse({
    $core.Iterable<$4.ContainerStandardizedSize>? results,
  }) {
    final result = ListContainerSizesResponse._();
    if (results != null) result.results.addAll(results);
    return result;
  }

  ListContainerSizesResponse._();

  factory ListContainerSizesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainerSizesResponse()..mergeFromBuffer(data, registry);
  factory ListContainerSizesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListContainerSizesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListContainerSizesResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.container.v1'),
      createEmptyInstance: ListContainerSizesResponse.$_createMessage)
    ..pPM<$4.ContainerStandardizedSize>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $4.ContainerStandardizedSize.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainerSizesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListContainerSizesResponse copyWith(
          void Function(ListContainerSizesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListContainerSizesResponse))
          as ListContainerSizesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListContainerSizesResponse() / ListContainerSizesResponse.new instead')
  static ListContainerSizesResponse create() => ListContainerSizesResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListContainerSizesResponse._();
  @$core.override
  ListContainerSizesResponse createEmptyInstance() =>
      ListContainerSizesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListContainerSizesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListContainerSizesResponse>(
          ListContainerSizesResponse.$_createMessage);
  static ListContainerSizesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$4.ContainerStandardizedSize> get results => $_getList(0);
}

class ContainerServiceApi {
  final $pb.RpcClient _client;

  ContainerServiceApi(this._client);

  $async.Future<ListContainersResponse> listContainers(
          $pb.ClientContext? ctx, ListContainersRequest request) =>
      _client.invoke<ListContainersResponse>(ctx, 'ContainerService',
          'ListContainers', request, ListContainersResponse());
  $async.Future<GetContainerResponse> getContainer(
          $pb.ClientContext? ctx, GetContainerRequest request) =>
      _client.invoke<GetContainerResponse>(ctx, 'ContainerService',
          'GetContainer', request, GetContainerResponse());
  $async.Future<CreateContainerResponse> createContainer(
          $pb.ClientContext? ctx, CreateContainerRequest request) =>
      _client.invoke<CreateContainerResponse>(ctx, 'ContainerService',
          'CreateContainer', request, CreateContainerResponse());
  $async.Future<UpdateContainerResponse> updateContainer(
          $pb.ClientContext? ctx, UpdateContainerRequest request) =>
      _client.invoke<UpdateContainerResponse>(ctx, 'ContainerService',
          'UpdateContainer', request, UpdateContainerResponse());
  $async.Future<ListContainerSizesResponse> listContainerSizes(
          $pb.ClientContext? ctx, ListContainerSizesRequest request) =>
      _client.invoke<ListContainerSizesResponse>(ctx, 'ContainerService',
          'ListContainerSizes', request, ListContainerSizesResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
