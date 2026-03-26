import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';
  static const _userIdkey = 'user_id';

  static Future<void> saveAutData({
    required String token,
    required String userId,
  }) async {
    await _storage.write(key: _tokenKey, value: token);
    await _storage.write(key: _userIdkey, value: userId);
  }
  static Future<String?>getToken()=>_storage.read(key: _tokenKey);
  static Future<String?>getUserId()=>_storage.read(key: _userIdkey);
  static Future<void>clearData()async{
    await _storage.deleteAll();
  }
}
