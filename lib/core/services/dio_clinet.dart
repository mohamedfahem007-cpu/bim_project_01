import 'package:dio/dio.dart';
import '../constant/applink.dart';
import 'storage_service.dart';

class DioClient {
  final Dio _dio = Dio();

  Future<Response> post(
    String endpoint, {
    required Map<String, dynamic> data,
  }) async {
    return await _dio.post(endpoint, data: data);
  }

  Future<Response> get(String endpoint) async {
    return await _dio.get(endpoint);
  }

  // existing code

  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  late Dio dio;
  final StorageService _storage = StorageService();

  DioClient._internal() {
    BaseOptions options = BaseOptions(
      baseUrl: AppLink.baseUrl,
      connectTimeout: Duration(milliseconds: 20000),
      receiveTimeout: Duration(milliseconds: 20000),
      headers: {'Accept': 'application/json'},
    );

    dio = Dio(options);

    // إضافة Interceptor لإلحاق التوكن
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          // يمكنك إضافة لوج أو معالجة عامة هنا
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          // معالجة أخطاء عامة (401 -> إعادة تسجيل دخول مثلاً)
          return handler.next(e);
        },
      ),
    );
  }

  Future<void> saveToken({required accessToken, required refreshToken}) async {}
}
