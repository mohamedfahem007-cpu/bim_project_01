import 'package:bim/core/services/dio_clinet.dart';
import 'package:bim/data/datasources/auth_remot_data_source.dart';

class AuthRepository {
  final AuthRemoteDataSource remote;
  final DioClient api;

  AuthRepository(this.remote, this.api);

  /// LOGIN logic + token save
  Future<bool> login(String email, String password) async {
    final data = await remote.login(email, password);

    final token = data["token"];
    final refresh = data["refresh_token"];

    if (token != null) {
      await api.saveToken(accessToken: token, refreshToken: refresh);
      return true;
    }

    return false;
  }

  /// GET PROFILE after login
  Future<Map<String, dynamic>> fetchProfile() async {
    return await remote.getProfile();
  }
}
