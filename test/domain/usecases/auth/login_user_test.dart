import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:educa_recicla/domain/usecases/auth/login_user.dart';
import 'package:educa_recicla/domain/repositories/auth_repository.dart';
import 'package:educa_recicla/domain/entities/auth_user.dart';
import 'package:educa_recicla/core/utils/result.dart';
import 'package:educa_recicla/core/errors/failures.dart';

import 'login_user_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late LoginUser useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = LoginUser(mockRepository);
  });

  final testUser = AuthUser(
    id: '1',
    email: 'test@example.com',
    name: 'Test User',
    token: 'test_token',
    expiresAt: DateTime.now().add(const Duration(hours: 1)),
  );

  test('deve retornar AuthUser quando o login for bem-sucedido', () async {
    // Arrange
    when(mockRepository.login(any, any))
        .thenAnswer((_) async => Success(testUser));

    // Act
    final result = await useCase('test@example.com', 'password123');

    // Assert
    expect(result, isA<Success<AuthUser>>());
    result.when(
      success: (user) {
        expect(user.id, '1');
        expect(user.email, 'test@example.com');
        expect(user.name, 'Test User');
        expect(user.token, 'test_token');
      },
      error: (_) => fail('Não deveria retornar erro'),
    );
    verify(mockRepository.login('test@example.com', 'password123')).called(1);
  });

  test('deve retornar erro quando o login falhar', () async {
    // Arrange
    when(mockRepository.login(any, any))
        .thenAnswer((_) async => const Error(ServerFailure('Credenciais inválidas')));

    // Act
    final result = await useCase('test@example.com', 'wrong_password');

    // Assert
    expect(result, isA<Error<AuthUser>>());
    result.when(
      success: (_) => fail('Não deveria retornar sucesso'),
      error: (failure) {
        expect(failure, isA<ServerFailure>());
        expect(failure.message, 'Credenciais inválidas');
      },
    );
  });
}

