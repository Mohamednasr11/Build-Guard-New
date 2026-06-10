import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();
  static const String _tokenKey = 'auth_token';
  static const String _userIdkey = 'user_id';
  static const String _fullNameKey = 'full_name';
  static const String _emailKey = 'email';
  static const String _roleKey = 'role';
  static const String _phoneKey = 'phone_number';
  static const String _imageKey = 'profile_image';
  static const String _verifiedKey = 'is_verified';

  static Future<void> saveAuthData({
    required String token,
    required String userId,
    required String fullName,
    required String email,
    required String role,
    String? phoneNumber,
    String? image,
    bool? isVerified,
  }) async {
    await _storage.write(key: _tokenKey, value: token);
    await _storage.write(key: _userIdkey, value: userId);
    await _storage.write(key: _fullNameKey, value: fullName);
    await _storage.write(key: _emailKey, value: email);
    await _storage.write(key: _roleKey, value: role);
    if (phoneNumber != null) await _storage.write(key: _phoneKey, value: phoneNumber);
    if (image != null) await _storage.write(key: _imageKey, value: image);
    if (isVerified != null) await _storage.write(key: _verifiedKey, value: isVerified.toString());
  }

  static Future<String?> getToken() => _storage.read(key: _tokenKey);
  static Future<String?> getUserId() => _storage.read(key: _userIdkey);
  static Future<String?> getFullName() => _storage.read(key: _fullNameKey);
  static Future<String?> getEmail() => _storage.read(key: _emailKey);
  static Future<String?> getPhoneNumber() => _storage.read(key: _phoneKey);
  static Future<String?> getProfileImage() => _storage.read(key: _imageKey);
  static Future<bool?> getIsVerified() async {
    final verified = await _storage.read(key: _verifiedKey);
    return verified == 'true';
  }

  static Future<String?> getRole() async {
    return await _storage.read(key: _roleKey);
  }


  static Future<void> saveFullName(String fullName) async {
    await _storage.write(key: _fullNameKey, value: fullName);
  }

  static Future<void> saveProfileImage(String image) async {
    await _storage.write(key: _imageKey, value: image);
  }

  static Future<void> clearData() async {
    await _storage.deleteAll();
  }
}
