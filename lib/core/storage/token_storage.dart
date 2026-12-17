// lib/core/storage/token_storage.dart
// pubspec: flutter_secure_storage: ^9.2.2
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

/// Holds the auth token.
///  - always kept in memory for the current session (use it in a Dio
///    interceptor to authenticate requests);
///  - written to encrypted storage ONLY when the user ticked "Remember me".
@lazySingleton
class TokenStorage {
  static const _key = AppConstants.tokenKey;
  bool _isLoaded = false;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  String? _token;
  //use this function to get the user token and use it
  Future<String?> getToken() async {
    if (!_isLoaded) {
      await loadPersistedToken();
    }

    return _token;
  }

  Future<void> saveToken(String token, {required bool persist}) async {
    _token = token;
    if (persist) {
      await _storage.write(key: _key, value: token);
    } else {
      // Logged in without "remember me": forget any older saved session.
      await _storage.delete(key: _key);
    }
  }

  /// Call once at app start. Returns true if a remembered session exists.
  Future<void> loadPersistedToken() async {
    try {
      _token = await _storage.read(key: AppConstants.tokenKey);
    } catch (e) {
      _token = null;
    } finally {
      _isLoaded = true;
    }
  }

  /// Call on logout.
  Future<void> clear() async {
    _token = null;
    await _storage.delete(key: _key);
  }
}
