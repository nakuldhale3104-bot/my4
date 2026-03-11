import 'package:dio/dio.dart';
import 'package:smart_cafe_frontend/src/core/config/env.dart';

class ApiClient {
  ApiClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: AppEnv.apiBaseUrl,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 10),
            sendTimeout: const Duration(seconds: 10),
            headers: <String, String>{
              'Content-Type': 'application/json',
            },
          ),
        );

  final Dio _dio;

  Dio get dio => _dio;
}
