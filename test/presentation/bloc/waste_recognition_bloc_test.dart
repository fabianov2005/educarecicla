import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:educa_recicla/presentation/bloc/waste_recognition/waste_recognition_bloc.dart';
import 'package:educa_recicla/domain/usecases/recognize_waste.dart';
import 'package:educa_recicla/domain/entities/waste_material.dart';
import 'package:educa_recicla/core/utils/result.dart';
import 'package:educa_recicla/core/errors/failures.dart';

import 'waste_recognition_bloc_test.mocks.dart';

@GenerateMocks([RecognizeWaste])
void main() {
  late WasteRecognitionBloc bloc;
  late MockRecognizeWaste mockRecognizeWaste;

  setUp(() {
    mockRecognizeWaste = MockRecognizeWaste();
    bloc = WasteRecognitionBloc(recognizeWaste: mockRecognizeWaste);
  });

  tearDown(() {
    bloc.close();
  });

  const testMaterial = WasteMaterial(
    id: '1',
    type: MaterialType.plasticPet,
    name: 'Garrafa PET',
    description: 'Garrafa de plástico PET',
    confidence: 0.95,
  );

  test('estado inicial deve ser WasteRecognitionInitial', () {
    expect(bloc.state, isA<WasteRecognitionInitial>());
  });

  blocTest<WasteRecognitionBloc, WasteRecognitionState>(
    'deve emitir [Loading, Success] quando o reconhecimento for bem-sucedido',
    build: () {
      when(mockRecognizeWaste.fromImage(any))
          .thenAnswer((_) async => const Success(testMaterial));
      return bloc;
    },
    act: (bloc) => bloc.add(const RecognizeFromImage('test_image.jpg')),
    expect: () => [
      isA<WasteRecognitionLoading>(),
      isA<WasteRecognitionSuccess>(),
    ],
    verify: (_) {
      verify(mockRecognizeWaste.fromImage('test_image.jpg')).called(1);
    },
  );

  blocTest<WasteRecognitionBloc, WasteRecognitionState>(
    'deve emitir [Loading, Error] quando o reconhecimento falhar',
    build: () {
      when(mockRecognizeWaste.fromImage(any))
          .thenAnswer((_) async => const Error(ServerFailure('Erro no servidor')));
      return bloc;
    },
    act: (bloc) => bloc.add(const RecognizeFromImage('test_image.jpg')),
    expect: () => [
      isA<WasteRecognitionLoading>(),
      isA<WasteRecognitionError>(),
    ],
  );

  blocTest<WasteRecognitionBloc, WasteRecognitionState>(
    'deve reconhecer por código de barras',
    build: () {
      when(mockRecognizeWaste.fromBarcode(any))
          .thenAnswer((_) async => const Success(testMaterial));
      return bloc;
    },
    act: (bloc) => bloc.add(const RecognizeFromBarcode('7891234567890')),
    expect: () => [
      isA<WasteRecognitionLoading>(),
      isA<WasteRecognitionSuccess>(),
    ],
    verify: (_) {
      verify(mockRecognizeWaste.fromBarcode('7891234567890')).called(1);
    },
  );
}

