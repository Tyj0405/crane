import 'package:connectrpc/connect.dart' as connect;
import 'package:crane/api/harbour_api.dart';
import 'package:crane/gen/harbour/file/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/incident/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/incident/v1/service.pb.dart' as incident;
import 'package:crane/gen/harbour/incident/v1/get_incident.pb.dart' as incident;
import 'package:crane/gen/harbour/task/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/task/v1/service.pb.dart' as task;
import 'package:crane/gen/harbour/task/v1/get_task.pb.dart' as task;
import 'package:crane/gen/harbour/notification/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/notification/v1/service.pb.dart'
    as notification;
import 'package:crane/gen/harbour/notification/v1/get_notification.pb.dart'
    as notification;
import 'package:crane/gen/harbour/types/v1/incident.pb.dart' as types;
import 'package:crane/gen/harbour/types/v1/task.pb.dart' as types;
import 'package:crane/gen/harbour/types/v1/notification.pb.dart' as types;
import 'package:crane/gen/harbour/types/v1/pagination.pb.dart' as types;
import 'package:crane/operations/models.dart';
import 'package:crane/system_dashboard_page.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

enum _ListKind { incidents, tasks, inbox, notifications }

ConnectIncidentGateway _incidents(_Transport t) =>
    ConnectIncidentGateway(IncidentServiceClient(t), FileServiceClient(t));
ConnectNotificationGateway _notifications(_Transport t) =>
    ConnectNotificationGateway(
      UserNotificationServiceClient(t),
      AdminNotificationServiceClient(t),
    );

Future<List<int>> _load(_ListKind kind, _Transport t) async => switch (kind) {
  _ListKind.incidents => (await _incidents(
    t,
  ).listIncidents()).map((v) => v.id).toList(),
  _ListKind.tasks => (await ConnectTaskGateway(
    TaskServiceClient(t),
  ).listTasks()).map((v) => v.id).toList(),
  _ListKind.inbox => (await _notifications(
    t,
  ).listMyNotifications()).map((v) => v.notification.id).toList(),
  _ListKind.notifications => (await _notifications(
    t,
  ).listNotifications()).map((v) => v.notification.id).toList(),
};

void main() {
  for (final kind in _ListKind.values) {
    final pageSize = kind.index < 2 ? 100 : 200;
    test('${kind.name} loads all three pages beyond the old limit', () async {
      final t = _Transport(total: pageSize * 2 + 5);
      expect(await _load(kind, t), List.generate(t.total, (i) => i + 1));
      expect(t.pages, [1, 2, 3]);
      expect(t.pageSizes, everyElement(pageSize));
      if (kind.index < 2) {
        expect(t.detailIds, List.generate(t.total, (i) => i + 1));
      }
    });
    test('${kind.name} stops on an empty first page', () async {
      final t = _Transport(total: 0);
      expect(await _load(kind, t), isEmpty);
      expect(t.pages, [1]);
      expect(t.detailIds, isEmpty);
    });
    test('${kind.name} stops at an exact full-page boundary', () async {
      final t = _Transport(total: pageSize * 2);
      expect(await _load(kind, t), hasLength(t.total));
      expect(t.pages, [1, 2]);
    });
    test('${kind.name} rejects partial results and can retry', () async {
      final t = _Transport(total: pageSize + 1)..failPage = 2;
      await expectLater(_load(kind, t), throwsA(isA<HarbourApiException>()));
      expect(t.pages, [1, 2]);
      t.failPage = null;
      t.pages.clear();
      expect(await _load(kind, t), List.generate(t.total, (i) => i + 1));
      expect(t.pages, [1, 2]);
    });
  }

  test('inbox preserves true false and absent filters on every page', () async {
    for (final read in <bool?>[null, false, true]) {
      for (final important in <bool?>[null, false, true]) {
        final t = _Transport(total: 401);
        await _notifications(
          t,
        ).listMyNotifications(read: read, isImportant: important);
        for (final r
            in t.requests
                .whereType<notification.ListMyNotificationsRequest>()) {
          expect(r.hasRead(), read != null);
          expect(r.hasIsImportant(), important != null);
          if (read != null) expect(r.read, read);
          if (important != null) expect(r.isImportant, important);
        }
      }
    }
  });

  test('admin notification search is sent on every page', () async {
    final t = _Transport(total: 401);
    await _notifications(t).listNotifications(query: 'Cargo ready');
    expect(
      t.requests.whereType<notification.ListNotificationsRequest>().map(
        (r) => r.query,
      ),
      ['Cargo ready', 'Cargo ready', 'Cargo ready'],
    );
  });

  test(
    'incident evidence and histories are retained beyond page one',
    () async {
      final t = _Transport(total: 101);
      final rows = await _incidents(t).listIncidents();
      expect(rows.last.serverEvidenceCount, 2);
      expect(rows.last.logs.single.description, 'Incident log 101');
      expect(rows.last.currentStatus, IncidentStatus.open);
    },
  );

  for (final kind in [_ListKind.incidents, _ListKind.tasks]) {
    test(
      '${kind.name} does not return a partial list after a detail failure',
      () async {
        final t = _Transport(total: 101)..failDetail = 101;
        await expectLater(_load(kind, t), throwsA(isA<HarbourApiException>()));
        expect(t.pages, [1, 2]);
      },
    );
  }

  testWidgets('dashboard counts include incidents and tasks from later pages', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final incidents = await _incidents(_Transport(total: 105)).listIncidents();
    final tasks = await ConnectTaskGateway(
      TaskServiceClient(_Transport(total: 106)),
    ).listTasks();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SystemDashboardPage(
            incidents: incidents,
            tasks: tasks,
            cargos: const [],
            movements: const [],
            vessels: const [],
            onRefreshResources: () {},
            onOpenIncidents: () {},
            onOpenTasks: () {},
            onOpenVessels: () {},
            onOpenCargo: () {},
            onOpenNotifications: () {},
            onOpenReports: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (final metric in [('Open incidents', '105'), ('Active tasks', '106')]) {
      expect(
        find.descendant(
          of: find.ancestor(
            of: find.text(metric.$1),
            matching: find.byType(Card),
          ),
          matching: find.text(metric.$2),
        ),
        findsOneWidget,
      );
    }
    expect(tester.takeException(), isNull);
  });
}

