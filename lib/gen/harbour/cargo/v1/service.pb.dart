// This is a generated file - do not edit.
//
// Generated from harbour/cargo/v1/service.proto.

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

import '../../types/v1/cargo.pb.dart' as $4;
import '../../types/v1/pagination.pb.dart' as $0;
import 'create_cargo.pb.dart' as $2;
import 'get_cargo.pb.dart' as $1;
import 'update_cargo.pb.dart' as $3;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ListCargosRequest extends $pb.GeneratedMessage {
  factory ListCargosRequest({
    $core.String? query,
    $fixnum.Int64? unitOfMeasureId,
    $fixnum.Int64? companyId,
    $fixnum.Int64? vesselId,
    $fixnum.Int64? containerId,
    $4.CargoMovementStage? latestStage,
    $0.PaginationRequest? pagination,
  }) {
    final result = ListCargosRequest._();
    if (query != null) result.query = query;
    if (unitOfMeasureId != null) result.unitOfMeasureId = unitOfMeasureId;
    if (companyId != null) result.companyId = companyId;
    if (vesselId != null) result.vesselId = vesselId;
    if (containerId != null) result.containerId = containerId;
    if (latestStage != null) result.latestStage = latestStage;
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListCargosRequest._();

  factory ListCargosRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCargosRequest()..mergeFromBuffer(data, registry);
  factory ListCargosRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCargosRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCargosRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: ListCargosRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..aInt64(2, _omitFieldNames ? '' : 'unitOfMeasureId')
    ..aInt64(3, _omitFieldNames ? '' : 'companyId')
    ..aInt64(4, _omitFieldNames ? '' : 'vesselId')
    ..aInt64(5, _omitFieldNames ? '' : 'containerId')
    ..aE<$4.CargoMovementStage>(6, _omitFieldNames ? '' : 'latestStage',
        enumValues: $4.CargoMovementStage.values)
    ..aOM<$0.PaginationRequest>(7, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCargosRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCargosRequest copyWith(void Function(ListCargosRequest) updates) =>
      super.copyWith((message) => updates(message as ListCargosRequest))
          as ListCargosRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListCargosRequest() / ListCargosRequest.new instead')
  static ListCargosRequest create() => ListCargosRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListCargosRequest._();
  @$core.override
  ListCargosRequest createEmptyInstance() => ListCargosRequest._();
  @$core.pragma('dart2js:noInline')
  static ListCargosRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListCargosRequest>(
          ListCargosRequest.$_createMessage);
  static ListCargosRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get unitOfMeasureId => $_getI64(1);
  @$pb.TagNumber(2)
  set unitOfMeasureId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnitOfMeasureId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnitOfMeasureId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get companyId => $_getI64(2);
  @$pb.TagNumber(3)
  set companyId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCompanyId() => $_has(2);
  @$pb.TagNumber(3)
  void clearCompanyId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get vesselId => $_getI64(3);
  @$pb.TagNumber(4)
  set vesselId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVesselId() => $_has(3);
  @$pb.TagNumber(4)
  void clearVesselId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get containerId => $_getI64(4);
  @$pb.TagNumber(5)
  set containerId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContainerId() => $_has(4);
  @$pb.TagNumber(5)
  void clearContainerId() => $_clearField(5);

  /// A derived filter. Cargo has no status column in the database.
  @$pb.TagNumber(6)
  $4.CargoMovementStage get latestStage => $_getN(5);
  @$pb.TagNumber(6)
  set latestStage($4.CargoMovementStage value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasLatestStage() => $_has(5);
  @$pb.TagNumber(6)
  void clearLatestStage() => $_clearField(6);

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

class ListCargosResponse extends $pb.GeneratedMessage {
  factory ListCargosResponse({
    $core.Iterable<$1.CargoSummary>? cargos,
    $0.PaginationResponse? pagination,
  }) {
    final result = ListCargosResponse._();
    if (cargos != null) result.cargos.addAll(cargos);
    if (pagination != null) result.pagination = pagination;
    return result;
  }

  ListCargosResponse._();

  factory ListCargosResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCargosResponse()..mergeFromBuffer(data, registry);
  factory ListCargosResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCargosResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCargosResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: ListCargosResponse.$_createMessage)
    ..pPM<$1.CargoSummary>(1, _omitFieldNames ? '' : 'cargos',
        subBuilder: $1.CargoSummary.$_createMessage)
    ..aOM<$0.PaginationResponse>(2, _omitFieldNames ? '' : 'pagination',
        subBuilder: $0.PaginationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCargosResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCargosResponse copyWith(void Function(ListCargosResponse) updates) =>
      super.copyWith((message) => updates(message as ListCargosResponse))
          as ListCargosResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListCargosResponse() / ListCargosResponse.new instead')
  static ListCargosResponse create() => ListCargosResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListCargosResponse._();
  @$core.override
  ListCargosResponse createEmptyInstance() => ListCargosResponse._();
  @$core.pragma('dart2js:noInline')
  static ListCargosResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCargosResponse>(
          ListCargosResponse.$_createMessage);
  static ListCargosResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$1.CargoSummary> get cargos => $_getList(0);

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

class GetCargoRequest extends $pb.GeneratedMessage {
  factory GetCargoRequest({
    $fixnum.Int64? cargoId,
  }) {
    final result = GetCargoRequest._();
    if (cargoId != null) result.cargoId = cargoId;
    return result;
  }

  GetCargoRequest._();

  factory GetCargoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetCargoRequest()..mergeFromBuffer(data, registry);
  factory GetCargoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetCargoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCargoRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: GetCargoRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'cargoId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCargoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCargoRequest copyWith(void Function(GetCargoRequest) updates) =>
      super.copyWith((message) => updates(message as GetCargoRequest))
          as GetCargoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetCargoRequest() / GetCargoRequest.new instead')
  static GetCargoRequest create() => GetCargoRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetCargoRequest._();
  @$core.override
  GetCargoRequest createEmptyInstance() => GetCargoRequest._();
  @$core.pragma('dart2js:noInline')
  static GetCargoRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetCargoRequest>(
          GetCargoRequest.$_createMessage);
  static GetCargoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get cargoId => $_getI64(0);
  @$pb.TagNumber(1)
  set cargoId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCargoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCargoId() => $_clearField(1);
}

class GetCargoResponse extends $pb.GeneratedMessage {
  factory GetCargoResponse({
    $1.CargoDetails? details,
  }) {
    final result = GetCargoResponse._();
    if (details != null) result.details = details;
    return result;
  }

  GetCargoResponse._();

  factory GetCargoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetCargoResponse()..mergeFromBuffer(data, registry);
  factory GetCargoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetCargoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCargoResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: GetCargoResponse.$_createMessage)
    ..aOM<$1.CargoDetails>(1, _omitFieldNames ? '' : 'details',
        subBuilder: $1.CargoDetails.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCargoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCargoResponse copyWith(void Function(GetCargoResponse) updates) =>
      super.copyWith((message) => updates(message as GetCargoResponse))
          as GetCargoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetCargoResponse() / GetCargoResponse.new instead')
  static GetCargoResponse create() => GetCargoResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetCargoResponse._();
  @$core.override
  GetCargoResponse createEmptyInstance() => GetCargoResponse._();
  @$core.pragma('dart2js:noInline')
  static GetCargoResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetCargoResponse>(
          GetCargoResponse.$_createMessage);
  static GetCargoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.CargoDetails get details => $_getN(0);
  @$pb.TagNumber(1)
  set details($1.CargoDetails value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetails() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetails() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.CargoDetails ensureDetails() => $_ensure(0);
}

class CreateCargoRequest extends $pb.GeneratedMessage {
  factory CreateCargoRequest({
    $2.CreateCargo? info,
  }) {
    final result = CreateCargoRequest._();
    if (info != null) result.info = info;
    return result;
  }

  CreateCargoRequest._();

  factory CreateCargoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCargoRequest()..mergeFromBuffer(data, registry);
  factory CreateCargoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCargoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateCargoRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: CreateCargoRequest.$_createMessage)
    ..aOM<$2.CreateCargo>(1, _omitFieldNames ? '' : 'info',
        subBuilder: $2.CreateCargo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCargoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCargoRequest copyWith(void Function(CreateCargoRequest) updates) =>
      super.copyWith((message) => updates(message as CreateCargoRequest))
          as CreateCargoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateCargoRequest() / CreateCargoRequest.new instead')
  static CreateCargoRequest create() => CreateCargoRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateCargoRequest._();
  @$core.override
  CreateCargoRequest createEmptyInstance() => CreateCargoRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateCargoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateCargoRequest>(
          CreateCargoRequest.$_createMessage);
  static CreateCargoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.CreateCargo get info => $_getN(0);
  @$pb.TagNumber(1)
  set info($2.CreateCargo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.CreateCargo ensureInfo() => $_ensure(0);
}

class CreateCargoResponse extends $pb.GeneratedMessage {
  factory CreateCargoResponse({
    $fixnum.Int64? createdId,
  }) {
    final result = CreateCargoResponse._();
    if (createdId != null) result.createdId = createdId;
    return result;
  }

  CreateCargoResponse._();

  factory CreateCargoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCargoResponse()..mergeFromBuffer(data, registry);
  factory CreateCargoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateCargoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateCargoResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: CreateCargoResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'createdId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCargoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCargoResponse copyWith(void Function(CreateCargoResponse) updates) =>
      super.copyWith((message) => updates(message as CreateCargoResponse))
          as CreateCargoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CreateCargoResponse() / CreateCargoResponse.new instead')
  static CreateCargoResponse create() => CreateCargoResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateCargoResponse._();
  @$core.override
  CreateCargoResponse createEmptyInstance() => CreateCargoResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateCargoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateCargoResponse>(
          CreateCargoResponse.$_createMessage);
  static CreateCargoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get createdId => $_getI64(0);
  @$pb.TagNumber(1)
  set createdId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedId() => $_clearField(1);
}

class UpdateCargoRequest extends $pb.GeneratedMessage {
  factory UpdateCargoRequest({
    $fixnum.Int64? cargoId,
    $3.UpdateCargo? info,
  }) {
    final result = UpdateCargoRequest._();
    if (cargoId != null) result.cargoId = cargoId;
    if (info != null) result.info = info;
    return result;
  }

  UpdateCargoRequest._();

  factory UpdateCargoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateCargoRequest()..mergeFromBuffer(data, registry);
  factory UpdateCargoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateCargoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateCargoRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: UpdateCargoRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'cargoId')
    ..aOM<$3.UpdateCargo>(2, _omitFieldNames ? '' : 'info',
        subBuilder: $3.UpdateCargo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCargoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCargoRequest copyWith(void Function(UpdateCargoRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateCargoRequest))
          as UpdateCargoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateCargoRequest() / UpdateCargoRequest.new instead')
  static UpdateCargoRequest create() => UpdateCargoRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateCargoRequest._();
  @$core.override
  UpdateCargoRequest createEmptyInstance() => UpdateCargoRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateCargoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateCargoRequest>(
          UpdateCargoRequest.$_createMessage);
  static UpdateCargoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get cargoId => $_getI64(0);
  @$pb.TagNumber(1)
  set cargoId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCargoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCargoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.UpdateCargo get info => $_getN(1);
  @$pb.TagNumber(2)
  set info($3.UpdateCargo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  $3.UpdateCargo ensureInfo() => $_ensure(1);
}

class UpdateCargoResponse extends $pb.GeneratedMessage {
  factory UpdateCargoResponse() => UpdateCargoResponse._();

  UpdateCargoResponse._();

  factory UpdateCargoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateCargoResponse()..mergeFromBuffer(data, registry);
  factory UpdateCargoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateCargoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateCargoResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: UpdateCargoResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCargoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCargoResponse copyWith(void Function(UpdateCargoResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateCargoResponse))
          as UpdateCargoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use UpdateCargoResponse() / UpdateCargoResponse.new instead')
  static UpdateCargoResponse create() => UpdateCargoResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateCargoResponse._();
  @$core.override
  UpdateCargoResponse createEmptyInstance() => UpdateCargoResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateCargoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateCargoResponse>(
          UpdateCargoResponse.$_createMessage);
  static UpdateCargoResponse? _defaultInstance;
}

class ListUnitOfMeasuresRequest extends $pb.GeneratedMessage {
  factory ListUnitOfMeasuresRequest() => ListUnitOfMeasuresRequest._();

  ListUnitOfMeasuresRequest._();

  factory ListUnitOfMeasuresRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitOfMeasuresRequest()..mergeFromBuffer(data, registry);
  factory ListUnitOfMeasuresRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitOfMeasuresRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUnitOfMeasuresRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: ListUnitOfMeasuresRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitOfMeasuresRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitOfMeasuresRequest copyWith(
          void Function(ListUnitOfMeasuresRequest) updates) =>
      super.copyWith((message) => updates(message as ListUnitOfMeasuresRequest))
          as ListUnitOfMeasuresRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListUnitOfMeasuresRequest() / ListUnitOfMeasuresRequest.new instead')
  static ListUnitOfMeasuresRequest create() => ListUnitOfMeasuresRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListUnitOfMeasuresRequest._();
  @$core.override
  ListUnitOfMeasuresRequest createEmptyInstance() =>
      ListUnitOfMeasuresRequest._();
  @$core.pragma('dart2js:noInline')
  static ListUnitOfMeasuresRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListUnitOfMeasuresRequest>(
          ListUnitOfMeasuresRequest.$_createMessage);
  static ListUnitOfMeasuresRequest? _defaultInstance;
}

class ListUnitOfMeasuresResponse extends $pb.GeneratedMessage {
  factory ListUnitOfMeasuresResponse({
    $core.Iterable<$4.UnitOfMeasure>? unitOfMeasures,
  }) {
    final result = ListUnitOfMeasuresResponse._();
    if (unitOfMeasures != null) result.unitOfMeasures.addAll(unitOfMeasures);
    return result;
  }

  ListUnitOfMeasuresResponse._();

  factory ListUnitOfMeasuresResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitOfMeasuresResponse()..mergeFromBuffer(data, registry);
  factory ListUnitOfMeasuresResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitOfMeasuresResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUnitOfMeasuresResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'harbour.cargo.v1'),
      createEmptyInstance: ListUnitOfMeasuresResponse.$_createMessage)
    ..pPM<$4.UnitOfMeasure>(1, _omitFieldNames ? '' : 'unitOfMeasures',
        subBuilder: $4.UnitOfMeasure.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitOfMeasuresResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitOfMeasuresResponse copyWith(
          void Function(ListUnitOfMeasuresResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListUnitOfMeasuresResponse))
          as ListUnitOfMeasuresResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListUnitOfMeasuresResponse() / ListUnitOfMeasuresResponse.new instead')
  static ListUnitOfMeasuresResponse create() => ListUnitOfMeasuresResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListUnitOfMeasuresResponse._();
  @$core.override
  ListUnitOfMeasuresResponse createEmptyInstance() =>
      ListUnitOfMeasuresResponse._();
  @$core.pragma('dart2js:noInline')
  static ListUnitOfMeasuresResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListUnitOfMeasuresResponse>(
          ListUnitOfMeasuresResponse.$_createMessage);
  static ListUnitOfMeasuresResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$4.UnitOfMeasure> get unitOfMeasures => $_getList(0);
}

class CargoServiceApi {
  final $pb.RpcClient _client;

  CargoServiceApi(this._client);

  $async.Future<ListCargosResponse> listCargos(
          $pb.ClientContext? ctx, ListCargosRequest request) =>
      _client.invoke<ListCargosResponse>(
          ctx, 'CargoService', 'ListCargos', request, ListCargosResponse());
  $async.Future<GetCargoResponse> getCargo(
          $pb.ClientContext? ctx, GetCargoRequest request) =>
      _client.invoke<GetCargoResponse>(
          ctx, 'CargoService', 'GetCargo', request, GetCargoResponse());
  $async.Future<CreateCargoResponse> createCargo(
          $pb.ClientContext? ctx, CreateCargoRequest request) =>
      _client.invoke<CreateCargoResponse>(
          ctx, 'CargoService', 'CreateCargo', request, CreateCargoResponse());
  $async.Future<UpdateCargoResponse> updateCargo(
          $pb.ClientContext? ctx, UpdateCargoRequest request) =>
      _client.invoke<UpdateCargoResponse>(
          ctx, 'CargoService', 'UpdateCargo', request, UpdateCargoResponse());
  $async.Future<ListUnitOfMeasuresResponse> listUnitOfMeasures(
          $pb.ClientContext? ctx, ListUnitOfMeasuresRequest request) =>
      _client.invoke<ListUnitOfMeasuresResponse>(ctx, 'CargoService',
          'ListUnitOfMeasures', request, ListUnitOfMeasuresResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
