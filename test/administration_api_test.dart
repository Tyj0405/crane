import 'dart:convert';
import 'dart:typed_data';
import 'package:connectrpc/connect.dart' as connect;
import 'package:crane/api/harbour_api.dart';
import 'package:crane/gen/harbour/user/v1/service.pb.dart' as u;
import 'package:crane/gen/harbour/auth/v1/service.pb.dart' as auth;
import 'package:crane/gen/harbour/account/v1/service.pb.dart' as a;
import 'package:crane/gen/harbour/types/v1/user.pb.dart' as t;
import 'package:crane/gen/harbour/types/v1/pagination.pb.dart' as t;
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protobuf/protobuf.dart';

void main() {
  test('user name and role filters reach serialized API request', () async {
    final wire = FakeServer();
    final api = HarbourApi('http://test.invalid', httpClient: wire.call);
    await api.administration.listUsers(query: 'Alice', roleId: 7, page: 2);
    final req = wire.userQueries.single;
    expect(req.query, 'Alice');
    expect(req.roleIds, [Int64(7)]);
    expect(req.pagination.page, 2);
    expect(req.pagination.pageSize, 20);
    await api.administration.updateUserPassword(42, 'test-password-for-user');
    expect(wire.passwordUpdates.single.userId, Int64(42));
    expect(wire.passwordUpdates.single.password, 'test-password-for-user');
  });

  test(
    'impersonation isolates headers and refreshed token remains original session',
    () async {
      final wire = FakeServer();
      final api = HarbourApi('http://test.invalid', httpClient: wire.call);
      await api.login(
        tenantId: 'demo',
        username: 'admin',
        password: 'test-password',
      );
      final acting = await api.impersonateUser(42) as HarbourApi;
      expect(acting.currentUserId, 42);
      await acting.administration.listUsers();
      expect(wire.headers.last['X-Impersonate-User'], '42');
      expect(wire.headers.last['X-Impersonate-Id'], '42');
      expect(wire.headers.last['Authorization'], 'Bearer token-1');
      await api.administration.listUsers();
      expect(wire.headers.last['X-Impersonate-User'], isNull);
      expect(wire.headers.last['X-Impersonate-Id'], isNull);
      wire.expireNext = true;
      await acting.administration.listUsers();
      expect(wire.refreshHeaders!.contains('X-Impersonate-User'), false);
      expect(wire.refreshHeaders!.contains('X-Impersonate-Id'), false);
      expect(wire.headers.last['Authorization'], 'Bearer token-2');
      expect(wire.headers.last['X-Impersonate-User'], '42');
      await api.administration.listUsers();
      expect(wire.headers.last['Authorization'], 'Bearer token-2');
      expect(wire.headers.last['X-Impersonate-User'], isNull);
      await expectLater(
        acting.reauthenticate('password'),
        throwsA(isA<HarbourApiException>()),
      );
    },
  );

  test(
    'refuse impersonation if server silently returns original account',
    () async {
      final wire = FakeServer()..ignoreImpersonation = true;
      final api = HarbourApi('http://test.invalid', httpClient: wire.call);
      await expectLater(
        api.impersonateUser(42),
        throwsA(isA<HarbourApiException>()),
      );
      await api.administration.listUsers();
      expect(wire.headers.last['X-Impersonate-User'], isNull);
    },
  );
}

class FakeServer {
  final userQueries = <u.ListUsersRequest>[];
  final passwordUpdates = <u.UpdateUserPasswordRequest>[];
  final headers = <connect.Headers>[];
  connect.Headers? refreshHeaders;
  bool expireNext = false, ignoreImpersonation = false;
  Future<connect.HttpResponse> call(connect.HttpRequest req) async {
    final bytes = <int>[];
    if (req.body != null) {
      await for (final chunk in req.body!) {
        bytes.addAll(chunk);
      }
    }
    headers.add(req.header);
    final path = Uri.parse(req.url).path;
    final GeneratedMessage response;
    if (path.endsWith('/Login')) {
      response = auth.LoginResponse(
        accessToken: 'token-1',
        refreshToken: 'refresh-1',
        twoFactor: false,
      );
    } else if (path.endsWith('/RefreshToken')) {
      refreshHeaders = req.header;
      response = auth.RefreshTokenResponse(
        accessToken: 'token-2',
        refreshToken: 'refresh-2',
      );
    } else if (path.endsWith('/ViewAccount')) {
      final id = ignoreImpersonation
          ? 1
          : int.parse(req.header['X-Impersonate-User'] ?? '1');
      response = a.ViewAccountResponse(info: t.User(id: Int64(id)));
    } else if (path.endsWith('/ListUsers')) {
      if (expireNext) {
        expireNext = false;
        return connect.HttpResponse(
          401,
          connect.Headers()..['content-type'] = 'application/json',
          Stream.value(
            Uint8List.fromList(
              utf8.encode(
                '{"code":"unauthenticated","message":"not authenticated"}',
              ),
            ),
          ),
          connect.Headers(),
        );
      }
      // Connect may use GET for idempotent requests.
      final uri = Uri.parse(req.url);
      final input = bytes.isNotEmpty
          ? bytes
          : base64Url.decode(
              base64Url.normalize(uri.queryParameters['message']!),
            );
      userQueries.add(u.ListUsersRequest.fromBuffer(input));
      response = u.ListUsersResponse(
        pagination: t.PaginationResponse(currentPage: 1, totalPage: 1),
      );
    } else if (path.endsWith('/UpdateUserPassword')) {
      passwordUpdates.add(u.UpdateUserPasswordRequest.fromBuffer(bytes));
      response = u.UpdateUserPasswordResponse();
    } else {
      throw StateError('Unexpected endpoint $path');
    }
    return connect.HttpResponse(
      200,
      connect.Headers()..['content-type'] = 'application/proto',
      Stream.value(response.writeToBuffer()),
      connect.Headers(),
    );
  }
}
