import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';
import '../models/auth_user_dto.dart';

abstract class AuthRemoteDataSource {
  Future<AuthUserDto> login(String email, String password);
  Future<AuthUserDto> register(String name, String email, String password);
  Future<void> logout();
  Future<AuthUserDto> getCurrentUser();
  Future<AuthUserDto> refreshToken();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({Dio? dio})
      : dio = dio ?? Dio(BaseOptions(
          baseUrl: AppConstants.baseUrl,
          connectTimeout: const Duration(milliseconds: AppConstants.connectionTimeout),
          receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
        ));

  @override
  Future<AuthUserDto> login(String email, String password) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      return AuthUserDto.fromJson(response.data);
    } catch (e) {
      throw ServerFailure('Erro ao fazer login: ${e.toString()}');
    }
  }

  @override
  Future<AuthUserDto> register(String name, String email, String password) async {
    try {
      final response = await dio.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      return AuthUserDto.fromJson(response.data);
    } catch (e) {
      throw ServerFailure('Erro ao registrar: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dio.post('/auth/logout');
    } catch (e) {
      throw ServerFailure('Erro ao fazer logout: ${e.toString()}');
    }
  }

  @override
  Future<AuthUserDto> getCurrentUser() async {
    try {
      final response = await dio.get('/auth/me');
      return AuthUserDto.fromJson(response.data);
    } catch (e) {
      throw ServerFailure('Erro ao obter usuário atual: ${e.toString()}');
    }
  }

  @override
  Future<AuthUserDto> refreshToken() async {
    try {
      final response = await dio.post('/auth/refresh');
      return AuthUserDto.fromJson(response.data);
    } catch (e) {
      throw ServerFailure('Erro ao atualizar token: ${e.toString()}');
    }
  }
}

