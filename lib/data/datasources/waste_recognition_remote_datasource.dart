import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';
import '../models/waste_material_dto.dart';

abstract class WasteRecognitionRemoteDataSource {
  Future<WasteMaterialDto> recognizeFromImage(String imagePath);
  Future<WasteMaterialDto> recognizeFromBarcode(String barcode);
  Future<void> submitFeedback(String materialId, bool isCorrect);
}

class WasteRecognitionRemoteDataSourceImpl
    implements WasteRecognitionRemoteDataSource {
  final Dio dio;

  WasteRecognitionRemoteDataSourceImpl({Dio? dio})
      : dio = dio ?? Dio(BaseOptions(
          baseUrl: AppConstants.baseUrl,
          connectTimeout: const Duration(milliseconds: AppConstants.connectionTimeout),
          receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
        ));

  @override
  Future<WasteMaterialDto> recognizeFromImage(String imagePath) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(imagePath),
      });

      final response = await dio.post('/waste/recognize', data: formData);

      return WasteMaterialDto.fromJson(response.data);
    } catch (e) {
      throw ServerFailure('Erro ao reconhecer imagem: ${e.toString()}');
    }
  }

  @override
  Future<WasteMaterialDto> recognizeFromBarcode(String barcode) async {
    try {
      final response = await dio.post(
        '/waste/recognize/barcode',
        data: {'barcode': barcode},
      );

      return WasteMaterialDto.fromJson(response.data);
    } catch (e) {
      throw ServerFailure('Erro ao reconhecer código de barras: ${e.toString()}');
    }
  }

  @override
  Future<void> submitFeedback(String materialId, bool isCorrect) async {
    try {
      await dio.post(
        '/waste/feedback',
        data: {
          'material_id': materialId,
          'is_correct': isCorrect,
        },
      );
    } catch (e) {
      throw ServerFailure('Erro ao enviar feedback: ${e.toString()}');
    }
  }
}

