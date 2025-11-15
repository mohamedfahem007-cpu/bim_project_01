import 'package:bim/widgets/app_loader_overlay.dart';
import 'package:bim/widgets/controls/app_text_field.dart';
import 'package:bim/widgets/core/app_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileController());

    return Scaffold(
      appBar: AppBar(title: Text("edit_profile".tr)),

      body: AppLoaderOverlay(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// COVER IMAGE
              GestureDetector(
                onTap: controller.pickCover,
                child: Container(
                  height: 160,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.grey.shade300,
                    image: controller.coverFile != null
                        ? DecorationImage(
                            image: FileImage(controller.coverFile!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: controller.coverFile == null
                      ? Center(
                          child: Icon(
                            Icons.add_photo_alternate,
                            size: 40,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        )
                      : const SizedBox(),
                ),
              ),

              const SizedBox(height: 16),

              /// LOGO
              Center(
                child: GestureDetector(
                  onTap: controller.pickLogo,
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.15),
                    backgroundImage: controller.logoFile != null
                        ? FileImage(controller.logoFile!)
                        : null,
                    child: controller.logoFile == null
                        ? Icon(
                            Icons.camera_alt,
                            size: 32,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// BUSINESS NAME
              AppTextField(label: "name".tr, controller: controller.name),

              const SizedBox(height: 16),

              /// PHONE
              AppTextField(
                label: "phone".tr,
                controller: controller.phone,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              /// WHATSAPP
              AppTextField(
                label: "whatsapp_number".tr,
                controller: controller.whatsapp,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              /// LOCATION (GPS)
              GestureDetector(
                onTap: controller.pickLocation,
                child: AbsorbPointer(
                  child: AppTextField(
                    label: "location".tr,
                    controller: controller.location,
                    readOnly: true,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// CATEGORY
              AppTextField(
                label: "category".tr,
                controller: controller.category,
              ),

              const SizedBox(height: 16),

              /// SUBCATEGORY
              AppTextField(
                label: "sub_category".tr,
                controller: controller.subCategory,
              ),

              const SizedBox(height: 20),

              /// ABOUT
              AppTextField(
                label: "about".tr,
                controller: controller.about,
                maxLength: 200,
              ),

              const SizedBox(height: 20),

              /// PRIVACY
              Row(
                children: [
                  Obx(
                    () => Checkbox(
                      value: controller.isPublic.value,
                      onChanged: (v) => controller.isPublic.value = v ?? true,
                    ),
                  ),
                  Text("public_profile".tr),
                ],
              ),

              const SizedBox(height: 24),

              /// SAVE BUTTON
              Obx(
                () => AppElevatedButton(
                  text: controller.isSaving.value ? "saving".tr : "save".tr,
                  onPressed: controller.isSaving.value
                      ? null
                      : controller.saveChanges,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