class _Transport implements connect.Transport {
  _Transport({required this.total});
  final int total;
  int? failPage;
  int? failDetail;
  final pages = <int>[];
  final pageSizes = <int>[];
  final detailIds = <int>[];
  final requests = <Object>[];

  @override
  Future<connect.UnaryResponse<I, O>> unary<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    I input, [
    connect.CallOptions? options,
  ]) async {
    requests.add(input);
    final Object output;
    if (input is incident.GetIncidentRequest || input is task.GetTaskRequest) {
      final id = input is incident.GetIncidentRequest
          ? input.id.toInt()
          : (input as task.GetTaskRequest).taskId.toInt();
      detailIds.add(id);
      if (id == failDetail) throw StateError('Detail unavailable');
      output = input is incident.GetIncidentRequest
          ? incident.GetIncidentResponse(
              details: incident.IncidentDetails(
                info: types.Incident(id: Int64(id)),
                logs: [
                  types.IncidentLog(
                    id: Int64(id),
                    description: 'Incident log $id',
                    status: types.IncidentStatus.INCIDENT_STATUS_OPEN,
                  ),
                ],
              ),
            )
          : task.GetTaskResponse(
              details: task.TaskDetails(
                info: types.Task(id: Int64(id)),
                logs: [
                  types.TaskLog(
                    id: Int64(id),
                    status: types.TaskStatus.TASK_STATUS_PENDING,
                  ),
                ],
              ),
            );
    } else {
      final pagination = switch (input) {
        incident.ListIncidentsRequest r => r.pagination,
        task.ListTasksRequest r => r.pagination,
        notification.ListMyNotificationsRequest r => r.pagination,
        notification.ListNotificationsRequest r => r.pagination,
        _ => throw StateError('Unexpected request ${input.runtimeType}'),
      };
      pages.add(pagination.page);
      pageSizes.add(pagination.pageSize);
      if (pagination.page == failPage) throw StateError('Page unavailable');
      final offset = (pagination.page - 1) * pagination.pageSize;
      final end = (offset + pagination.pageSize).clamp(0, total);
      final ids = [for (var i = offset; i < end; i++) i + 1];
      final metadata = types.PaginationResponse(
        currentPage: pagination.page,
        totalPage: (total / pagination.pageSize).ceil(),
        totalCount: total,
        numberOfResults: ids.length,
      );
      output = switch (input) {
        incident.ListIncidentsRequest() => incident.ListIncidentsResponse(
          results: ids.map(
            (id) => incident.IncidentSummary(
              info: types.Incident(id: Int64(id)),
              evidenceCount: 2,
            ),
          ),
          pagination: metadata,
        ),
        task.ListTasksRequest() => task.ListTasksResponse(
          results: ids.map(
            (id) => task.TaskSummary(info: types.Task(id: Int64(id))),
          ),
          pagination: metadata,
        ),
        notification.ListMyNotificationsRequest() =>
          notification.ListMyNotificationsResponse(
            results: ids.map(
              (id) => types.UserNotification(
                notification: types.Notification(id: Int64(id)),
              ),
            ),
            pagination: metadata,
          ),
        notification.ListNotificationsRequest() =>
          notification.ListNotificationsResponse(
            notifications: ids.map(
              (id) => notification.NotificationSummary(
                notification: types.Notification(id: Int64(id)),
              ),
            ),
            pagination: metadata,
          ),
        _ => throw StateError('Unexpected request'),
      };
    }
    return connect.UnaryResponse(
      spec,
      connect.Headers(),
      output as O,
      connect.Headers(),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
