import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../errors/failures.dart';
import '../../data/datasources/auth_local_datasource.dart';

class ApiInterceptor extends Interceptor {
  final AuthLocalDataSource authLocalDataSource;

  ApiInterceptor({required this.authLocalDataSource});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Adiciona token de autenticação se disponível
    final token = await authLocalDataSource.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    // Adiciona headers padrão
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response != null) {
      final statusCode = err.response!.statusCode;
      
      if (statusCode == 401) {
        // Token expirado ou inválido
        handler.reject(DioException(
          requestOptions: err.requestOptions,
          response: err.response,
          type: DioExceptionType.badResponse,
          error: ServerFailure('Sessão expirada. Por favor, faça login novamente.'),
        ));
        return;
      }
      
      if (statusCode == 403) {
        handler.reject(DioException(
          requestOptions: err.requestOptions,
          response: err.response,
          type: DioExceptionType.badResponse,
          error: ServerFailure('Acesso negado.'),
        ));
        return;
      }
      
      if (statusCode! >= 500) {
        handler.reject(DioException(
          requestOptions: err.requestOptions,
          response: err.response,
          type: DioExceptionType.badResponse,
          error: ServerFailure('Erro no servidor. Tente novamente mais tarde.'),
        ));
        return;
      }
    }

    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      handler.reject(DioException(
        requestOptions: err.requestOptions,
        type: err.type,
        error: NetworkFailure('Tempo de conexão esgotado. Verifique sua internet.'),
      ));
      return;
    }

    if (err.type == DioExceptionType.connectionError) {
      handler.reject(DioException(
        requestOptions: err.requestOptions,
        type: err.type,
        error: NetworkFailure('Sem conexão com a internet.'),
      ));
      return;
    }

    handler.next(err);
  }
}

