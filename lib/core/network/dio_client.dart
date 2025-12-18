import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import 'api_interceptor.dart';
import '../../data/datasources/auth_local_datasource.dart';

class DioClient {
  static Dio? _dio;

  static Dio getInstance(AuthLocalDataSource authLocalDataSource) {
    if (_dio != null) return _dio!;

    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(milliseconds: AppConstants.connectionTimeout),
      receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _dio!.interceptors.add(ApiInterceptor(authLocalDataSource: authLocalDataSource));
    _dio!.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
    ));

    return _dio!;
  }
}

