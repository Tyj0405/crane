import 'dart:async';
import 'package:crane/api/administration_api.dart';
import 'package:crane/api/harbour_api.dart';
import 'package:crane/operations/desktop/notifications_page.dart';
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
Future<void> mount(WidgetTester tester, NotificationsPage page) async {
  tester.view.physicalSize = const Size(1600, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: page)));
  await tester.pumpAndSettle();
}

Future<void> choose(WidgetTester tester, int id) async {
  await tester.tap(find.text('Add employee'));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(ValueKey('employee-$id')));
  await tester.pumpAndSettle();
}

Future<void> mode(WidgetTester tester, String label) async {
  await tester.tap(find.text('Selected users'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

final notification = HarbourNotification(
  id: 9,
  title: 'Inspection',
  content: 'Check cargo',
  createdBy: 1,
  createdByName: 'Admin',
  createdAt: DateTime(2026, 11, 24),
);

void main() {
  testWidgets(
    'named recipients deduplicate, remove, and survive failed creation; busy blocks repeat sends',
    (tester) async {
      final api = Directory();
      final sent = <NotificationDraft>[];
      final pending = Completer<void>();
      await mount(
        tester,
        NotificationsPage(
          administration: api,
          onCreate: (draft) async {
            sent.add(draft);
            if (sent.length == 1) {
              throw const HarbourApiException('Send failed. Retry.');
            }
            await pending.future;
          },
        ),
      );
      await tester.tap(find.text('Create notification'));
      await tester.pumpAndSettle();
      expect(find.text('Recipient user IDs'), findsNothing);
      await tester.enterText(field('Title'), 'Cargo ready');
      await tester.enterText(field('Content'), 'Please inspect');
      await tester.tap(find.text('Create and dispatch'));
      await tester.pumpAndSettle();
      expect(find.text('Select at least one employee.'), findsOneWidget);
      await choose(tester, 42);
      await choose(tester, 43);
      await choose(tester, 42);
      expect(find.byType(InputChip), findsNWidgets(2));
      tester
          .widget<InputChip>(find.byKey(const ValueKey('recipient-43')))
          .onDeleted!();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create and dispatch'));
      await tester.pumpAndSettle();
      expect(sent.single.recipients.map((r) => r.userId), [42]);
      expect(find.text('Send failed. Retry.'), findsOneWidget);
      expect(
        tester.widget<TextField>(field('Title')).controller!.text,
        'Cargo ready',
      );
      expect(find.byKey(const ValueKey('recipient-42')), findsOneWidget);
      await tester.tap(find.text('Create and dispatch'));
      await tester.pump();
      await tester.tap(find.text('Sending…'));
      await tester.pump();
      expect(sent.length, 2);
      expect(find.byType(AlertDialog), findsOneWidget);
      pending.complete();
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'directory search, later pages, and load retry preserve selected employees',
    (tester) async {
      final api = Directory()..fail = true;
      await mount(
        tester,
        NotificationsPage(administration: api, onCreate: (_) async {}),
      );
      await tester.tap(find.text('Create notification'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add employee'));
      await tester.pumpAndSettle();
      expect(find.text('Directory unavailable'), findsOneWidget);
      api.fail = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Next employees'));
      await tester.pumpAndSettle();
      expect(api.calls.last, ('', 2));
      await tester.tap(find.byKey(const ValueKey('employee-62')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add employee'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Search name or email'), 'Alice');
      await tester.tap(find.byTooltip('Search employees'));
      await tester.pumpAndSettle();
      expect(api.calls.last, ('Alice', 1));
      await tester.tap(find.byKey(const ValueKey('employee-42')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('recipient-62')), findsOneWidget);
      expect(find.byKey(const ValueKey('recipient-42')), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'dispatch retry retains role and importance; all-users creation remains supported',
    (tester) async {
      final sent = <List<NotificationRecipientInput>>[];
      NotificationDraft? created;
      await mount(
        tester,
        NotificationsPage(
          administration: Directory(),
          notifications: [
            HarbourNotificationSummary(
              notification: notification,
              recipientCount: 1,
              readCount: 0,
            ),
          ],
          recipientRoles: const [
            NotificationRecipientRole(id: 7, name: 'Port staff', userCount: 4),
          ],
          onCreate: (draft) async => created = draft,
          onDispatch: (id, recipients) async {
            expect(id, 9);
            sent.add(recipients);
            if (sent.length == 1) {
              throw const HarbourApiException('Dispatch failed');
            }
          },
        ),
      );
      await tester.ensureVisible(find.byTooltip('Dispatch to more users'));
      await tester.tap(find.byTooltip('Dispatch to more users'));
      await tester.pumpAndSettle();
      await mode(tester, 'Everyone with a role');
      await tester.tap(find.byType(DropdownButtonFormField<int>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Port staff (4 users)').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mark this dispatch as important'));
      await tester.tap(find.text('Dispatch'));
      await tester.pumpAndSettle();
      expect(find.text('Dispatch failed'), findsOneWidget);
      expect(sent.single.single.roleId, 7);
      expect(sent.single.single.isImportant, isTrue);
      await tester.tap(find.text('Dispatch'));
      await tester.pumpAndSettle();
      expect(sent.last.single.roleId, 7);
      expect(find.byType(AlertDialog), findsNothing);
      await tester.tap(find.text('Create notification'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Title'), 'Announcement');
      await tester.enterText(field('Content'), 'All staff');
      await mode(tester, 'All users');
      await tester.tap(find.text('Create and dispatch'));
      await tester.pumpAndSettle();
      expect(created!.recipients.single.allUsers, isTrue);
      expect(tester.takeException(), isNull);
    },
  );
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
    if (fail) throw const HarbourApiException('Directory unavailable');
    return pb.ListUsersResponse(
      results: List.generate(query.isNotEmpty || page == 2 ? 1 : 20, (index) {
        final id = 42 + (page - 1) * 20 + index;
        return pb.UserSummary(
          user: pb.User(
            id: Int64(id),
            username: 'user$id',
            displayName: id == 42 ? 'Alice' : 'Staff $id',
            email: 'user$id@example.test',
          ),
        );
      }),
      pagination: pb.PaginationResponse(
        currentPage: page,
        totalPage: query.isEmpty ? 2 : 1,
      ),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
