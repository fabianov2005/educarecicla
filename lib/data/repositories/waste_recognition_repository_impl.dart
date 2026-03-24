import '../../core/errors/failures.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/waste_material.dart';
import '../../domain/repositories/waste_recognition_repository.dart';
import '../datasources/waste_recognition_remote_datasource.dart';

class WasteRecognitionRepositoryImpl implements WasteRecognitionRepository {
  final WasteRecognitionRemoteDataSource remoteDataSource;

  WasteRecognitionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<WasteMaterial>> recognizeFromImage(String imagePath) async {
    try {
      final dto = await remoteDataSource.recognizeFromImage(imagePath);
      return Success(dto.toEntity());
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Result<WasteMaterial>> recognizeFromBarcode(String barcode) async {
    try {
      final dto = await remoteDataSource.recognizeFromBarcode(barcode);
      return Success(dto.toEntity());
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Result<void>> submitFeedback(String materialId, bool isCorrect) async {
    try {
      await remoteDataSource.submitFeedback(materialId, isCorrect);
      return const Success(null);
    } on ServerFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(ServerFailure('Erro inesperado: ${e.toString()}'));
    }
  }
}

