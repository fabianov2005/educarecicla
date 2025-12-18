import '../../core/utils/result.dart';
import '../entities/waste_material.dart';

abstract class WasteRecognitionRepository {
  Future<Result<WasteMaterial>> recognizeFromImage(String imagePath);
  Future<Result<WasteMaterial>> recognizeFromBarcode(String barcode);
  Future<Result<void>> submitFeedback(String materialId, bool isCorrect);
}

