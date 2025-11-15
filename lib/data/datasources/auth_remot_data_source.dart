import 'package:bim/core/config/api_links.dart';
import 'package:bim/core/services/dio_clinet.dart';
import 'package:dio/dio.dart';

class AuthRemoteDataSource {
  final DioClient api;

  AuthRemoteDataSource(this.api);

  /// LOGIN API
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final Response res = await api.post(
        ApiLinks.login,
        data: {"email": email, "password": password},
      );

      return res.data; // return full JSON
    } catch (e) {
      rethrow;
    }
  }

  /// PROFILE API
  Future<Map<String, dynamic>> getProfile() async {
    try {
      final res = await api.get(ApiLinks.profile);
      return res.data;
    } catch (e) {
      rethrow;
    }
  }
}
