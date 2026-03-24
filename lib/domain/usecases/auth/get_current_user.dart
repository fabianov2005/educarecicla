import '../../../core/utils/result.dart';
import '../../entities/auth_user.dart';
import '../../repositories/auth_repository.dart';

class GetCurrentUser {
  final AuthRepository repository;

  GetCurrentUser(this.repository);

  Future<Result<AuthUser>> call() {
    return repository.getCurrentUser();
  }
}

