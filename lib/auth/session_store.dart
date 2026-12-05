import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SavedSession {
  const SavedSession({
    required this.server,
    required this.tenant,
    required this.refreshToken,
  });
  final String server;
  final String tenant;
  final String refreshToken;
}

abstract interface class SessionStore {
  Future<SavedSession?> read();
  Future<void> save(SavedSession session);
  Future<void> clear();
}

class SecureSessionStore implements SessionStore {
  const SecureSessionStore({this.storage = const FlutterSecureStorage()});
  final FlutterSecureStorage storage;
  static const _key = 'harbour.auth.session.v1';
  @override
  Future<SavedSession?> read() async {
    final value = await storage.read(key: _key);
    if (value == null) return null;
    try {
      final data = jsonDecode(value) as Map<String, dynamic>;
      final server = data['server'] as String,
          tenant = data['tenant'] as String,
          token = data['refreshToken'] as String;
      if (server.isEmpty || tenant.isEmpty || token.isEmpty) {
        throw const FormatException();
      }
      return SavedSession(server: server, tenant: tenant, refreshToken: token);
    } catch (_) {
      await clear();
      return null;
    }
  }

  @override
  Future<void> save(SavedSession session) => storage.write(
    key: _key,
    value: jsonEncode({
      'server': session.server,
      'tenant': session.tenant,
      'refreshToken': session.refreshToken,
    }),
  );
  @override
  Future<void> clear() => storage.delete(key: _key);
}

abstract interface class PersistentSessionGateway {
  String? get sessionRefreshToken;
  set onSessionTokenChanged(void Function(String)? listener);
  Future<void> restoreSession(String refreshToken);
}
