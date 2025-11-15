import 'package:bim/modules/profile/widget/profile_counters.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {
  final int? userId;
  ProfileBinding({this.userId});

  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
