import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shop_app/core/utils/dummy/shared%20_pref.dart';

/// Stores the auth token in the platform keystore (Keychain / Keystore)
/// instead of plain SharedPreferences.
class TokenStorage {
  TokenStorage._();

  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static const String _key = 'auth_token';

  static Future<String> read() async {
    final stored = await _storage.read(key: _key);
    if (stored != null && stored.isNotEmpty) return stored;

    // One-time migration: users logged in with an older version keep their
    // session, then the plain-text copy is removed.
    final legacy = PreferenceUtils.getString(SharedKeys.token);
    if (legacy.isNotEmpty) {
      await _storage.write(key: _key, value: legacy);
      await PreferenceUtils.removeData(SharedKeys.token);
      return legacy;
    }
    return '';
  }

  static Future<void> write(String value) =>
      _storage.write(key: _key, value: value);

  static Future<void> delete() => _storage.delete(key: _key);
}
