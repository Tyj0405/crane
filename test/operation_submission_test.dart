import 'package:crane/auth/auth_flow.dart';
import 'package:crane/unified_shell.dart';
import 'package:crane/gen/harbour/dashboard/v1/service.pb.dart' as dashboard;
import 'dart:async';
import 'dart:typed_data';

import 'package:crane/api/harbour_api.dart';
import 'package:crane/operations/desktop/incident_page.dart';
import 'package:crane/operations/desktop/task_page.dart';
import 'package:crane/operations/mobile/mobile_incidents_page.dart';
import 'package:crane/operations/mobile/mobile_tasks_page.dart';
import 'package:crane/operations/mock_data.dart';
import 'package:crane/operations/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'task_assignment_test.dart' show Directory, mount, field, chooseDate;

class Submission<T> {
  final values = <T>[];
  final pending = Completer<void>();

  Future<void> call(T value) async {
    values.add(value);
    if (values.length == 1) {
      throw const HarbourApiException('Submission failed. Please retry.');
    }
    await pending.future;
  }
}

Future<void> tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> retry<T>(
  WidgetTester tester,
  Submission<T> submission,
  String button,
  String retainedText,
) async {
  final submit = find.widgetWithText(FilledButton, button).last;
  await tap(tester, submit);
  expect(submission.values, hasLength(1));
  expect(find.text('Submission failed. Please retry.'), findsOneWidget);
  expect(find.textContaining(retainedText), findsWidgets);
  expect(find.text('Task progress submitted.'), findsNothing);
  expect(find.text('Incident submission sent to Harbour.'), findsNothing);
  await tester.tap(submit);
  await tester.pump();
  expect(submission.values, hasLength(2));
  expect(tester.widget<FilledButton>(submit).onPressed, isNull);
  expect(find.byType(LinearProgressIndicator), findsOneWidget);
  expect(find.text('Task progress submitted.'), findsNothing);
  // System Back must not discard an in-flight submission.
  await tester.binding.handlePopRoute();
  await tester.pump();
  expect(find.textContaining(retainedText), findsWidgets);
  submission.pending.complete();
  await tester.pumpAndSettle();
  expect(find.byType(TextFormField), findsNothing);
  expect(submission.values, hasLength(2));
  expect(tester.takeException(), isNull);
}

IncidentPage incidentPage({
  Future<void> Function(Incident)? create,
  Future<void> Function(IncidentEdit)? edit,
  Future<void> Function(Incident, IncidentLog)? log,
}) => IncidentPage(
  incidents: MockData.incidents(),
  onCreate: create ?? (_) async {},
  onEdit: edit ?? (_) async {},
  onAddLog: log ?? (_, _) async {},
  onViewFile: (_) async => Uint8List(0),
);

TaskPage taskPage({
  Future<void> Function(PortTask)? create,
  Future<void> Function(PortTask, TaskLog)? log,
  TaskAssignmentCallback? assign,
}) => TaskPage(
  tasks: MockData.tasks(),
  administration: Directory(),
  onCreate: create ?? (_) async {},
  onAddLog: log ?? (_, _) async {},
  onAssign: assign ?? (_, _, _) async {},
);

Future<void> employee(WidgetTester tester) async {
  await tap(tester, find.text('Choose employee'));
  await tap(tester, find.byKey(const ValueKey('employee-42')));
}

