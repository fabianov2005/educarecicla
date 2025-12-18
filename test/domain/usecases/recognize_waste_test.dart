import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:educa_recicla/domain/usecases/recognize_waste.dart';
import 'package:educa_recicla/domain/repositories/waste_recognition_repository.dart';
import 'package:educa_recicla/domain/entities/waste_material.dart';
import 'package:educa_recicla/core/utils/result.dart';
import 'package:educa_recicla/core/errors/failures.dart';

import 'recognize_waste_test.mocks.dart';

@GenerateMocks([WasteRecognitionRepository])
void main() {
  late RecognizeWaste useCase;
  late MockWasteRecognitionRepository mockRepository;

  setUp(() {
    mockRepository = MockWasteRecognitionRepository();
    useCase = RecognizeWaste(mockRepository);
  });

  const testMaterial = WasteMaterial(
    id: '1',
    type: MaterialType.plasticPet,
    name: 'Garrafa PET',
    description: 'Garrafa de plástico PET',
    confidence: 0.95,
  );

  test('deve retornar WasteMaterial quando o reconhecimento for bem-sucedido', () async {
    // Arrange
    when(mockRepository.recognizeFromImage(any))
        .thenAnswer((_) async => const Success(testMaterial));

    // Act
    final result = await useCase.fromImage('test_image_path.jpg');

    // Assert
    expect(result, isA<Success<WasteMaterial>>());
    result.when(
      success: (material) {
        expect(material.id, '1');
        expect(material.type, MaterialType.plasticPet);
        expect(material.name, 'Garrafa PET');
      },
      error: (_) => fail('Não deveria retornar erro'),
    );
    verify(mockRepository.recognizeFromImage('test_image_path.jpg')).called(1);
  });

  test('deve retornar erro quando o reconhecimento falhar', () async {
    // Arrange
    when(mockRepository.recognizeFromImage(any))
        .thenAnswer((_) async => const Error(ServerFailure('Erro no servidor')));

    // Act
    final result = await useCase.fromImage('test_image_path.jpg');

    // Assert
    expect(result, isA<Error<WasteMaterial>>());
    result.when(
      success: (_) => fail('Não deveria retornar sucesso'),
      error: (failure) {
        expect(failure, isA<ServerFailure>());
        expect(failure.message, 'Erro no servidor');
      },
    );
  });

  test('deve retornar WasteMaterial quando o código de barras for reconhecido', () async {
    // Arrange
    when(mockRepository.recognizeFromBarcode(any))
        .thenAnswer((_) async => const Success(testMaterial));

    // Act
    final result = await useCase.fromBarcode('7891234567890');

    // Assert
    expect(result, isA<Success<WasteMaterial>>());
    verify(mockRepository.recognizeFromBarcode('7891234567890')).called(1);
  });
}

