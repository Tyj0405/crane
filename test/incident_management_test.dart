import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:connectrpc/connect.dart' as connect;
import 'package:crane/api/harbour_api.dart';
import 'package:crane/gen/harbour/incident/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/file/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/incident/v1/service.pb.dart' as pb;
import 'package:crane/operations/models.dart';
import 'package:crane/operations/incident_details_dialog.dart';
import 'package:crane/operations/incident_log_edit_dialog.dart';
import 'package:crane/operations/mobile/mobile_incidents_page.dart';

final _date = DateTime(2026, 11, 1);
const _image = RecordImage(
  file: SchemaFile(
    id: 9,
    filename: 'evidence.png',
    url: '',
    sizeKb: 1,
    mimetype: 'image/png',
    uploaderId: 1,
  ),
);
IncidentLog _log(int id) => IncidentLog(
  id: id,
  status: IncidentStatus.open,
  description: 'Log $id',
  createdAt: _date,
  images: const [_image],
);
Incident _incident(List<IncidentLog> logs) => Incident(
  id: 3,
  description: 'Incident',
  portId: 1,
  portName: 'Port',
  createdBy: 1,
  createdByName: 'Staff',
  createdAt: _date,
  logs: logs,
);

void main() {
  test('RPCs use correct IDs and text edits preserve attachments', () async {
    final transport = _Transport();
    final gateway = ConnectIncidentGateway(
      IncidentServiceClient(transport),
      FileServiceClient(transport),
    );
    await gateway.updateIncidentLog(_log(2));
    final update = transport.requests.single as pb.UpdateIncidentLogRequest;
    expect(update.id.toInt(), 2);
    expect(update.info.description, 'Log 2');
    expect(update.info.hasImageReplacement(), false);
    expect(update.info.hasRemarks(), true);
    expect(update.info.remarks, '');
    await gateway.removeIncidentLog(2);
    await gateway.deleteIncident(3);
    expect(
      (transport.requests[1] as pb.RemoveIncidentLogRequest).id.toInt(),
      2,
    );
    expect((transport.requests[2] as pb.DeleteIncidentRequest).id.toInt(), 3);
  });
  test('same-time logs select the larger ID like the server', () {
    expect(_incident([_log(1), _log(2)]).currentLog.id, 2);
  });
  testWidgets(
    'failed save retains input and can retry without duplicate submissions',
    (tester) async {
      final gateway = _Gateway()..fail = true;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) =>
                      IncidentLogEditDialog(log: _log(2), gateway: gateway),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextFormField).first,
        'Corrected description',
      );
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(find.text('Save failed'), findsOneWidget);
      expect(find.text('Corrected description'), findsOneWidget);
      gateway.fail = false;
      gateway.pending = Completer<void>();
      await tester.tap(find.text('Save changes'));
      await tester.pump();
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );
      expect(gateway.updates, 2);
      gateway.pending!.complete();
      await tester.pumpAndSettle();
      expect(find.byType(IncidentLogEditDialog), findsNothing);
      expect(gateway.lastLog!.description, 'Corrected description');
      expect(gateway.lastLog!.images.single.file.id, 9);
    },
  );
  testWidgets(
    'delete log requires confirmation, reloads, and protects final log',
    (tester) async {
      final gateway = _Gateway();
      var changed = 0;
      await _open(tester, gateway, () async {
        changed++;
      });
      await tester.tap(find.byKey(const ValueKey('delete-incident-log-2')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(gateway.removals, isEmpty);
      await tester.tap(find.byKey(const ValueKey('delete-incident-log-2')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(gateway.removals, [2]);
      expect(changed, 1);
      expect(find.byKey(const ValueKey('edit-incident-log-2')), findsNothing);
      expect(
        tester
            .widget<TextButton>(
              find.byKey(const ValueKey('delete-incident-log-1')),
            )
            .onPressed,
        isNull,
      );
    },
  );
  testWidgets(
    'delete incident failure remains open and success refreshes parent',
    (tester) async {
      final gateway = _Gateway()..fail = true;
      var changed = 0;
      await _open(tester, gateway, () async {
        changed++;
      });
      await tester.tap(find.text('Delete incident'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(find.text('Delete failed'), findsOneWidget);
      expect(find.byType(IncidentDetailsDialog), findsOneWidget);
      gateway.fail = false;
      await tester.tap(find.text('Delete incident'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(find.byType(IncidentDetailsDialog), findsNothing);
      expect(gateway.deleted, 3);
      expect(changed, 1);
    },
  );
  testWidgets(
    'mobile details expose log management and photos load only on click',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final gateway = _Gateway();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MobileIncidentsPage(
              staffId: 1,
              incidents: [
                _incident([_log(1)]),
              ],
              gateway: gateway,
              onCreate: (_) {},
              onAddLog: (_, _) {},
            ),
          ),
        ),
      );
      await tester.tap(find.text('INC-3'));
      await tester.pumpAndSettle();
      expect(find.text('Edit log'), findsOneWidget);
      expect(find.text('Delete incident'), findsOneWidget);
      expect(gateway.views, 0);
      await tester.tap(find.byType(ActionChip));
      await tester.pumpAndSettle();
      expect(gateway.views, 1);
      expect(find.byType(Image), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

Future<void> _open(
  WidgetTester tester,
  _Gateway gateway,
  Future<void> Function() changed,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => IncidentDetailsDialog(
                incident: gateway.current,
                gateway: gateway,
                onChanged: changed,
                onAppendLog: (_) {},
                onViewFile: gateway.viewFile,
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
}

class _Gateway implements IncidentGateway {
  bool fail = false;
  int updates = 0, views = 0;
  int? deleted;
  Completer<void>? pending;
  IncidentLog? lastLog;
  final removals = <int>[];
  Incident current = _incident([_log(1), _log(2)]);
  @override
  Future<void> updateIncidentLog(IncidentLog log) async {
    updates++;
    lastLog = log;
    if (fail) throw const HarbourApiException('Save failed');
    if (pending != null) await pending!.future;
  }

  @override
  Future<void> removeIncidentLog(int id) async {
    removals.add(id);
    current = _incident([_log(1)]);
  }

  @override
  Future<void> deleteIncident(int id) async {
    if (fail) throw const HarbourApiException('Delete failed');
    deleted = id;
  }

  @override
  Future<Incident> getIncident(int id) async => current;
  @override
  Future<Uint8List> viewFile(int id) async {
    views++;
    return base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+jRZkAAAAASUVORK5CYII=',
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Transport implements connect.Transport {
  final requests = <Object>[];
  @override
  Future<connect.UnaryResponse<I, O>> unary<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    I input, [
    connect.CallOptions? options,
  ]) async {
    requests.add(input);
    final Object response = switch (input) {
      pb.UpdateIncidentLogRequest() => pb.UpdateIncidentLogResponse(),
      pb.RemoveIncidentLogRequest() => pb.RemoveIncidentLogResponse(),
      pb.DeleteIncidentRequest() => pb.DeleteIncidentResponse(),
      _ => throw StateError('Unexpected request'),
    };
    return connect.UnaryResponse(
      spec,
      connect.Headers(),
      response as O,
      connect.Headers(),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
