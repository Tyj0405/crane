//
//  Generated code. Do not modify.
//  source: harbour/task/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourtaskv1service;

/// TaskService supports the administrator desktop task list and the staff
/// mobile assigned-task workflow.
abstract final class TaskService {
  /// Fully-qualified name of the TaskService service.
  static const name = 'harbour.task.v1.TaskService';

  /// Returns tasks for one Port, with optional status, search, and assignee
  /// filters. The backend must enforce which tasks the caller may view.
  static const listTasks = connect.Spec(
    '/$name/ListTasks',
    connect.StreamType.unary,
    harbourtaskv1service.ListTasksRequest.new,
    harbourtaskv1service.ListTasksResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Returns one task together with its complete task-log history.
  static const getTask = connect.Spec(
    '/$name/GetTask',
    connect.StreamType.unary,
    harbourtaskv1service.GetTaskRequest.new,
    harbourtaskv1service.GetTaskResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Returns tasks that overlap a requested calendar period.
  static const listTaskCalendar = connect.Spec(
    '/$name/ListTaskCalendar',
    connect.StreamType.unary,
    harbourtaskv1service.ListTaskCalendarRequest.new,
    harbourtaskv1service.ListTaskCalendarResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Produces an iCalendar text document for tasks in a requested period.
  static const exportTaskCalendarICal = connect.Spec(
    '/$name/ExportTaskCalendarICal',
    connect.StreamType.unary,
    harbourtaskv1service.ExportTaskCalendarICalRequest.new,
    harbourtaskv1service.ExportTaskCalendarICalResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Creates a task and its initial Pending log for the authenticated creator.
  static const createTask = connect.Spec(
    '/$name/CreateTask',
    connect.StreamType.unary,
    harbourtaskv1service.CreateTaskRequest.new,
    harbourtaskv1service.CreateTaskResponse.new,
  );

  static const updateTask = connect.Spec(
    '/$name/UpdateTask',
    connect.StreamType.unary,
    harbourtaskv1service.UpdateTaskRequest.new,
    harbourtaskv1service.UpdateTaskResponse.new,
  );

  /// Assigns one or more existing tasks to the same staff member atomically.
  static const assignTasks = connect.Spec(
    '/$name/AssignTasks',
    connect.StreamType.unary,
    harbourtaskv1service.AssignTasksRequest.new,
    harbourtaskv1service.AssignTasksResponse.new,
  );

  static const deleteTask = connect.Spec(
    '/$name/DeleteTask',
    connect.StreamType.unary,
    harbourtaskv1service.DeleteTaskRequest.new,
    harbourtaskv1service.DeleteTaskResponse.new,
  );

  /// Adds a status/progress log. The newest log becomes the latest task status.
  static const appendTaskLog = connect.Spec(
    '/$name/AppendTaskLog',
    connect.StreamType.unary,
    harbourtaskv1service.AppendTaskLogRequest.new,
    harbourtaskv1service.AppendTaskLogResponse.new,
  );

  static const updateTaskLog = connect.Spec(
    '/$name/UpdateTaskLog',
    connect.StreamType.unary,
    harbourtaskv1service.UpdateTaskLogRequest.new,
    harbourtaskv1service.UpdateTaskLogResponse.new,
  );

  static const removeTaskLog = connect.Spec(
    '/$name/RemoveTaskLog',
    connect.StreamType.unary,
    harbourtaskv1service.RemoveTaskLogRequest.new,
    harbourtaskv1service.RemoveTaskLogResponse.new,
  );
}