void main() {
  shellSubmissionTests();
  testWidgets(
    'desktop incident creation retains description and port on failure',
    (tester) async {
      final submission = Submission<Incident>();
      await mount(tester, incidentPage(create: submission.call));
      await tap(tester, find.text('Report incident'));
      await tester.enterText(field('Description'), 'Broken barrier');
      await tester.enterText(field('Port ID'), '7');
      await retry(tester, submission, 'Submit incident', 'Broken barrier');
      expect(submission.values.last.portId, 7);
      expect(submission.values.last.description, 'Broken barrier');
    },
  );

  testWidgets('desktop incident edit retains changes on failure', (
    tester,
  ) async {
    final submission = Submission<IncidentEdit>();
    await mount(tester, incidentPage(edit: submission.call));
    await tap(tester, find.byTooltip('Edit incident').first);
    await tester.enterText(field('Description'), 'Updated barrier');
    await retry(tester, submission, 'Save changes', 'Updated barrier');
    expect(submission.values.last.description, 'Updated barrier');
  });

  testWidgets('desktop incident log retains remarks on failure', (
    tester,
  ) async {
    final submission = Submission<IncidentLog>();
    await mount(tester, incidentPage(log: (_, log) => submission.call(log)));
    await tap(tester, find.byTooltip('Append status log').first);
    await tester.enterText(field('Log description'), 'Barrier inspected');
    await tester.enterText(field('Remarks (optional)'), 'Keep gate closed');
    await retry(tester, submission, 'Append log', 'Keep gate closed');
    expect(submission.values.last.description, 'Barrier inspected');
    expect(submission.values.last.remarks, 'Keep gate closed');
  });

  testWidgets('desktop task creation retains employee and admin deadline', (
    tester,
  ) async {
    final submission = Submission<PortTask>();
    await mount(tester, taskPage(create: submission.call));
    await tap(tester, find.text('Create task'));
    await tester.enterText(field('Task name'), 'Inspection');
    await tester.enterText(field('Description'), 'Check barrier');
    await employee(tester);
    final deadline = await chooseDate(
      tester,
      'task-deadline-picker',
      dayOffset: 2,
    );
    await retry(tester, submission, 'Create task', 'Inspection');
    expect(submission.values.last.userId, 42);
    expect(submission.values.last.endAt, deadline);
    expect(submission.values.last.description, 'Check barrier');
  });

  testWidgets('desktop task log retains description and remarks', (
    tester,
  ) async {
    final submission = Submission<TaskLog>();
    await mount(tester, taskPage(log: (_, log) => submission.call(log)));
    await tap(tester, find.byTooltip('Append status log').first);
    await tester.enterText(field('Log description'), 'Inspection completed');
    await tester.enterText(field('Remarks (optional)'), 'Awaiting review');
    await retry(tester, submission, 'Append log', 'Awaiting review');
    expect(submission.values.last.description, 'Inspection completed');
    expect(submission.values.last.remarks, 'Awaiting review');
  });

  testWidgets(
    'bulk assignment preserves selected tasks and employee on failure',
    (tester) async {
      final submission = Submission<(Set<int>, int, String)>();
      await mount(
        tester,
        taskPage(assign: (ids, id, name) => submission.call((ids, id, name))),
      );
      await tap(tester, find.byType(Checkbox).first);
      await tap(tester, find.textContaining('Assign selected'));
      await employee(tester);
      await retry(tester, submission, 'Save assignment', 'Ali');
      expect(
        submission.values.last.$1,
        MockData.tasks().map((task) => task.id).toSet(),
      );
      expect(submission.values.last.$2, 42);
      expect(submission.values.last.$3, 'Ali');
      expect(find.textContaining('Assign selected ('), findsNothing);
    },
  );

  testWidgets(
    'mobile task waits for server success and retries retained progress',
    (tester) async {
      final submission = Submission<TaskLog>();
      final task = MockData.tasks().first;
      await mount(
        tester,
        MobileTasksPage(
          staffId: task.userId,
          tasks: [task],
          onAddLog: (_, log) => submission.call(log),
        ),
      );
      await tap(tester, find.text('Update'));
      await tester.enterText(
        field('Progress description'),
        'Inspection completed',
      );
      await tester.enterText(field('Remarks (optional)'), 'Ready for review');
      await retry(
        tester,
        submission,
        'Submit progress update',
        'Ready for review',
      );
      expect(find.text('Task progress submitted.'), findsOneWidget);
      expect(submission.values.last.description, 'Inspection completed');
    },
  );

  testWidgets(
    'mobile incident report retains input and optional photos remain optional',
    (tester) async {
      final submission = Submission<Incident>();
      await mount(
        tester,
        MobileIncidentsPage(
          staffId: 1,
          incidents: const [],
          onCreate: submission.call,
          onAddLog: (_, _) async {},
        ),
      );
      await tap(tester, find.text('Submit incident report'));
      await tester.enterText(field('Incident description'), 'Broken gate');
      await tester.enterText(field('Port ID'), '7');
      await retry(tester, submission, 'Submit incident report', 'Broken gate');
      expect(submission.values.last.portId, 7);
      expect(submission.values.last.pendingImages, isEmpty);
      expect(find.text('Incident submission sent to Harbour.'), findsOneWidget);
    },
  );

  testWidgets('mobile incident status retains log and remarks on failure', (
    tester,
  ) async {
    final submission = Submission<IncidentLog>();
    await mount(
      tester,
      MobileIncidentsPage(
        staffId: 1,
        incidents: MockData.incidents().take(1).toList(),
        onCreate: (_) async {},
        onAddLog: (_, log) => submission.call(log),
      ),
    );
    await tap(tester, find.text(MockData.incidents().first.description));
    await tap(tester, find.text('Update incident status'));
    await tester.enterText(field('Update description'), 'Gate repaired');
    await tester.enterText(field('Remarks (optional)'), 'Rechecked');
    await retry(tester, submission, 'Submit status update', 'Rechecked');
    expect(submission.values.last.description, 'Gate repaired');
  });
}

