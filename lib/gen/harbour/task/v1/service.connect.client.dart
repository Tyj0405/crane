//
//  Generated code. Do not modify.
//  source: harbour/task/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourtaskv1service;
import "service.connect.spec.dart" as specs;

/// TaskService supports the administrator desktop task list and the staff
/// mobile assigned-task workflow.
extension type TaskServiceClient (connect.Transport _transport) {
  /// Returns tasks for one Port, with optional status, search, and assignee
  /// filters. The backend must enforce which tasks the caller may view.
  Future<harbourtaskv1service.ListTasksResponse> listTasks(
    harbourtaskv1service.ListTasksRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.listTasks,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Returns one task together with its complete task-log history.
  Future<harbourtaskv1service.GetTaskResponse> getTask(
    harbourtaskv1service.GetTaskRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.getTask,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Returns tasks that overlap a requested calendar period.
  Future<harbourtaskv1service.ListTaskCalendarResponse> listTaskCalendar(
    harbourtaskv1service.ListTaskCalendarRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.listTaskCalendar,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Produces an iCalendar text document for tasks in a requested period.
  Future<harbourtaskv1service.ExportTaskCalendarICalResponse> exportTaskCalendarICal(
    harbourtaskv1service.ExportTaskCalendarICalRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.exportTaskCalendarICal,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Creates a task and its initial Pending log for the authenticated creator.
  Future<harbourtaskv1service.CreateTaskResponse> createTask(
    harbourtaskv1service.CreateTaskRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.createTask,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourtaskv1service.UpdateTaskResponse> updateTask(
    harbourtaskv1service.UpdateTaskRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.updateTask,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Assigns one or more existing tasks to the same staff member atomically.
  Future<harbourtaskv1service.AssignTasksResponse> assignTasks(
    harbourtaskv1service.AssignTasksRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.assignTasks,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourtaskv1service.DeleteTaskResponse> deleteTask(
    harbourtaskv1service.DeleteTaskRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.deleteTask,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Adds a status/progress log. The newest log becomes the latest task status.
  Future<harbourtaskv1service.AppendTaskLogResponse> appendTaskLog(
    harbourtaskv1service.AppendTaskLogRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.appendTaskLog,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourtaskv1service.UpdateTaskLogResponse> updateTaskLog(
    harbourtaskv1service.UpdateTaskLogRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.updateTaskLog,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourtaskv1service.RemoveTaskLogResponse> removeTaskLog(
    harbourtaskv1service.RemoveTaskLogRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.TaskService.removeTaskLog,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
