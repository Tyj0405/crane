// This is a generated file - do not edit.
//
// Generated from harbour/shipping/movement/v1/service.proto.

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
import '../../../types/v1/shipping.pbenum.dart' as $5;
import '../../common/v1/update_shipping_item.pb.dart' as $4;
import 'get_shipping_movement.pb.dart' as $1;
import 'process_shipping_movement.pb.dart' as $2;
import 'update_shipping_movement_info.pb.dart' as $3;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListShippingMovementsRequest extends $pb.GeneratedMessage {
  factory ListShippingMovementsRequest({
    $core.Iterable<$fixnum.Int64>? id,
    $core.Iterable<$fixnum.Int64>? portId,
    $core.Iterable<$fixnum.Int64>? companyId,
    $core.Iterable<$fixnum.Int64>? shippingCompanyId,
    $core.Iterable<$fixnum.Int64>? cargoId,
    $core.Iterable<$fixnum.Int64>? vesselId,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListShippingMovementsRequest._();
    if (id != null) result.id.addAll(id);
    if (portId != null) result.portId.addAll(portId);
    if (companyId != null) result.companyId.addAll(companyId);
    if (shippingCompanyId != null)
      result.shippingCompanyId.addAll(shippingCompanyId);
    if (cargoId != null) result.cargoId.addAll(cargoId);
    if (vesselId != null) result.vesselId.addAll(vesselId);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListShippingMovementsRequest._();

  factory ListShippingMovementsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingMovementsRequest()..mergeFromBuffer(data, registry);
  factory ListShippingMovementsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingMovementsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListShippingMovementsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: ListShippingMovementsRequest.$_createMessage)
    ..p<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'portId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'companyId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'shippingCompanyId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(5, _omitFieldNames ? '' : 'cargoId', $pb.PbFieldType.K6)
    ..p<$fixnum.Int64>(6, _omitFieldNames ? '' : 'vesselId', $pb.PbFieldType.K6)
    ..aOM<$0.PaginationRequest>(7, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingMovementsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingMovementsRequest copyWith(
          void Function(ListShippingMovementsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListShippingMovementsRequest))
          as ListShippingMovementsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListShippingMovementsRequest() / ListShippingMovementsRequest.new instead')
  static ListShippingMovementsRequest create() =>
      ListShippingMovementsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListShippingMovementsRequest._();
  @$core.override
  ListShippingMovementsRequest createEmptyInstance() =>
      ListShippingMovementsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListShippingMovementsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListShippingMovementsRequest>(
          ListShippingMovementsRequest.$_createMessage);
  static ListShippingMovementsRequest? _defaultInstance;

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

  @$pb.TagNumber(6)
  $pb.PbList<$fixnum.Int64> get vesselId => $_getList(5);

  @$pb.TagNumber(7)
  $0.PaginationRequest get pagination => $_getN(6);
  @$pb.TagNumber(7)
  set pagination($0.PaginationRequest value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPagination() => $_has(6);
  @$pb.TagNumber(7)
  void clearPagination() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.PaginationRequest ensurePagination() => $_ensure(6);
}

class ListShippingMovementsResponse extends $pb.GeneratedMessage {
  factory ListShippingMovementsResponse({
    $core.Iterable<$1.ShippingMovementSummary>? results,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListShippingMovementsResponse._();
    if (results != null) result.results.addAll(results);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListShippingMovementsResponse._();

  factory ListShippingMovementsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingMovementsResponse()..mergeFromBuffer(data, registry);
  factory ListShippingMovementsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShippingMovementsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListShippingMovementsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: ListShippingMovementsResponse.$_createMessage)
    ..pPM<$1.ShippingMovementSummary>(1, _omitFieldNames ? '' : 'results',
        subBuilder: $1.ShippingMovementSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingMovementsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShippingMovementsResponse copyWith(
          void Function(ListShippingMovementsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListShippingMovementsResponse))
          as ListShippingMovementsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListShippingMovementsResponse() / ListShippingMovementsResponse.new instead')
  static ListShippingMovementsResponse create() =>
      ListShippingMovementsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListShippingMovementsResponse._();
  @$core.override
  ListShippingMovementsResponse createEmptyInstance() =>
      ListShippingMovementsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListShippingMovementsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListShippingMovementsResponse>(
          ListShippingMovementsResponse.$_createMessage);
  static ListShippingMovementsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.ShippingMovementSummary> get results => $_getList(0);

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

class ProgressShippingMovementRequest extends $pb.GeneratedMessage {
  factory ProgressShippingMovementRequest({
    $fixnum.Int64? shippingListId,
    $5.ShippingMovementType? movementType,
    $fixnum.Int64? vesselId,
    $core.String? remarks,
    $core.Iterable<$2.AttachedShippingMovementItem>? items,
  }) {
    final result = ProgressShippingMovementRequest._();
    if (shippingListId != null) result.shippingListId = shippingListId;
    if (movementType != null) result.movementType = movementType;
    if (vesselId != null) result.vesselId = vesselId;
    if (remarks != null) result.remarks = remarks;
    if (items != null) result.items.addAll(items);
    return result;
  }

  ProgressShippingMovementRequest._();

  factory ProgressShippingMovementRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProgressShippingMovementRequest()..mergeFromBuffer(data, registry);
  factory ProgressShippingMovementRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProgressShippingMovementRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProgressShippingMovementRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: ProgressShippingMovementRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'shippingListId')
    ..aE<$5.ShippingMovementType>(2, _omitFieldNames ? '' : 'movementType',
        enumValues: $5.ShippingMovementType.values)
    ..aInt64(3, _omitFieldNames ? '' : 'vesselId')
    ..aOS(4, _omitFieldNames ? '' : 'remarks')
    ..pPM<$2.AttachedShippingMovementItem>(5, _omitFieldNames ? '' : 'items',
        subBuilder: $2.AttachedShippingMovementItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProgressShippingMovementRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProgressShippingMovementRequest copyWith(
          void Function(ProgressShippingMovementRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ProgressShippingMovementRequest))
          as ProgressShippingMovementRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ProgressShippingMovementRequest() / ProgressShippingMovementRequest.new instead')
  static ProgressShippingMovementRequest create() =>
      ProgressShippingMovementRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ProgressShippingMovementRequest._();
  @$core.override
  ProgressShippingMovementRequest createEmptyInstance() =>
      ProgressShippingMovementRequest._();
  @$core.pragma('dart2js:noInline')
  static ProgressShippingMovementRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProgressShippingMovementRequest>(
          ProgressShippingMovementRequest.$_createMessage);
  static ProgressShippingMovementRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get shippingListId => $_getI64(0);
  @$pb.TagNumber(1)
  set shippingListId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShippingListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearShippingListId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.ShippingMovementType get movementType => $_getN(1);
  @$pb.TagNumber(2)
  set movementType($5.ShippingMovementType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMovementType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMovementType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get vesselId => $_getI64(2);
  @$pb.TagNumber(3)
  set vesselId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVesselId() => $_has(2);
  @$pb.TagNumber(3)
  void clearVesselId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get remarks => $_getSZ(3);
  @$pb.TagNumber(4)
  set remarks($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRemarks() => $_has(3);
  @$pb.TagNumber(4)
  void clearRemarks() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$2.AttachedShippingMovementItem> get items => $_getList(4);
}

class ProgressShippingMovementResponse extends $pb.GeneratedMessage {
  factory ProgressShippingMovementResponse() =>
      ProgressShippingMovementResponse._();

  ProgressShippingMovementResponse._();

  factory ProgressShippingMovementResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProgressShippingMovementResponse()..mergeFromBuffer(data, registry);
  factory ProgressShippingMovementResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProgressShippingMovementResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProgressShippingMovementResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: ProgressShippingMovementResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProgressShippingMovementResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProgressShippingMovementResponse copyWith(
          void Function(ProgressShippingMovementResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ProgressShippingMovementResponse))
          as ProgressShippingMovementResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ProgressShippingMovementResponse() / ProgressShippingMovementResponse.new instead')
  static ProgressShippingMovementResponse create() =>
      ProgressShippingMovementResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ProgressShippingMovementResponse._();
  @$core.override
  ProgressShippingMovementResponse createEmptyInstance() =>
      ProgressShippingMovementResponse._();
  @$core.pragma('dart2js:noInline')
  static ProgressShippingMovementResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProgressShippingMovementResponse>(
          ProgressShippingMovementResponse.$_createMessage);
  static ProgressShippingMovementResponse? _defaultInstance;
}

class UpdateShippingMovementInfoRequest extends $pb.GeneratedMessage {
  factory UpdateShippingMovementInfoRequest({
    $fixnum.Int64? shippingListId,
    $5.ShippingMovementType? movementType,
    $3.UpdateShippingMovementInfo? info,
  }) {
    final result = UpdateShippingMovementInfoRequest._();
    if (shippingListId != null) result.shippingListId = shippingListId;
    if (movementType != null) result.movementType = movementType;
    if (info != null) result.info = info;
    return result;
  }

  UpdateShippingMovementInfoRequest._();

  factory UpdateShippingMovementInfoRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementInfoRequest()..mergeFromBuffer(data, registry);
  factory UpdateShippingMovementInfoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementInfoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingMovementInfoRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: UpdateShippingMovementInfoRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'shippingListId')
    ..aE<$5.ShippingMovementType>(2, _omitFieldNames ? '' : 'movementType',
        enumValues: $5.ShippingMovementType.values)
    ..aOM<$3.UpdateShippingMovementInfo>(3, _omitFieldNames ? '' : 'info',
        subBuilder: $3.UpdateShippingMovementInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementInfoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementInfoRequest copyWith(
          void Function(UpdateShippingMovementInfoRequest) updates) =>
      super.copyWith((message) =>
              updates(message as UpdateShippingMovementInfoRequest))
          as UpdateShippingMovementInfoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingMovementInfoRequest() / UpdateShippingMovementInfoRequest.new instead')
  static UpdateShippingMovementInfoRequest create() =>
      UpdateShippingMovementInfoRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingMovementInfoRequest._();
  @$core.override
  UpdateShippingMovementInfoRequest createEmptyInstance() =>
      UpdateShippingMovementInfoRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingMovementInfoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingMovementInfoRequest>(
          UpdateShippingMovementInfoRequest.$_createMessage);
  static UpdateShippingMovementInfoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get shippingListId => $_getI64(0);
  @$pb.TagNumber(1)
  set shippingListId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShippingListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearShippingListId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.ShippingMovementType get movementType => $_getN(1);
  @$pb.TagNumber(2)
  set movementType($5.ShippingMovementType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMovementType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMovementType() => $_clearField(2);

  @$pb.TagNumber(3)
  $3.UpdateShippingMovementInfo get info => $_getN(2);
  @$pb.TagNumber(3)
  set info($3.UpdateShippingMovementInfo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasInfo() => $_has(2);
  @$pb.TagNumber(3)
  void clearInfo() => $_clearField(3);
  @$pb.TagNumber(3)
  $3.UpdateShippingMovementInfo ensureInfo() => $_ensure(2);
}

class UpdateShippingMovementInfoResponse extends $pb.GeneratedMessage {
  factory UpdateShippingMovementInfoResponse() =>
      UpdateShippingMovementInfoResponse._();

  UpdateShippingMovementInfoResponse._();

  factory UpdateShippingMovementInfoResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementInfoResponse()..mergeFromBuffer(data, registry);
  factory UpdateShippingMovementInfoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementInfoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingMovementInfoResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: UpdateShippingMovementInfoResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementInfoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementInfoResponse copyWith(
          void Function(UpdateShippingMovementInfoResponse) updates) =>
      super.copyWith((message) =>
              updates(message as UpdateShippingMovementInfoResponse))
          as UpdateShippingMovementInfoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingMovementInfoResponse() / UpdateShippingMovementInfoResponse.new instead')
  static UpdateShippingMovementInfoResponse create() =>
      UpdateShippingMovementInfoResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingMovementInfoResponse._();
  @$core.override
  UpdateShippingMovementInfoResponse createEmptyInstance() =>
      UpdateShippingMovementInfoResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingMovementInfoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingMovementInfoResponse>(
          UpdateShippingMovementInfoResponse.$_createMessage);
  static UpdateShippingMovementInfoResponse? _defaultInstance;
}

class RemoveShippingMovementRequest extends $pb.GeneratedMessage {
  factory RemoveShippingMovementRequest({
    $fixnum.Int64? shippingListId,
    $5.ShippingMovementType? movementType,
  }) {
    final result = RemoveShippingMovementRequest._();
    if (shippingListId != null) result.shippingListId = shippingListId;
    if (movementType != null) result.movementType = movementType;
    return result;
  }

  RemoveShippingMovementRequest._();

  factory RemoveShippingMovementRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementRequest()..mergeFromBuffer(data, registry);
  factory RemoveShippingMovementRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingMovementRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: RemoveShippingMovementRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'shippingListId')
    ..aE<$5.ShippingMovementType>(2, _omitFieldNames ? '' : 'movementType',
        enumValues: $5.ShippingMovementType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementRequest copyWith(
          void Function(RemoveShippingMovementRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveShippingMovementRequest))
          as RemoveShippingMovementRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingMovementRequest() / RemoveShippingMovementRequest.new instead')
  static RemoveShippingMovementRequest create() =>
      RemoveShippingMovementRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingMovementRequest._();
  @$core.override
  RemoveShippingMovementRequest createEmptyInstance() =>
      RemoveShippingMovementRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingMovementRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveShippingMovementRequest>(
          RemoveShippingMovementRequest.$_createMessage);
  static RemoveShippingMovementRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get shippingListId => $_getI64(0);
  @$pb.TagNumber(1)
  set shippingListId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShippingListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearShippingListId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.ShippingMovementType get movementType => $_getN(1);
  @$pb.TagNumber(2)
  set movementType($5.ShippingMovementType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMovementType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMovementType() => $_clearField(2);
}

class RemoveShippingMovementResponse extends $pb.GeneratedMessage {
  factory RemoveShippingMovementResponse() =>
      RemoveShippingMovementResponse._();

  RemoveShippingMovementResponse._();

  factory RemoveShippingMovementResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementResponse()..mergeFromBuffer(data, registry);
  factory RemoveShippingMovementResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingMovementResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: RemoveShippingMovementResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementResponse copyWith(
          void Function(RemoveShippingMovementResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveShippingMovementResponse))
          as RemoveShippingMovementResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingMovementResponse() / RemoveShippingMovementResponse.new instead')
  static RemoveShippingMovementResponse create() =>
      RemoveShippingMovementResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingMovementResponse._();
  @$core.override
  RemoveShippingMovementResponse createEmptyInstance() =>
      RemoveShippingMovementResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingMovementResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveShippingMovementResponse>(
          RemoveShippingMovementResponse.$_createMessage);
  static RemoveShippingMovementResponse? _defaultInstance;
}

class UpdateShippingMovementItemRequest extends $pb.GeneratedMessage {
  factory UpdateShippingMovementItemRequest({
    $fixnum.Int64? id,
    $5.ShippingMovementType? movementType,
    $4.UpdateShippingItem? item,
  }) {
    final result = UpdateShippingMovementItemRequest._();
    if (id != null) result.id = id;
    if (movementType != null) result.movementType = movementType;
    if (item != null) result.item = item;
    return result;
  }

  UpdateShippingMovementItemRequest._();

  factory UpdateShippingMovementItemRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementItemRequest()..mergeFromBuffer(data, registry);
  factory UpdateShippingMovementItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingMovementItemRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: UpdateShippingMovementItemRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aE<$5.ShippingMovementType>(2, _omitFieldNames ? '' : 'movementType',
        enumValues: $5.ShippingMovementType.values)
    ..aOM<$4.UpdateShippingItem>(3, _omitFieldNames ? '' : 'item',
        subBuilder: $4.UpdateShippingItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementItemRequest copyWith(
          void Function(UpdateShippingMovementItemRequest) updates) =>
      super.copyWith((message) =>
              updates(message as UpdateShippingMovementItemRequest))
          as UpdateShippingMovementItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingMovementItemRequest() / UpdateShippingMovementItemRequest.new instead')
  static UpdateShippingMovementItemRequest create() =>
      UpdateShippingMovementItemRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingMovementItemRequest._();
  @$core.override
  UpdateShippingMovementItemRequest createEmptyInstance() =>
      UpdateShippingMovementItemRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingMovementItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingMovementItemRequest>(
          UpdateShippingMovementItemRequest.$_createMessage);
  static UpdateShippingMovementItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.ShippingMovementType get movementType => $_getN(1);
  @$pb.TagNumber(2)
  set movementType($5.ShippingMovementType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMovementType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMovementType() => $_clearField(2);

  @$pb.TagNumber(3)
  $4.UpdateShippingItem get item => $_getN(2);
  @$pb.TagNumber(3)
  set item($4.UpdateShippingItem value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasItem() => $_has(2);
  @$pb.TagNumber(3)
  void clearItem() => $_clearField(3);
  @$pb.TagNumber(3)
  $4.UpdateShippingItem ensureItem() => $_ensure(2);
}

class UpdateShippingMovementItemResponse extends $pb.GeneratedMessage {
  factory UpdateShippingMovementItemResponse() =>
      UpdateShippingMovementItemResponse._();

  UpdateShippingMovementItemResponse._();

  factory UpdateShippingMovementItemResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementItemResponse()..mergeFromBuffer(data, registry);
  factory UpdateShippingMovementItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateShippingMovementItemResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateShippingMovementItemResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: UpdateShippingMovementItemResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementItemResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateShippingMovementItemResponse copyWith(
          void Function(UpdateShippingMovementItemResponse) updates) =>
      super.copyWith((message) =>
              updates(message as UpdateShippingMovementItemResponse))
          as UpdateShippingMovementItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateShippingMovementItemResponse() / UpdateShippingMovementItemResponse.new instead')
  static UpdateShippingMovementItemResponse create() =>
      UpdateShippingMovementItemResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateShippingMovementItemResponse._();
  @$core.override
  UpdateShippingMovementItemResponse createEmptyInstance() =>
      UpdateShippingMovementItemResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateShippingMovementItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateShippingMovementItemResponse>(
          UpdateShippingMovementItemResponse.$_createMessage);
  static UpdateShippingMovementItemResponse? _defaultInstance;
}

class RemoveShippingMovementItemRequest extends $pb.GeneratedMessage {
  factory RemoveShippingMovementItemRequest({
    $fixnum.Int64? id,
    $5.ShippingMovementType? movementType,
  }) {
    final result = RemoveShippingMovementItemRequest._();
    if (id != null) result.id = id;
    if (movementType != null) result.movementType = movementType;
    return result;
  }

  RemoveShippingMovementItemRequest._();

  factory RemoveShippingMovementItemRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemRequest()..mergeFromBuffer(data, registry);
  factory RemoveShippingMovementItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingMovementItemRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: RemoveShippingMovementItemRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aE<$5.ShippingMovementType>(2, _omitFieldNames ? '' : 'movementType',
        enumValues: $5.ShippingMovementType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemRequest copyWith(
          void Function(RemoveShippingMovementItemRequest) updates) =>
      super.copyWith((message) =>
              updates(message as RemoveShippingMovementItemRequest))
          as RemoveShippingMovementItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingMovementItemRequest() / RemoveShippingMovementItemRequest.new instead')
  static RemoveShippingMovementItemRequest create() =>
      RemoveShippingMovementItemRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingMovementItemRequest._();
  @$core.override
  RemoveShippingMovementItemRequest createEmptyInstance() =>
      RemoveShippingMovementItemRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingMovementItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveShippingMovementItemRequest>(
          RemoveShippingMovementItemRequest.$_createMessage);
  static RemoveShippingMovementItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.ShippingMovementType get movementType => $_getN(1);
  @$pb.TagNumber(2)
  set movementType($5.ShippingMovementType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMovementType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMovementType() => $_clearField(2);
}

class RemoveShippingMovementItemResponse extends $pb.GeneratedMessage {
  factory RemoveShippingMovementItemResponse() =>
      RemoveShippingMovementItemResponse._();

  RemoveShippingMovementItemResponse._();

  factory RemoveShippingMovementItemResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemResponse()..mergeFromBuffer(data, registry);
  factory RemoveShippingMovementItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingMovementItemResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance: RemoveShippingMovementItemResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemResponse copyWith(
          void Function(RemoveShippingMovementItemResponse) updates) =>
      super.copyWith((message) =>
              updates(message as RemoveShippingMovementItemResponse))
          as RemoveShippingMovementItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingMovementItemResponse() / RemoveShippingMovementItemResponse.new instead')
  static RemoveShippingMovementItemResponse create() =>
      RemoveShippingMovementItemResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingMovementItemResponse._();
  @$core.override
  RemoveShippingMovementItemResponse createEmptyInstance() =>
      RemoveShippingMovementItemResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingMovementItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveShippingMovementItemResponse>(
          RemoveShippingMovementItemResponse.$_createMessage);
  static RemoveShippingMovementItemResponse? _defaultInstance;
}

class RemoveShippingMovementItemImageRequest extends $pb.GeneratedMessage {
  factory RemoveShippingMovementItemImageRequest({
    $fixnum.Int64? itemId,
    $fixnum.Int64? fileId,
    $5.ShippingMovementType? movementType,
  }) {
    final result = RemoveShippingMovementItemImageRequest._();
    if (itemId != null) result.itemId = itemId;
    if (fileId != null) result.fileId = fileId;
    if (movementType != null) result.movementType = movementType;
    return result;
  }

  RemoveShippingMovementItemImageRequest._();

  factory RemoveShippingMovementItemImageRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemImageRequest()..mergeFromBuffer(data, registry);
  factory RemoveShippingMovementItemImageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemImageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingMovementItemImageRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance:
          RemoveShippingMovementItemImageRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'itemId')
    ..aInt64(2, _omitFieldNames ? '' : 'fileId')
    ..aE<$5.ShippingMovementType>(3, _omitFieldNames ? '' : 'movementType',
        enumValues: $5.ShippingMovementType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemImageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemImageRequest copyWith(
          void Function(RemoveShippingMovementItemImageRequest) updates) =>
      super.copyWith((message) =>
              updates(message as RemoveShippingMovementItemImageRequest))
          as RemoveShippingMovementItemImageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingMovementItemImageRequest() / RemoveShippingMovementItemImageRequest.new instead')
  static RemoveShippingMovementItemImageRequest create() =>
      RemoveShippingMovementItemImageRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingMovementItemImageRequest._();
  @$core.override
  RemoveShippingMovementItemImageRequest createEmptyInstance() =>
      RemoveShippingMovementItemImageRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingMovementItemImageRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              RemoveShippingMovementItemImageRequest>(
          RemoveShippingMovementItemImageRequest.$_createMessage);
  static RemoveShippingMovementItemImageRequest? _defaultInstance;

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

  @$pb.TagNumber(3)
  $5.ShippingMovementType get movementType => $_getN(2);
  @$pb.TagNumber(3)
  set movementType($5.ShippingMovementType value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMovementType() => $_has(2);
  @$pb.TagNumber(3)
  void clearMovementType() => $_clearField(3);
}

class RemoveShippingMovementItemImageResponse extends $pb.GeneratedMessage {
  factory RemoveShippingMovementItemImageResponse() =>
      RemoveShippingMovementItemImageResponse._();

  RemoveShippingMovementItemImageResponse._();

  factory RemoveShippingMovementItemImageResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemImageResponse()
        ..mergeFromBuffer(data, registry);
  factory RemoveShippingMovementItemImageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveShippingMovementItemImageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveShippingMovementItemImageResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'harbour.shipping.movement.v1'),
      createEmptyInstance:
          RemoveShippingMovementItemImageResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemImageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveShippingMovementItemImageResponse copyWith(
          void Function(RemoveShippingMovementItemImageResponse) updates) =>
      super.copyWith((message) =>
              updates(message as RemoveShippingMovementItemImageResponse))
          as RemoveShippingMovementItemImageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveShippingMovementItemImageResponse() / RemoveShippingMovementItemImageResponse.new instead')
  static RemoveShippingMovementItemImageResponse create() =>
      RemoveShippingMovementItemImageResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveShippingMovementItemImageResponse._();
  @$core.override
  RemoveShippingMovementItemImageResponse createEmptyInstance() =>
      RemoveShippingMovementItemImageResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveShippingMovementItemImageResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              RemoveShippingMovementItemImageResponse>(
          RemoveShippingMovementItemImageResponse.$_createMessage);
  static RemoveShippingMovementItemImageResponse? _defaultInstance;
}

class ShippingMovementServiceApi {
  final $pb.RpcClient _client;

  ShippingMovementServiceApi(this._client);

  $async.Future<ListShippingMovementsResponse> listShippingMovements(
          $pb.ClientContext? ctx, ListShippingMovementsRequest request) =>
      _client.invoke<ListShippingMovementsResponse>(
          ctx,
          'ShippingMovementService',
          'ListShippingMovements',
          request,
          ListShippingMovementsResponse());
  $async.Future<ProgressShippingMovementResponse> progressShippingMovement(
          $pb.ClientContext? ctx, ProgressShippingMovementRequest request) =>
      _client.invoke<ProgressShippingMovementResponse>(
          ctx,
          'ShippingMovementService',
          'ProgressShippingMovement',
          request,
          ProgressShippingMovementResponse());
  $async.Future<UpdateShippingMovementInfoResponse> updateShippingMovementInfo(
          $pb.ClientContext? ctx, UpdateShippingMovementInfoRequest request) =>
      _client.invoke<UpdateShippingMovementInfoResponse>(
          ctx,
          'ShippingMovementService',
          'UpdateShippingMovementInfo',
          request,
          UpdateShippingMovementInfoResponse());
  $async.Future<RemoveShippingMovementResponse> removeShippingMovement(
          $pb.ClientContext? ctx, RemoveShippingMovementRequest request) =>
      _client.invoke<RemoveShippingMovementResponse>(
          ctx,
          'ShippingMovementService',
          'RemoveShippingMovement',
          request,
          RemoveShippingMovementResponse());
  $async.Future<UpdateShippingMovementItemResponse> updateShippingMovementItem(
          $pb.ClientContext? ctx, UpdateShippingMovementItemRequest request) =>
      _client.invoke<UpdateShippingMovementItemResponse>(
          ctx,
          'ShippingMovementService',
          'UpdateShippingMovementItem',
          request,
          UpdateShippingMovementItemResponse());
  $async.Future<RemoveShippingMovementItemResponse> removeShippingMovementItem(
          $pb.ClientContext? ctx, RemoveShippingMovementItemRequest request) =>
      _client.invoke<RemoveShippingMovementItemResponse>(
          ctx,
          'ShippingMovementService',
          'RemoveShippingMovementItem',
          request,
          RemoveShippingMovementItemResponse());
  $async.Future<RemoveShippingMovementItemImageResponse>
      removeShippingMovementItemImage($pb.ClientContext? ctx,
              RemoveShippingMovementItemImageRequest request) =>
          _client.invoke<RemoveShippingMovementItemImageResponse>(
              ctx,
              'ShippingMovementService',
              'RemoveShippingMovementItemImage',
              request,
              RemoveShippingMovementItemImageResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
