import 'package:bim/core/services/dio_clinet.dart';
import 'package:bim/data/datasources/auth_remot_data_source.dart';
import 'package:get/get.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() async {
    final api = await DioClient();
    final remote = AuthRemoteDataSource(api);
    final repo = AuthRepository(remote, api);

    Get.put(AuthController(repo));
  }
}
