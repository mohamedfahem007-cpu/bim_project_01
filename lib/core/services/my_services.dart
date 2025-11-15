import 'package:bim/core/services/dio_clinet.dart';
import 'package:get/get.dart';
import 'storage_service.dart';

class MyServices {
  static void init() {
    Get.put(StorageService());
    Get.put(DioClient());
  }
}
