import 'dart:io';
import 'package:bim/data/api/api_service.dart';
import 'package:bim/modules/profile/model/profile_model.dart';
import 'package:bim/widgets/app_dialog.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final loading = false.obs;
  final profile = Rxn<ProfileModel>();

  /// images
  final coverFile = Rxn<File>();
  final logoFile = Rxn<File>();

  /// follow state
  final isFollowing = false.obs;

  Future<void> loadProfile(String userId) async {
    loading.value = true;

    final res = await ApiService.get("api/v1/profile/$userId");

    if (res != null && res["data"] != null) {
      profile.value = ProfileModel.fromJson(res["data"]);

      /// FOLLOW STATUS
      isFollowing.value = res["data"]["is_following"] ?? false;
    } else {
      AppDialogs.showError("profile_load_failed".tr);
    }

    loading.value = false;
  }

  // ---------------------------------------------------------------------------
  // CHANGE COVER
  // ---------------------------------------------------------------------------
  Future<void> changeCoverImage() async {
    coverFile.value = null; // سيضاف لاحقاً ImagePicker
    AppDialogs.showWarning("feature_not_ready".tr);
  }

  // ---------------------------------------------------------------------------
  // CHANGE LOGO
  // ---------------------------------------------------------------------------
  Future<void> changeLogoImage() async {
    logoFile.value = null; // placeholder
    AppDialogs.showWarning("feature_not_ready".tr);
  }

  // ---------------------------------------------------------------------------
  // FOLLOW / UNFOLLOW
  // ---------------------------------------------------------------------------
  Future<void> toggleFollow(String userId) async {
    final res = await ApiService.post("api/v1/follow/$userId", {});

    if (res != null && res["status"] == true) {
      isFollowing.value = !isFollowing.value;
    } else {
      AppDialogs.showError("action_failed".tr);
    }
  }

  // ---------------------------------------------------------------------------
  // DOWNLOAD PROFILE QR
  // ---------------------------------------------------------------------------
  Future<void> downloadProfileQR() async {
    AppDialogs.showWarning("feature_not_ready".tr);
  }
}