class _Incidents implements IncidentGateway {
  final submission = Submission<Incident>();
  @override
  Future<List<Incident>> listIncidents() async => MockData.incidents();
  @override
  Future<int> createIncident(Incident value) async {
    await submission.call(value);
    return 1050;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Tasks implements TaskGateway {
  final submission = Submission<TaskLog>();
  @override
  Future<List<PortTask>> listTasks() async => MockData.tasks();
  @override
  Future<int> appendTaskLog(PortTask task, TaskLog log) async {
    await submission.call(log);
    return 9001;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Gateway implements HarbourGateway {
  @override
  String get baseUrl => 'http://test.invalid';
  @override
  int? get currentUserId => 1;
  @override
  final _Incidents incidents = _Incidents();
  @override
  final _Tasks tasks = _Tasks();
  @override
  Future<dashboard.GetOperationalResourceCountsResponse>
  getOperationalResourceCounts() async =>
      dashboard.GetOperationalResourceCountsResponse();
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const HarbourApiException('Unrelated test service unavailable.');
}

void shellSubmissionTests() {
  for (final incident in [true, false]) {
    testWidgets(
      'shell propagates ${incident ? "incident" : "task"} server failure back to its form',
      (tester) async {
        final gateway = _Gateway();
        await mount(
          tester,
          HarbourAuthScope(
            api: gateway,
            logout: () {},
            child: const UnifiedHarbourShell(),
          ),
        );
        await tap(tester, find.byKey(const ValueKey('nav-group-activities')));
        await tap(
          tester,
          find.byKey(ValueKey(incident ? 'nav-incidents' : 'nav-tasks')),
        );
        ScaffoldMessenger.of(
          tester.element(find.byType(UnifiedHarbourShell)),
        ).clearSnackBars();
        if (incident) {
          await tap(tester, find.text('Report incident'));
          await tester.enterText(field('Description'), 'Server retry incident');
          await retry(
            tester,
            gateway.incidents.submission,
            'Submit incident',
            'Server retry incident',
          );
        } else {
          await tap(tester, find.byTooltip('Append status log').first);
          await tester.enterText(field('Log description'), 'Server retry task');
          await retry(
            tester,
            gateway.tasks.submission,
            'Append log',
            'Server retry task',
          );
        }
        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
      },
    );
  }
}
