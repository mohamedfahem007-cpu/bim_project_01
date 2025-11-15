import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/controls/app_text_field.dart';
import '../../../widgets/core/app_elevated_button.dart';
import '../auth_controller.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: Text("login_title".tr)),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            AppTextField(label: "email".tr, controller: email),

            const SizedBox(height: 16),

            AppTextField(
              label: "password".tr,
              controller: password,
              isPassword: true,
            ),

            const SizedBox(height: 30),

            Obx(
              () => AppElevatedButton(
                text: controller.isLoading.value
                    ? "loading".tr
                    : "login_button".tr,
                onPressed: controller.isLoading.value
                    ? null
                    : () => controller.login(
                        email.text.trim(),
                        password.text.trim(),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
