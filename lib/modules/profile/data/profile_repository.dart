import 'profile_api_service.dart';

class ProfileRepository {
  final ProfileApiService api;

  ProfileRepository(this.api);

  // LOAD PROFILE
  Future<Map<String, dynamic>> loadProfile() async {
    try {
      final response = await api.getProfile();
      return response.data["data"] ?? {};
    } catch (e) {
      throw Exception("failed_to_load_profile");
    }
  }

  // UPDATE PROFILE
  Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      await api.updateProfile(data);
      return true;
    } catch (e) {
      return false;
    }
  }

  // LOAD POSTS
  Future<List<dynamic>> loadPosts(int userId) async {
    try {
      final response = await api.getUserPosts(userId);
      return response.data["data"] ?? [];
    } catch (e) {
      return [];
    }
  }

  // LOAD ALBUMS
  Future<List<dynamic>> loadAlbums(int userId) async {
    try {
      final response = await api.getUserAlbums(userId);
      return response.data["data"] ?? [];
    } catch (e) {
      return [];
    }
  }

  // LOAD BUSINESS INFO
  Future<Map<String, dynamic>> loadBusinessInfo(int userId) async {
    try {
      final response = await api.getBusinessInfo(userId);
      return response.data["data"] ?? {};
    } catch (e) {
      return {};
    }
  }
}
