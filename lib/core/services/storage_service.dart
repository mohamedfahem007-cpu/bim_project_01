import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';

class StorageService {
  final FlutterSecureStorage _secure = const FlutterSecureStorage();
  final GetStorage _box = GetStorage();

  // مفاتيح
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';

  // Future<void> saveToken(String token) async {
  //   await _secure.write(key: _tokenKey, value: token);
  // }

  Future<String> saveToken({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _secure.write(key: _tokenKey, value: accessToken);
    await _secure.write(key: _refreshTokenKey, value: refreshToken);
    return accessToken;
  }

  Future<String?> getToken() async {
    return await _secure.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _secure.delete(key: _tokenKey);
  }

  // GetStorage (غير حساس) للاعدادات
  void saveSetting(String key, dynamic value) {
    _box.write(key, value);
  }

  dynamic readSetting(String key) {
    return _box.read(key);
  }
}
