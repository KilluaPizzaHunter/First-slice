import 'package:dio/dio.dart';
import '../../../config/constants/app_constants.dart';
import '../../utils/logger.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: AppConstants.connectionTimeout,
        receiveTimeout: AppConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => AppLogger.d(obj.toString(), tag: 'Dio'),
      ),
      InterceptorsWrapper(
        onRequest: (options, handler) {
          AppLogger.d('Request: ${options.method} ${options.uri}', tag: 'Dio');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.d('Response: ${response.statusCode}', tag: 'Dio');
          return handler.next(response);
        },
        onError: (error, handler) {
          AppLogger.e('Error: ${error.message}', tag: 'Dio');
          return handler.next(error);
        },
      ),
    ]);
  }

  Dio get dio => _dio;

  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
  }
}
