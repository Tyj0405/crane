// This is a generated file - do not edit.
//
// Generated from harbour/task/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $10;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class TaskServiceBase extends $pb.GeneratedService {
  $async.Future<$10.ListTasksResponse> listTasks(
      $pb.ServerContext ctx, $10.ListTasksRequest request);
  $async.Future<$10.GetTaskResponse> getTask(
      $pb.ServerContext ctx, $10.GetTaskRequest request);
  $async.Future<$10.ListTaskCalendarResponse> listTaskCalendar(
      $pb.ServerContext ctx, $10.ListTaskCalendarRequest request);
  $async.Future<$10.ExportTaskCalendarICalResponse> exportTaskCalendarICal(
      $pb.ServerContext ctx, $10.ExportTaskCalendarICalRequest request);
  $async.Future<$10.CreateTaskResponse> createTask(
      $pb.ServerContext ctx, $10.CreateTaskRequest request);
  $async.Future<$10.UpdateTaskResponse> updateTask(
      $pb.ServerContext ctx, $10.UpdateTaskRequest request);
  $async.Future<$10.AssignTasksResponse> assignTasks(
      $pb.ServerContext ctx, $10.AssignTasksRequest request);
  $async.Future<$10.DeleteTaskResponse> deleteTask(
      $pb.ServerContext ctx, $10.DeleteTaskRequest request);
  $async.Future<$10.AppendTaskLogResponse> appendTaskLog(
      $pb.ServerContext ctx, $10.AppendTaskLogRequest request);
  $async.Future<$10.UpdateTaskLogResponse> updateTaskLog(
      $pb.ServerContext ctx, $10.UpdateTaskLogRequest request);
  $async.Future<$10.RemoveTaskLogResponse> removeTaskLog(
      $pb.ServerContext ctx, $10.RemoveTaskLogRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ListTasks':
        return $10.ListTasksRequest();
      case 'GetTask':
        return $10.GetTaskRequest();
      case 'ListTaskCalendar':
        return $10.ListTaskCalendarRequest();
      case 'ExportTaskCalendarICal':
        return $10.ExportTaskCalendarICalRequest();
      case 'CreateTask':
        return $10.CreateTaskRequest();
      case 'UpdateTask':
        return $10.UpdateTaskRequest();
      case 'AssignTasks':
        return $10.AssignTasksRequest();
      case 'DeleteTask':
        return $10.DeleteTaskRequest();
      case 'AppendTaskLog':
        return $10.AppendTaskLogRequest();
      case 'UpdateTaskLog':
        return $10.UpdateTaskLogRequest();
      case 'RemoveTaskLog':
        return $10.RemoveTaskLogRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ListTasks':
        return listTasks(ctx, request as $10.ListTasksRequest);
      case 'GetTask':
        return getTask(ctx, request as $10.GetTaskRequest);
      case 'ListTaskCalendar':
        return listTaskCalendar(ctx, request as $10.ListTaskCalendarRequest);
      case 'ExportTaskCalendarICal':
        return exportTaskCalendarICal(
            ctx, request as $10.ExportTaskCalendarICalRequest);
      case 'CreateTask':
        return createTask(ctx, request as $10.CreateTaskRequest);
      case 'UpdateTask':
        return updateTask(ctx, request as $10.UpdateTaskRequest);
      case 'AssignTasks':
        return assignTasks(ctx, request as $10.AssignTasksRequest);
      case 'DeleteTask':
        return deleteTask(ctx, request as $10.DeleteTaskRequest);
      case 'AppendTaskLog':
        return appendTaskLog(ctx, request as $10.AppendTaskLogRequest);
      case 'UpdateTaskLog':
        return updateTaskLog(ctx, request as $10.UpdateTaskLogRequest);
      case 'RemoveTaskLog':
        return removeTaskLog(ctx, request as $10.RemoveTaskLogRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => TaskServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => TaskServiceBase$messageJson;
}
