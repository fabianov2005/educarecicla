part of 'waste_recognition_bloc.dart';

abstract class WasteRecognitionEvent extends Equatable {
  const WasteRecognitionEvent();

  @override
  List<Object> get props => [];
}

class RecognizeFromImage extends WasteRecognitionEvent {
  final String imagePath;

  const RecognizeFromImage(this.imagePath);

  @override
  List<Object> get props => [imagePath];
}

class RecognizeFromBarcode extends WasteRecognitionEvent {
  final String barcode;

  const RecognizeFromBarcode(this.barcode);

  @override
  List<Object> get props => [barcode];
}

class SubmitFeedback extends WasteRecognitionEvent {
  final String materialId;
  final bool isCorrect;

  const SubmitFeedback({
    required this.materialId,
    required this.isCorrect,
  });

  @override
  List<Object> get props => [materialId, isCorrect];
}

