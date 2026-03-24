import '../../../core/utils/result.dart';
import '../../entities/auth_user.dart';
import '../../repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  Future<Result<AuthUser>> call(String email, String password) {
    return repository.login(email, password);
  }
}

