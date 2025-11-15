import 'package:bim/modules/profile/controllers/profile_controller.dart';
import 'package:bim/modules/profile/widget/profile_actions.dart';
import 'package:bim/modules/profile/widget/profile_header.dart';
import 'package:bim/modules/profile/widget/profile_social_links_row.dart';
import 'package:bim/modules/profile/widget/profile_tabs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final profile = controller.profile.value!;
        final isOwner = controller.isOwner;

        return RefreshIndicator(
          onRefresh: controller.loadProfile,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                /// HEADER
                ProfileHeader(
                  cover: profile.cover,
                  logo: profile.logo,
                  name: profile.name,
                  category: profile.category,
                  subCategory: profile.subCategory,
                  location: profile.locationText,
                  onEdit: isOwner ? controller.goToEditPage : null,
                  onQr: controller.downloadQrCode,
                ),

                const SizedBox(height: 14),

                /// ACTION BUTTONS
                ProfileActions(
                  onCall: controller.callBusiness,
                  onWhatsapp: controller.openWhatsapp,
                  onFollow: controller.toggleFollow,
                  isFollowing: controller.isFollowing.value,
                ),

                const SizedBox(height: 16),

                /// SOCIAL LINKS
                ProfileSocialLinksRow(
                  facebook: profile.facebook,
                  instagram: profile.instagram,
                  tiktok: profile.tiktok,
                  website: profile.website,
                ),

                const SizedBox(height: 16),

                /// TABS
                ProfileTabs(
                  selectedIndex: controller.selectedTab.value,
                  onSelect: controller.changeTab,
                ),

                const SizedBox(height: 10),

                /// TAB CONTENT
                controller.selectedTab.value == 0
                    ? controller.buildPosts()
                    : controller.buildAlbums(),
              ],
            ),
          ),
        );
      }),
    );
  }
}
