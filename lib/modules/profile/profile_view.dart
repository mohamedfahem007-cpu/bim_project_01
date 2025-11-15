import 'package:bim/modules/profile/widget/profile_actions.dart';
import 'package:bim/modules/profile/widget/profile_header.dart';
import 'package:bim/modules/profile/widget/profile_social_links_row.dart';
import 'package:bim/modules/profile/widget/profile_tabs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  final String userId;

  const ProfileView({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    controller.loadProfile(userId);

    return Scaffold(
      body: Obx(() {
        if (controller.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final p = controller.profile.value!;
        return SingleChildScrollView(
          child: Column(
            children: [
              /// HEADER
              ProfileHeader(
                coverUrl: p.coverImageUrl,
                logoUrl: p.logoImageUrl,
                name: p.name,
                category: p.category,
                profileCode: p.profileCode,
                onChangeCover: controller.changeCoverImage,
                onChangeLogo: controller.changeLogoImage,
                onDownloadQR: controller.downloadProfileQR,
              ),

              const SizedBox(height: 10),

              /// ACTION BUTTONS
              ProfileActions(
                onCall: controller.call,
                onWhatsapp: controller.whatsapp,
                onFollow: controller.follow,
                isFollowing: p.isFollowing,
              ),

              const SizedBox(height: 16),

              /// SOCIAL LINKS
              ProfileSocialLinksRow(
                facebook: p.facebook,
                instagram: p.instagram,
                tiktok: p.tiktok,
                website: p.website,
              ),

              const SizedBox(height: 20),

              /// TABS
              Obx(
                () => ProfileTabs(
                  selected: controller.selectedTab.value,
                  onSelect: controller.changeTab,
                ),
              ),

              const SizedBox(height: 20),

              /// CONTENT (Posts / Albums)
              Obx(
                () => controller.selectedTab.value == 0
                    ? _buildPosts()
                    : _buildAlbums(),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildPosts() {
    return SizedBox(height: 200, child: Center(child: Text("posts".tr)));
  }

  Widget _buildAlbums() {
    return SizedBox(height: 200, child: Center(child: Text("albums".tr)));
  }
}
