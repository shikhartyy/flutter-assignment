import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

/// Factory that builds a configured [Dio] instance for the app.
///
/// Centralizing Dio configuration (base URL, timeouts, logging) keeps the data
/// sources clean and makes the HTTP behaviour easy to change in one place.
class DioClient {
  DioClient._();

  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        responseType: ResponseType.json,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        request: false,
        requestHeader: false,
        requestBody: false,
        responseHeader: false,
        responseBody: false,
        error: true,
      ),
    );

    return dio;
  }
}
