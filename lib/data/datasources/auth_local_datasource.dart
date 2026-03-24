import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';
import '../models/auth_user_dto.dart';

abstract class AuthLocalDataSource {
  Future<void> saveUser(AuthUserDto user);
  Future<AuthUserDto?> getSavedUser();
  Future<void> clearUser();
  Future<String?> getToken();
  Future<void> saveToken(String token);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> saveUser(AuthUserDto user) async {
    try {
      await sharedPreferences.setString(AppConstants.userIdKey, user.id);
      await sharedPreferences.setString('user_email', user.email);
      await sharedPreferences.setString('user_name', user.name);
      if (user.photoUrl != null) {
        await sharedPreferences.setString('user_photo_url', user.photoUrl!);
      }
      if (user.token != null) {
        await sharedPreferences.setString(AppConstants.userTokenKey, user.token!);
      }
      if (user.expiresAt != null) {
        await sharedPreferences.setString('token_expires_at', user.expiresAt!);
      }
    } catch (e) {
      throw CacheFailure('Erro ao salvar usuário: ${e.toString()}');
    }
  }

  @override
  Future<AuthUserDto?> getSavedUser() async {
    try {
      final id = sharedPreferences.getString(AppConstants.userIdKey);
      final email = sharedPreferences.getString('user_email');
      final name = sharedPreferences.getString('user_name');
      
      if (id == null || email == null || name == null) {
        return null;
      }

      final photoUrl = sharedPreferences.getString('user_photo_url');
      final token = sharedPreferences.getString(AppConstants.userTokenKey);
      final expiresAt = sharedPreferences.getString('token_expires_at');

      return AuthUserDto(
        id: id,
        email: email,
        name: name,
        photoUrl: photoUrl,
        token: token,
        expiresAt: expiresAt,
      );
    } catch (e) {
      throw CacheFailure('Erro ao obter usuário salvo: ${e.toString()}');
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      await sharedPreferences.remove(AppConstants.userIdKey);
      await sharedPreferences.remove('user_email');
      await sharedPreferences.remove('user_name');
      await sharedPreferences.remove('user_photo_url');
      await sharedPreferences.remove(AppConstants.userTokenKey);
      await sharedPreferences.remove('token_expires_at');
    } catch (e) {
      throw CacheFailure('Erro ao limpar dados do usuário: ${e.toString()}');
    }
  }

  @override
  Future<String?> getToken() async {
    return sharedPreferences.getString(AppConstants.userTokenKey);
  }

  @override
  Future<void> saveToken(String token) async {
    await sharedPreferences.setString(AppConstants.userTokenKey, token);
  }
}

