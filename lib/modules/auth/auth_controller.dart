import 'package:get/get.dart';
import '../../data/repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository repo;

  AuthController(this.repo);

  var isLoading = false.obs;

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      final success = await repo.login(email, password);

      if (success) {
        Get.snackbar("Success", "Login completed");
        Get.offAllNamed("/home");
      } else {
        Get.snackbar("Error", "Wrong email or password");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
