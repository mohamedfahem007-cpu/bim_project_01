import 'dart:developer';
import 'package:bim/core/constant/applink.dart';
import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppLink.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: {"Accept": "application/json"},
    ),
  );

  // ---------------------------------------------------------------------------
  // 🔐 TOKEN
  // ---------------------------------------------------------------------------
  static String? _token;
  static String? get token => _token;

  static void setToken(String? token) {
    _token = token;
    if (token != null && token.isNotEmpty) {
      _dio.options.headers['Authorization'] = "Bearer $token";
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  // ---------------------------------------------------------------------------
  // 📌 HANDLE ERRORS
  // ---------------------------------------------------------------------------
  static Map<String, dynamic> _error(String message) {
    return {"status": false, "message": message, "data": null};
  }

  // ---------------------------------------------------------------------------
  // 🟦 GET
  // ---------------------------------------------------------------------------
  static Future<Map<String, dynamic>?> get(String url) async {
    try {
      final response = await _dio.get(url);

      log("GET $url → ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        return _error("Unexpected server error");
      }
    } catch (e) {
      log("GET ERROR → $e");
      return _error("Network error");
    }
  }

  // ---------------------------------------------------------------------------
  // 🟥 POST
  // ---------------------------------------------------------------------------
  static Future<Map<String, dynamic>?> post(
    String url,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await _dio.post(url, data: body);

      log("POST $url → ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        return _error("Unexpected server error");
      }
    } catch (e) {
      log("POST ERROR → $e");
      return _error("Network error");
    }
  }

  // ---------------------------------------------------------------------------
  // 🟧 PUT
  // ---------------------------------------------------------------------------
  static Future<Map<String, dynamic>?> put(
    String url,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await _dio.put(url, data: body);

      log("PUT $url → ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        return _error("Unexpected server error");
      }
    } catch (e) {
      log("PUT ERROR → $e");
      return _error("Network error");
    }
  }

  // ---------------------------------------------------------------------------
  // 🟩 DELETE
  // ---------------------------------------------------------------------------
  static Future<Map<String, dynamic>?> delete(String url) async {
    try {
      final response = await _dio.delete(url);

      log("DELETE $url → ${response.data}");

      if (response.statusCode == 200) {
        return response.data;
      } else {
        return _error("Unexpected server error");
      }
    } catch (e) {
      log("DELETE ERROR → $e");
      return _error("Network error");
    }
  }
}
