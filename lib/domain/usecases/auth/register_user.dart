import '../../../core/utils/result.dart';
import '../../entities/auth_user.dart';
import '../../repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repository;

  RegisterUser(this.repository);

  Future<Result<AuthUser>> call(String name, String email, String password) {
    return repository.register(name, email, password);
  }
}

