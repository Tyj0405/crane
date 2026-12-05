import 'port_ui_test.dart' show FakePort, record;
import 'package:crane/api/administration_api.dart';
import 'package:crane/api/harbour_api.dart';
import 'package:crane/operations/desktop/task_page.dart';
import 'package:crane/operations/mobile/mobile_tasks_page.dart';
import 'package:crane/operations/mock_data.dart';
import 'package:crane/operations/models.dart';
import 'package:crane/gen/harbour/types/v1/user.pb.dart' as pb;
import 'package:crane/gen/harbour/types/v1/pagination.pb.dart' as pb;
import 'package:crane/gen/harbour/user/v1/service.pb.dart' as pb;
import 'package:crane/gen/harbour/user/v1/get_user.pb.dart' as pb;
import 'package:fixnum/fixnum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Finder field(String label) => find.byWidgetPredicate(
  (w) => w is TextField && w.decoration?.labelText == label,
);

Future<void> mount(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1500, 1100);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

Future<DateTime> chooseDate(
  WidgetTester tester,
  String key, {
  int dayOffset = 0,
}) async {
  await tester.ensureVisible(find.byKey(ValueKey(key)));
  await tester.tap(find.byKey(ValueKey(key)));
  await tester.pumpAndSettle();
  var day = tester
      .widget<DatePickerDialog>(find.byType(DatePickerDialog))
      .initialDate!;
  if (dayOffset != 0) {
    day = day.add(Duration(days: dayOffset));
    tester
        .widget<CalendarDatePicker>(find.byType(CalendarDatePicker))
        .onDateChanged(day);
    await tester.pump();
  }
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
  final time = tester
      .widget<TimePickerDialog>(find.byType(TimePickerDialog))
      .initialTime;
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
  return DateTime(day.year, day.month, day.day, time.hour, time.minute);
}

void main() {
  testWidgets(
    'create selects server employee and requires admin-selected valid deadline',
    (tester) async {
      final api = Directory();
      PortTask? created;
      await mount(
        tester,
        TaskPage(
          tasks: const [],
          administration: api,
          ports: FakePort()..records = [record(7, 'Port', 'Port seven')],
          onCreate: (value) async => created = value,
          onAddLog: (_, _) async {},
          onAssign: (_, _, _) async {},
        ),
      );
      await tester.tap(find.text('Create task'));
      await tester.pumpAndSettle();
      expect(find.text('Assigned user ID'), findsNothing);
      await tester.enterText(field('Task name'), 'Inspection');
      await tester.enterText(field('Description'), 'Inspect cargo');
      await tester.tap(find.text('Choose employee'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('employee-42')));
      await tester.pumpAndSettle();
      await choosePort(tester);
      await tester.tap(find.widgetWithText(FilledButton, 'Create task').last);
      await tester.pumpAndSettle();
      expect(created, isNull);
      expect(find.text('Set a deadline.'), findsOneWidget);
      await chooseDate(tester, 'task-deadline-picker', dayOffset: -1);
      await tester.tap(find.widgetWithText(FilledButton, 'Create task').last);
      await tester.pumpAndSettle();
      expect(created, isNull);
      expect(
        find.text('Deadline must be after the start time.'),
        findsOneWidget,
      );
      final due = await chooseDate(
        tester,
        'task-deadline-picker',
        dayOffset: 2,
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Create task').last);
      await tester.pumpAndSettle();
      expect(created!.portId, 7);
      expect(created!.portName, 'Port seven');
      expect(created!.userId, 42);
      expect(created!.assigneeName, 'Ali');
      expect(created!.endAt, due);
      expect(created!.endAt.isAfter(created!.startAt!), true);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'reassign directory retries, paginates, searches and saves actual user ID',
    (tester) async {
      final api = Directory()..fail = true;
      (Set<int>, int, String)? assigned;
      final task = MockData.tasks().first;
      await mount(
        tester,
        TaskPage(
          tasks: [task],
          administration: api,
          onCreate: (_) async {},
          onAddLog: (_, _) async {},
          onAssign: (ids, id, name) async => assigned = (ids, id, name),
        ),
      );
      await tester.ensureVisible(find.byTooltip('Reassign task').first);
      await tester.tap(find.byTooltip('Reassign task').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose employee'));
      await tester.pumpAndSettle();
      expect(find.text('Directory unavailable.'), findsOneWidget);
      api.fail = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Next employees'));
      await tester.pumpAndSettle();
      expect(api.calls.last, ('', 2));
      await tester.enterText(field('Search name or email'), 'Ali');
      await tester.tap(find.byTooltip('Search employees'));
      await tester.pumpAndSettle();
      expect(api.calls.last, ('Ali', 1));
      await tester.tap(find.byKey(const ValueKey('employee-42')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save assignment'));
      await tester.pumpAndSettle();
      expect(assigned!.$1, {task.id});
      expect(assigned!.$2, 42);
      expect(assigned!.$3, 'Ali');
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('bulk assignment uses selected employee for all selected tasks', (
    tester,
  ) async {
    final tasks = MockData.tasks().take(2).toList();
    (Set<int>, int, String)? assigned;
    await mount(
      tester,
      TaskPage(
        tasks: tasks,
        administration: Directory(),
        onCreate: (_) async {},
        onAddLog: (_, _) async {},
        onAssign: (ids, id, name) async => assigned = (ids, id, name),
      ),
    );
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Assign selected (2)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose employee'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('employee-42')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save assignment'));
    await tester.pumpAndSettle();
    expect(assigned!.$1, tasks.map((t) => t.id).toSet());
    expect(assigned!.$2, 42);
    expect(assigned!.$3, 'Ali');
  });

  testWidgets('staff progress has no assignment or deadline editing controls', (
    tester,
  ) async {
    final task = MockData.tasks().first;
    await mount(
      tester,
      MobileTasksPage(
        staffId: task.userId,
        tasks: [task],
        onAddLog: (_, _) async {},
      ),
    );
    await tester.tap(find.text('Update').first);
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsNothing);
    expect(find.byKey(const ValueKey('task-deadline-picker')), findsNothing);
    expect(find.text('Choose employee'), findsNothing);
    expect(find.text('New task status'), findsOneWidget);
  });
}

class Directory implements AdministrationGateway {
  bool fail = false;
  final calls = <(String, int)>[];
  @override
  Future<pb.ListUsersResponse> listUsers({
    String query = '',
    int? roleId,
    int page = 1,
  }) async {
    calls.add((query, page));
    if (fail) throw const HarbourApiException('Directory unavailable.');
    return pb.ListUsersResponse(
      results: query.isEmpty && page == 1
          ? List.generate(
              20,
              (i) => pb.UserSummary(
                user: pb.User(
                  id: Int64(42 + i),
                  displayName: i == 0 ? 'Ali' : 'Employee $i',
                  username: 'staff$i',
                  email: 'staff$i@example.test',
                ),
              ),
            )
          : [
              pb.UserSummary(
                user: pb.User(
                  id: Int64(42),
                  displayName: 'Ali',
                  username: 'staff0',
                  email: 'staff0@example.test',
                ),
              ),
            ],
      pagination: pb.PaginationResponse(
        currentPage: page,
        totalPage: query.isEmpty ? 2 : 1,
      ),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> choosePort(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Choose port'));
  await tester.tap(find.text('Choose port'));
  await tester.pumpAndSettle();
  await tester.enterText(field('Search name or identification'), 'seven');
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const ValueKey('facility-Port-7')));
  await tester.pumpAndSettle();
}
