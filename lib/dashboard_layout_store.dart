import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores only block IDs, scoped to the server, tenant and effective user.
class DashboardLayoutStore {
  static String accountKey(String server, String tenant, int userId) {
    final uri = Uri.parse(server);
    final normalized = uri
        .replace(path: uri.path.replaceFirst(RegExp(r'/+$'), ''), fragment: '')
        .toString();
    return 'dashboard.layout.v1.${base64Url.encode(utf8.encode(jsonEncode([normalized, tenant.trim(), userId])))}';
  }

  Future<List<String>?> load(String key) =>
      SharedPreferencesAsync().getStringList(key);

  Future<void> save(String key, List<String> layout) =>
      SharedPreferencesAsync().setStringList(key, List<String>.of(layout));
}
