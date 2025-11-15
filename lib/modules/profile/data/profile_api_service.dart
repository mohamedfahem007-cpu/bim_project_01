import 'package:bim/core/constant/applink.dart';
import 'package:bim/data/api/api_service.dart';
import '../model/profile_model.dart';

class ProfileService {
  static Future<ProfileModel?> getProfile(String userId) async {
    final res = await ApiService.get("${AppLink.profile}/$userId");

    if (res != null && res["status"] == true) {
      return ProfileModel.fromJson(res["data"]);
    }

    return null;
  }
}
