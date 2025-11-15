import 'package:bim/modules/profile/widget/profile_actions.dart';
import 'package:bim/modules/profile/widget/profile_counters.dart';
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
    controller.loadProfile("1");

    return Scaffold(
      body: Obx(() {
        if (controller.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final p = controller.profile.value;

        if (p == null) {
          return Center(child: Text("no_data".tr));
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              ProfileHeader(
                coverUrl: p.coverImageUrl,
                logoUrl: p.logoImageUrl,
                name: p.name,
                category: p.category,
                profileCode: p.profileCode,
                onChangeCover: controller.changeCoverImage(),
                onChangeLogo: controller.changeLogoImage,
                onDownloadQR: controller.downloadProfileQR,
              ),

              const SizedBox(height: 20),

              ProfileActions(
                onCall: () {},
                onWhatsapp: () {},
                onFollow: () {},
                isFollowing: false,
              ),

              const SizedBox(height: 20),

              ProfileSocialLinksRow(
                facebook: "",
                instagram: "",
                tiktok: "",
                website: "",
              ),

              const SizedBox(height: 20),

              ProfileTabs(selected: 0, onSelect: (i) {}),
            ],
          ),
        );
      }),
    );
  }
}
