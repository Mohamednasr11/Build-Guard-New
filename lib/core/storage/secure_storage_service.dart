import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';
  static const _userIdkey = 'user_id';
  static const _fullNameKey = 'full_name';
  static const _emailKey = 'email';

  static Future<void> saveAutData({
    required String token,
    required String userId,
    required String fullName,
    required String email,
  }) async {
    await _storage.write(key: _tokenKey, value: token);
    await _storage.write(key: _userIdkey, value: userId);
    await _storage.write(key: _fullNameKey, value: fullName);
    await _storage.write(key: _emailKey, value: email);
  }

  static Future<String?> getToken() => _storage.read(key: _tokenKey);
  static Future<String?> getUserId() => _storage.read(key: _userIdkey);
  static Future<String?> getFullName() => _storage.read(key: _fullNameKey);
  static Future<String?> getEmail() => _storage.read(key: _emailKey);

  static Future<void> clearData() async {
    await _storage.deleteAll();
  }
}
