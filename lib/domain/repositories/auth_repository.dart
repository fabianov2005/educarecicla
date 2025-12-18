import '../../core/utils/result.dart';
import '../entities/auth_user.dart';

abstract class AuthRepository {
  Future<Result<AuthUser>> login(String email, String password);
  Future<Result<AuthUser>> register(String name, String email, String password);
  Future<Result<void>> logout();
  Future<Result<AuthUser>> getCurrentUser();
  Future<Result<void>> refreshToken();
  Future<Result<bool>> isAuthenticated();
}

