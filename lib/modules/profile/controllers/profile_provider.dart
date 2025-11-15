import 'package:get/get.dart';
import '../data/profile_repository.dart';

class ProfileProvider extends GetxController {
  final ProfileRepository repo;

  ProfileProvider(this.repo);

  // STATE
  var loading = false.obs;
  var profile = {}.obs;
  var posts = [].obs;
  var albums = [].obs;
  var businessInfo = {}.obs;

  // LOAD ALL DATA
  Future<void> loadAll(int userId, {bool refresh = false}) async {
    if (!refresh && profile.isNotEmpty) return;

    loading.value = true;

    try {
      final p = await repo.loadProfile();
      profile.value = p;

      posts.value = await repo.loadPosts(userId);
      albums.value = await repo.loadAlbums(userId);
      businessInfo.value = await repo.loadBusinessInfo(userId);
    } catch (e) {
      print("❌ Error loading profile: $e");
    } finally {
      loading.value = false;
    }
  }

  // UPDATE PROFILE
  Future<bool> updateProfile(Map<String, dynamic> data) async {
    loading.value = true;

    final success = await repo.updateProfile(data);

    loading.value = false;

    if (success) {
      Get.snackbar("success".tr, "profile_updated".tr);
      await loadAll(profile["id"], refresh: true);
    } else {
      Get.snackbar("error".tr, "update_failed".tr);
    }

    return success;
  }
}
