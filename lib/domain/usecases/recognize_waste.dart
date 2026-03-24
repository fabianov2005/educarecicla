import '../../core/utils/result.dart';
import '../entities/waste_material.dart';
import '../repositories/waste_recognition_repository.dart';

class RecognizeWaste {
  final WasteRecognitionRepository repository;

  RecognizeWaste(this.repository);

  Future<Result<WasteMaterial>> fromImage(String imagePath) {
    return repository.recognizeFromImage(imagePath);
  }

  Future<Result<WasteMaterial>> fromBarcode(String barcode) {
    return repository.recognizeFromBarcode(barcode);
  }
}

