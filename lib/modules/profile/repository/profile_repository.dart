import 'package:bim/modules/profile/model/profile_model.dart';

import '../datasources/profile_remote_data_source.dart';

class ProfileRepository {
  final ProfileRemoteDataSource remote;

  ProfileRepository(this.remote);

  Future<ProfileModel> fetchProfile({int? userId}) =>
      remote.getProfile(userId: userId);
  Future<List<dynamic>> fetchPosts({int? userId, int page = 1}) =>
      remote.getPosts(userId: userId, page: page);
  Future<List<dynamic>> fetchAlbums({int? userId}) =>
      remote.getAlbums(userId: userId);
  Future<bool> follow(int userId) => remote.followUser(userId);
  Future<bool> unfollow(int userId) => remote.unfollowUser(userId);
}
