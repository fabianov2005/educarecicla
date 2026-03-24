import '../../core/errors/failures.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Result<AuthUser>> login(String email, String password) async {
    try {
      final dto = await remoteDataSource.login(email, password);
      await localDataSource.saveUser(dto);
      return Success(dto.toEntity());
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Result<AuthUser>> register(String name, String email, String password) async {
    try {
      final dto = await remoteDataSource.register(name, email, password);
      await localDataSource.saveUser(dto);
      return Success(dto.toEntity());
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await remoteDataSource.logout();
      await localDataSource.clearUser();
      return const Success(null);
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Result<AuthUser>> getCurrentUser() async {
    try {
      // Tenta obter do cache primeiro
      final cachedUser = await localDataSource.getSavedUser();
      if (cachedUser != null && cachedUser.token != null) {
        return Success(cachedUser.toEntity());
      }

      // Se não tiver no cache, busca do servidor
      final dto = await remoteDataSource.getCurrentUser();
      await localDataSource.saveUser(dto);
      return Success(dto.toEntity());
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Result<void>> refreshToken() async {
    try {
      final dto = await remoteDataSource.refreshToken();
      await localDataSource.saveUser(dto);
      return const Success(null);
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Result<bool>> isAuthenticated() async {
    try {
      final token = await localDataSource.getToken();
      if (token == null) {
        return const Success(false);
      }

      final user = await localDataSource.getSavedUser();
      if (user == null) {
        return const Success(false);
      }

      final entity = user.toEntity();
      return Success(entity.isAuthenticated);
    } catch (e) {
      return Error(CacheFailure('Erro ao verificar autenticação: ${e.toString()}'));
    }
  }
}

