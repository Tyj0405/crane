// This is a generated file - do not edit.
//
// Generated from harbour/shipping/list/v1/service.proto.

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

import '../../../types/v1/pagination.pb.dart' as $0;
import '../../common/v1/update_shipping_item.pb.dart' as $4;
import 'create_shipping_list.pb.dart' as $2;
import 'get_shipping_list.pb.dart' as $1;
import 'update_shipping_list_info.pb.dart' as $3;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListShippingListsRequest extends $pb.GeneratedMessage {
  factory ListShippingListsRequest({
    $core.Iterable<$fixnum.Int64>? id,
    $core.Iterable<$fixnum.Int64>? portId,
    $core.Iterable<$fixnum.Int64>? companyId,
    $core.Iterable<$fixnum.Int64>? shippingCompanyId,
    $core.Iterable<$fixnum.Int64>? cargoId,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListShippingListsRequest._();
    if (id != null) result.id.addAll(id);
    if (portId != null) result.portId.addAll(portId);
    if (companyId != null) result.companyId.addAll(companyId);
    if (shippingCompanyId != null)
      result.shippingCompanyId.addAll(shippingCompanyId);
    if (cargoId != null) result.cargoId.addAll(cargoId);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListShippingListsRequest._();

  factory ListShippingListsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingListsRequest()..mergeFromBuffer(data, registry);
  factory ListShippingListsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingListsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListShippingListsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: ListShippingListsRequest.$_createMessage)
    ..p<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'portId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'companyId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'shippingCompanyId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(5, _omitFieldNames ? '' : 'cargoId', $pb.PbFieldType.K6)
    ..aOM<$0.PaginationRequest>(7, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingListsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingListsRequest copyWith(
          void Function(ListShippingListsRequest) updates) =>
      super.copyWith((message) => updates(message as ListShippingListsRequest))
          as ListShippingListsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListShippingListsRequest() / ListShippingListsRequest.new instead')
  static ListShippingListsRequest create() => ListShippingListsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListShippingListsRequest._();
  @$core.override
  ListShippingListsRequest createEmptyInstance() =>
      ListShippingListsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListShippingListsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListShippingListsRequest>(
          ListShippingListsRequest.$_createMessage);
  static ListShippingListsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$fixnum.Int64> get id => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get portId => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get companyId => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$fixnum.Int64> get shippingCompanyId => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$fixnum.Int64> get cargoId => $_getList(4);

  @$pb.TagNumber(7)
  $0.PaginationRequest get pagination => $_getN(5);
  @$pb.TagNumber(7)
  set pagination($0.PaginationRequest value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPagination() => $_has(5);
  @$pb.TagNumber(7)
  void clearPagination() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.PaginationRequest ensurePagination() => $_ensure(5);
}

class ListShippingListsResponse extends $pb.GeneratedMessage {
  factory ListShippingListsResponse({
    $core.Iterable<$1.ShippingListSummary>? results,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListShippingListsResponse._();
    if (results != null) result.results.addAll(results);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListShippingListsResponse._();

  factory ListShippingListsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingListsResponse()..mergeFromBuffer(data, registry);
  factory ListShippingListsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingListsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListShippingListsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: ListShippingListsResponse.$_createMessage)
    ..pPM<$1.ShippingListSummary>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $1.ShippingListSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingListsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingListsResponse copyWith(
          void Function(ListShippingListsResponse) updates) =>
      super.copyWith((message) => updates(message as ListShippingListsResponse))
          as ListShippingListsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListShippingListsResponse() / ListShippingListsResponse.new instead')
  static ListShippingListsResponse create() => ListShippingListsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListShippingListsResponse._();
  @$core.override
  ListShippingListsResponse createEmptyInstance() =>
      ListShippingListsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListShippingListsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListShippingListsResponse>(
          ListShippingListsResponse.$_createMessage);
  static ListShippingListsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.ShippingListSummary> get results => $_getList(0);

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

class GetShippingListRequest extends $pb.GeneratedMessage {
  factory GetShippingListRequest({
    $fixnum.Int64? shippingListId,
  }) {
    final result = GetShippingListRequest._();
    if (shippingListId != null) result.shippingListId = shippingListId;
    return result;
  }

  GetShippingListRequest._();

  factory GetShippingListRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetShippingListRequest()..mergeFromBuffer(data, registry);
  factory GetShippingListRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetShippingListRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetShippingListRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: GetShippingListRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'shippingListId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetShippingListRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetShippingListRequest copyWith(
          void Function(GetShippingListRequest) updates) =>
      super.copyWith((message) => updates(message as GetShippingListRequest))
          as GetShippingListRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetShippingListRequest() / GetShippingListRequest.new instead')
  static GetShippingListRequest create() => GetShippingListRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetShippingListRequest._();
  @$core.override
  GetShippingListRequest createEmptyInstance() => GetShippingListRequest._();
  @$core.pragma('dart2js:noInline')
  static GetShippingListRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetShippingListRequest>(
          GetShippingListRequest.$_createMessage);
  static GetShippingListRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get shippingListId => $_getI64(0);
  @$pb.TagNumber(1)
  set shippingListId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShippingListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearShippingListId() => $_clearField(1);
}

class GetShippingListResponse extends $pb.GeneratedMessage {
  factory GetShippingListResponse({
    $1.ShippingListDetails? shippingList,
  }) {
    final result = GetShippingListResponse._();
    if (shippingList != null) result.shippingList = shippingList;
    return result;
  }

  GetShippingListResponse._();

  factory GetShippingListResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetShippingListResponse()..mergeFromBuffer(data, registry);
  factory GetShippingListResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetShippingListResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetShippingListResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: GetShippingListResponse.$_createMessage)
    ..aOM<$1.ShippingListDetails>(1, _omitFieldNames ? '' : 'shippingList',
        subBuilder: $1.ShippingListDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetShippingListResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetShippingListResponse copyWith(
          void Function(GetShippingListResponse) updates) =>
      super.copyWith((message) => updates(message as GetShippingListResponse))
          as GetShippingListResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetShippingListResponse() / GetShippingListResponse.new instead')
  static GetShippingListResponse create() => GetShippingListResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetShippingListResponse._();
  @$core.override
  GetShippingListResponse createEmptyInstance() => GetShippingListResponse._();
  @$core.pragma('dart2js:noInline')
  static GetShippingListResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetShippingListResponse>(
          GetShippingListResponse.$_createMessage);
  static GetShippingListResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.ShippingListDetails get shippingList => $_getN(0);
  @$pb.TagNumber(1)
  set shippingList($1.ShippingListDetails value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasShippingList() => $_has(0);
  @$pb.TagNumber(1)
  void clearShippingList() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.ShippingListDetails ensureShippingList() => $_ensure(0);
}

class CreateShippingListRequest extends $pb.GeneratedMessage {
  factory CreateShippingListRequest({
    $2.CreateShippingListInfo? info,
  }) {
    final result = CreateShippingListRequest._();
    if (info != null) result.info = info;
    return result;
  }

  CreateShippingListRequest._();

  factory CreateShippingListRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateShippingListRequest()..mergeFromBuffer(data, registry);
  factory CreateShippingListRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateShippingListRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateShippingListRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: CreateShippingListRequest.$_createMessage)
    ..aOM<$2.CreateShippingListInfo>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $2.CreateShippingListInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateShippingListRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateShippingListRequest copyWith(
          void Function(CreateShippingListRequest) updates) =>
      super.copyWith((message) => updates(message as CreateShippingListRequest))
          as CreateShippingListRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateShippingListRequest() / CreateShippingListRequest.new instead')
  static CreateShippingListRequest create() => CreateShippingListRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateShippingListRequest._();
  @$core.override
  CreateShippingListRequest createEmptyInstance() =>
      CreateShippingListRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateShippingListRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateShippingListRequest>(
          CreateShippingListRequest.$_createMessage);
  static CreateShippingListRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.CreateShippingListInfo get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($2.CreateShippingListInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.CreateShippingListInfo ensureInfo() => $_ensure(0);
}

class CreateShippingListResponse extends $pb.GeneratedMessage {
  factory CreateShippingListResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = CreateShippingListResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  CreateShippingListResponse._();

  factory CreateShippingListResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateShippingListResponse()..mergeFromBuffer(data, registry);
  factory CreateShippingListResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateShippingListResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateShippingListResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: CreateShippingListResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateShippingListResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateShippingListResponse copyWith(
          void Function(CreateShippingListResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateShippingListResponse))
          as CreateShippingListResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateShippingListResponse() / CreateShippingListResponse.new instead')
  static CreateShippingListResponse create() => CreateShippingListResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CreateShippingListResponse._();
  @$core.override
  CreateShippingListResponse createEmptyInstance() =>
      CreateShippingListResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateShippingListResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateShippingListResponse>(
          CreateShippingListResponse.$_createMessage);
  static CreateShippingListResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateShippingListInfoRequest extends $pb.GeneratedMessage {
  factory UpdateShippingListInfoRequest({
    $fixnum.Int64? id,
    $3.UpdateShippingListInfo? info,
  }) {
    final result = UpdateShippingListInfoRequest._();
    if (id != null) result.id = id;
    if (info != null) result.info = info;
    return result;
  }

  UpdateShippingListInfoRequest._();

  factory UpdateShippingListInfoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListInfoRequest()..mergeFromBuffer(data, registry);
  factory UpdateShippingListInfoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListInfoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingListInfoRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: UpdateShippingListInfoRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$3.UpdateShippingListInfo>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $3.UpdateShippingListInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListInfoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListInfoRequest copyWith(
          void Function(UpdateShippingListInfoRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateShippingListInfoRequest))
          as UpdateShippingListInfoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingListInfoRequest() / UpdateShippingListInfoRequest.new instead')
  static UpdateShippingListInfoRequest create() =>
      UpdateShippingListInfoRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingListInfoRequest._();
  @$core.override
  UpdateShippingListInfoRequest createEmptyInstance() =>
      UpdateShippingListInfoRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingListInfoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingListInfoRequest>(
          UpdateShippingListInfoRequest.$_createMessage);
  static UpdateShippingListInfoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.UpdateShippingListInfo get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($3.UpdateShippingListInfo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $3.UpdateShippingListInfo ensureInfo() => $_ensure(1);
}

class UpdateShippingListInfoResponse extends $pb.GeneratedMessage {
  factory UpdateShippingListInfoResponse() =>
      UpdateShippingListInfoResponse._();

  UpdateShippingListInfoResponse._();

  factory UpdateShippingListInfoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListInfoResponse()..mergeFromBuffer(data, registry);
  factory UpdateShippingListInfoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListInfoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingListInfoResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: UpdateShippingListInfoResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListInfoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListInfoResponse copyWith(
          void Function(UpdateShippingListInfoResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateShippingListInfoResponse))
          as UpdateShippingListInfoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingListInfoResponse() / UpdateShippingListInfoResponse.new instead')
  static UpdateShippingListInfoResponse create() =>
      UpdateShippingListInfoResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingListInfoResponse._();
  @$core.override
  UpdateShippingListInfoResponse createEmptyInstance() =>
      UpdateShippingListInfoResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingListInfoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingListInfoResponse>(
          UpdateShippingListInfoResponse.$_createMessage);
  static UpdateShippingListInfoResponse? _defaultInstance;
}

class DeleteShippingListRequest extends $pb.GeneratedMessage {
  factory DeleteShippingListRequest({
    $fixnum.Int64? id,
  }) {
    final result = DeleteShippingListRequest._();
    if (id != null) result.id = id;
    return result;
  }

  DeleteShippingListRequest._();

  factory DeleteShippingListRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShippingListRequest()..mergeFromBuffer(data, registry);
  factory DeleteShippingListRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShippingListRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteShippingListRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: DeleteShippingListRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShippingListRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShippingListRequest copyWith(
          void Function(DeleteShippingListRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteShippingListRequest))
          as DeleteShippingListRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteShippingListRequest() / DeleteShippingListRequest.new instead')
  static DeleteShippingListRequest create() => DeleteShippingListRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteShippingListRequest._();
  @$core.override
  DeleteShippingListRequest createEmptyInstance() =>
      DeleteShippingListRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteShippingListRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteShippingListRequest>(
          DeleteShippingListRequest.$_createMessage);
  static DeleteShippingListRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class DeleteShippingListResponse extends $pb.GeneratedMessage {
  factory DeleteShippingListResponse() => DeleteShippingListResponse._();

  DeleteShippingListResponse._();

  factory DeleteShippingListResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShippingListResponse()..mergeFromBuffer(data, registry);
  factory DeleteShippingListResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShippingListResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteShippingListResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: DeleteShippingListResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShippingListResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShippingListResponse copyWith(
          void Function(DeleteShippingListResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteShippingListResponse))
          as DeleteShippingListResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteShippingListResponse() / DeleteShippingListResponse.new instead')
  static DeleteShippingListResponse create() => DeleteShippingListResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteShippingListResponse._();
  @$core.override
  DeleteShippingListResponse createEmptyInstance() =>
      DeleteShippingListResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteShippingListResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteShippingListResponse>(
          DeleteShippingListResponse.$_createMessage);
  static DeleteShippingListResponse? _defaultInstance;
}

class UpdateShippingListItemRequest extends $pb.GeneratedMessage {
  factory UpdateShippingListItemRequest({
    $fixnum.Int64? id,
    $4.UpdateShippingItem? item,
  }) {
    final result = UpdateShippingListItemRequest._();
    if (id != null) result.id = id;
    if (item != null) result.item = item;
    return result;
  }

  UpdateShippingListItemRequest._();

  factory UpdateShippingListItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListItemRequest()..mergeFromBuffer(data, registry);
  factory UpdateShippingListItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingListItemRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: UpdateShippingListItemRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOM<$4.UpdateShippingItem>(2, _omitFieldNames ? '' : 'item',
        subBuilder: $4.UpdateShippingItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListItemRequest copyWith(
          void Function(UpdateShippingListItemRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateShippingListItemRequest))
          as UpdateShippingListItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingListItemRequest() / UpdateShippingListItemRequest.new instead')
  static UpdateShippingListItemRequest create() =>
      UpdateShippingListItemRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingListItemRequest._();
  @$core.override
  UpdateShippingListItemRequest createEmptyInstance() =>
      UpdateShippingListItemRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingListItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingListItemRequest>(
          UpdateShippingListItemRequest.$_createMessage);
  static UpdateShippingListItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $4.UpdateShippingItem get item => $_getN(1);
  @$pb.TagNumber(2)
  set item($4.UpdateShippingItem value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasItem() => $_has(1);
  @$pb.TagNumber(2)
  void clearItem() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.UpdateShippingItem ensureItem() => $_ensure(1);
}

class UpdateShippingListItemResponse extends $pb.GeneratedMessage {
  factory UpdateShippingListItemResponse() =>
      UpdateShippingListItemResponse._();

  UpdateShippingListItemResponse._();

  factory UpdateShippingListItemResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListItemResponse()..mergeFromBuffer(data, registry);
  factory UpdateShippingListItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingListItemResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingListItemResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: UpdateShippingListItemResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListItemResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingListItemResponse copyWith(
          void Function(UpdateShippingListItemResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateShippingListItemResponse))
          as UpdateShippingListItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingListItemResponse() / UpdateShippingListItemResponse.new instead')
  static UpdateShippingListItemResponse create() =>
      UpdateShippingListItemResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingListItemResponse._();
  @$core.override
  UpdateShippingListItemResponse createEmptyInstance() =>
      UpdateShippingListItemResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingListItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingListItemResponse>(
          UpdateShippingListItemResponse.$_createMessage);
  static UpdateShippingListItemResponse? _defaultInstance;
}

class RemoveShippingListItemRequest extends $pb.GeneratedMessage {
  factory RemoveShippingListItemRequest({
    $fixnum.Int64? id,
  }) {
    final result = RemoveShippingListItemRequest._();
    if (id != null) result.id = id;
    return result;
  }

  RemoveShippingListItemRequest._();

  factory RemoveShippingListItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemRequest()..mergeFromBuffer(data, registry);
  factory RemoveShippingListItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingListItemRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: RemoveShippingListItemRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemRequest copyWith(
          void Function(RemoveShippingListItemRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveShippingListItemRequest))
          as RemoveShippingListItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingListItemRequest() / RemoveShippingListItemRequest.new instead')
  static RemoveShippingListItemRequest create() =>
      RemoveShippingListItemRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingListItemRequest._();
  @$core.override
  RemoveShippingListItemRequest createEmptyInstance() =>
      RemoveShippingListItemRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingListItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveShippingListItemRequest>(
          RemoveShippingListItemRequest.$_createMessage);
  static RemoveShippingListItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class RemoveShippingListItemResponse extends $pb.GeneratedMessage {
  factory RemoveShippingListItemResponse() =>
      RemoveShippingListItemResponse._();

  RemoveShippingListItemResponse._();

  factory RemoveShippingListItemResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemResponse()..mergeFromBuffer(data, registry);
  factory RemoveShippingListItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingListItemResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: RemoveShippingListItemResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemResponse copyWith(
          void Function(RemoveShippingListItemResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveShippingListItemResponse))
          as RemoveShippingListItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingListItemResponse() / RemoveShippingListItemResponse.new instead')
  static RemoveShippingListItemResponse create() =>
      RemoveShippingListItemResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingListItemResponse._();
  @$core.override
  RemoveShippingListItemResponse createEmptyInstance() =>
      RemoveShippingListItemResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingListItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveShippingListItemResponse>(
          RemoveShippingListItemResponse.$_createMessage);
  static RemoveShippingListItemResponse? _defaultInstance;
}

class RemoveShippingListItemImageRequest extends $pb.GeneratedMessage {
  factory RemoveShippingListItemImageRequest({
    $fixnum.Int64? itemId,
    $fixnum.Int64? fileId,
  }) {
    final result = RemoveShippingListItemImageRequest._();
    if (itemId != null) result.itemId = itemId;
    if (fileId != null) result.fileId = fileId;
    return result;
  }

  RemoveShippingListItemImageRequest._();

  factory RemoveShippingListItemImageRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemImageRequest()..mergeFromBuffer(data, registry);
  factory RemoveShippingListItemImageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemImageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingListItemImageRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: RemoveShippingListItemImageRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'itemId')
    ..aInt64(2, _omitFieldNames ? '' : 'fileId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemImageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemImageRequest copyWith(
          void Function(RemoveShippingListItemImageRequest) updates) =>
      super.copyWith((message) =>
              updates(message as RemoveShippingListItemImageRequest))
          as RemoveShippingListItemImageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingListItemImageRequest() / RemoveShippingListItemImageRequest.new instead')
  static RemoveShippingListItemImageRequest create() =>
      RemoveShippingListItemImageRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingListItemImageRequest._();
  @$core.override
  RemoveShippingListItemImageRequest createEmptyInstance() =>
      RemoveShippingListItemImageRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingListItemImageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveShippingListItemImageRequest>(
          RemoveShippingListItemImageRequest.$_createMessage);
  static RemoveShippingListItemImageRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get itemId => $_getI64(0);
  @$pb.TagNumber(1)
  set itemId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get fileId => $_getI64(1);
  @$pb.TagNumber(2)
  set fileId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFileId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileId() => $_clearField(2);
}

class RemoveShippingListItemImageResponse extends $pb.GeneratedMessage {
  factory RemoveShippingListItemImageResponse() =>
      RemoveShippingListItemImageResponse._();

  RemoveShippingListItemImageResponse._();

  factory RemoveShippingListItemImageResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemImageResponse()..mergeFromBuffer(data, registry);
  factory RemoveShippingListItemImageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingListItemImageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingListItemImageResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.list.v1'),
      createEmptyInstance: RemoveShippingListItemImageResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemImageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingListItemImageResponse copyWith(
          void Function(RemoveShippingListItemImageResponse) updates) =>
      super.copyWith((message) =>
              updates(message as RemoveShippingListItemImageResponse))
          as RemoveShippingListItemImageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingListItemImageResponse() / RemoveShippingListItemImageResponse.new instead')
  static RemoveShippingListItemImageResponse create() =>
      RemoveShippingListItemImageResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingListItemImageResponse._();
  @$core.override
  RemoveShippingListItemImageResponse createEmptyInstance() =>
      RemoveShippingListItemImageResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingListItemImageResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              RemoveShippingListItemImageResponse>(
          RemoveShippingListItemImageResponse.$_createMessage);
  static RemoveShippingListItemImageResponse? _defaultInstance;
}

class ShippingListServiceApi {
  final $pb.RpcClient _client;

  ShippingListServiceApi(this._client);

  $async.Future<ListShippingListsResponse> listShippingLists(
          $pb.ClientContext? ctx, ListShippingListsRequest request) =>
      _client.invoke<ListShippingListsResponse>(ctx, 'ShippingListService',
          'ListShippingLists', request, ListShippingListsResponse());
  $async.Future<GetShippingListResponse> getShippingList(
          $pb.ClientContext? ctx, GetShippingListRequest request) =>
      _client.invoke<GetShippingListResponse>(ctx, 'ShippingListService',
          'GetShippingList', request, GetShippingListResponse());
  $async.Future<CreateShippingListResponse> createShippingList(
          $pb.ClientContext? ctx, CreateShippingListRequest request) =>
      _client.invoke<CreateShippingListResponse>(ctx, 'ShippingListService',
          'CreateShippingList', request, CreateShippingListResponse());
  $async.Future<UpdateShippingListInfoResponse> updateShippingListInfo(
          $pb.ClientContext? ctx, UpdateShippingListInfoRequest request) =>
      _client.invoke<UpdateShippingListInfoResponse>(ctx, 'ShippingListService',
          'UpdateShippingListInfo', request, UpdateShippingListInfoResponse());
  $async.Future<DeleteShippingListResponse> deleteShippingList(
          $pb.ClientContext? ctx, DeleteShippingListRequest request) =>
      _client.invoke<DeleteShippingListResponse>(ctx, 'ShippingListService',
          'DeleteShippingList', request, DeleteShippingListResponse());
  $async.Future<UpdateShippingListItemResponse> updateShippingListItem(
          $pb.ClientContext? ctx, UpdateShippingListItemRequest request) =>
      _client.invoke<UpdateShippingListItemResponse>(ctx, 'ShippingListService',
          'UpdateShippingListItem', request, UpdateShippingListItemResponse());
  $async.Future<RemoveShippingListItemResponse> removeShippingListItem(
          $pb.ClientContext? ctx, RemoveShippingListItemRequest request) =>
      _client.invoke<RemoveShippingListItemResponse>(ctx, 'ShippingListService',
          'RemoveShippingListItem', request, RemoveShippingListItemResponse());
  $async.Future<RemoveShippingListItemImageResponse>
      removeShippingListItemImage($pb.ClientContext? ctx,
              RemoveShippingListItemImageRequest request) =>
          _client.invoke<RemoveShippingListItemImageResponse>(
              ctx,
              'ShippingListService',
              'RemoveShippingListItemImage',
              request,
              RemoveShippingListItemImageResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
