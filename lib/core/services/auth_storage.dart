import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../auth/user_role.dart';

class AuthStorage {
  AuthStorage._();

  static final AuthStorage instance = AuthStorage._();

  static String? accessToken;

  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userRoleKey = 'user_role';

  bool get isLoggedIn => accessToken != null;

  Future<void> saveSession({
    required String accessToken,
    required UserRole role,
    String? refreshToken,
  }) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
    await _storage.write(key: _userRoleKey, value: role.storageValue);
    if (refreshToken != null) {
      await _storage.write(key: _refreshTokenKey, value: refreshToken);
    }
    AuthStorage.accessToken = accessToken;
  }

  /// Persists the `{token, role}` data returned by the salon API login route.
  Future<void> saveApiSession(Map<String, dynamic> data) async {
    final token = data['token'];
    final roleValue = data['role'];
    final role = roleValue is String ? UserRole.fromApi(roleValue) : null;
    if (token is! String || token.isEmpty || role == null) {
      throw const FormatException(
        'Login response has an invalid token or role.',
      );
    }
    await saveSession(accessToken: token, role: role);
  }

  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: _accessTokenKey, value: token);
    accessToken = token;
  }

  Future<void> saveRefreshToken(String refreshToken) async {
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }

  Future<String?> getAccessToken() async {
    final token = await _storage.read(key: _accessTokenKey);
    accessToken = token;
    return token;
  }

  Future<String?> getRefreshToken() => _storage.read(key: _refreshTokenKey);

  Future<UserRole?> getUserRole() async {
    final role = await _storage.read(key: _userRoleKey);
    return UserRole.fromApi(role);
  }

  Future<void> clearSession() async {
    await _storage.deleteAll();
    accessToken = null;
  }

  /// Kept for callers that previously used this method to log out.
  Future<void> clearTokens() => clearSession();
}
