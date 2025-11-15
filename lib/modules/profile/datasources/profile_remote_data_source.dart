import 'package:bim/data/api/api_service.dart';
import 'package:bim/modules/profile/model/profile_model.dart';
import 'package:dio/dio.dart';

class ProfileRemoteDataSource {
  final ApiService apiService;

  ProfileRemoteDataSource(this.apiService);

  Future<ProfileModel> getProfile({int? userId}) async {
    try {
      final endpoint = userId == null
          ? 'api/v1/profile'
          : 'api/v1/profile/$userId';
      final resp = await apiService.dio.get(endpoint);
      final data = resp.data;
      // adjust path if API returns {data: {...}}
      final profileJson = data['data'] ?? data;
      return ProfileModel.fromJson(profileJson);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  Future<List<dynamic>> getPosts({int? userId, int page = 1}) async {
    try {
      final resp = await apiClient.dio.get(
        'api/v1/get/posts',
        queryParameters: {if (userId != null) 'user_id': userId, 'page': page},
      );
      final data = resp.data;
      return data['data'] ?? [];
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  Future<List<dynamic>> getAlbums({int? userId}) async {
    try {
      final resp = await apiClient.dio.get(
        'api/v1/albums',
        queryParameters: {if (userId != null) 'user_id': userId},
      );
      final data = resp.data;
      return data['data'] ?? [];
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  Future<bool> followUser(int targetUserId) async {
    try {
      final resp = await apiClient.dio.post(
        'api/v1/follow/user',
        data: {'user_id': targetUserId},
      );
      return (resp.data != null && resp.data['success'] == true) ||
          resp.statusCode == 200;
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  Future<bool> unfollowUser(int targetUserId) async {
    try {
      final resp = await apiClient.dio.post(
        'api/v1/unfollow/user',
        data: {'user_id': targetUserId},
      );
      return (resp.data != null && resp.data['success'] == true) ||
          resp.statusCode == 200;
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }
}
