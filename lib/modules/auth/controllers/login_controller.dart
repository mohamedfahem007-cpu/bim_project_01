import 'package:bim/data/api/api_service.dart';
import 'package:bim/routes/app_pages.dart';
import 'package:bim/widgets/app_dialog.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final email = "".obs;
  final password = "".obs;

  final isLoading = false.obs;

  Future<void> login() async {
    if (email.value.isEmpty || password.value.isEmpty) {
      AppDialogs.showWarning('login_empty_fields'.tr);
      return;
    }

    try {
      isLoading.value = true;

      final res = await ApiService.post("api/v1/login", {
        "email": email.value,
        "password": password.value,
      });

      if (res == null) {
        AppDialogs.showError("server_error".tr);
        return;
      }

      if (res["status"] == true) {
        /// SAVE TOKEN
        ApiService.setToken(res["data"]["token"]);

        /// SUCCESS MESSAGE
        AppDialogs.showSuccess(
          "login_success".tr,
          onConfirm: () {
            Get.offAllNamed(AppRoutes.home);
          },
        );
      } else {
        AppDialogs.showError(res["message"] ?? "login_failed".tr);
      }
    } catch (e) {
      AppDialogs.showError("server_error".tr);
    } finally {
      isLoading.value = false;
    }
  }
}
