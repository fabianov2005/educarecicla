part of 'waste_recognition_bloc.dart';

abstract class WasteRecognitionState extends Equatable {
  const WasteRecognitionState();

  @override
  List<Object> get props => [];
}

class WasteRecognitionInitial extends WasteRecognitionState {}

class WasteRecognitionLoading extends WasteRecognitionState {}

class WasteRecognitionSuccess extends WasteRecognitionState {
  final WasteMaterial material;

  const WasteRecognitionSuccess(this.material);

  @override
  List<Object> get props => [material];
}

class WasteRecognitionError extends WasteRecognitionState {
  final String message;

  const WasteRecognitionError(this.message);

  @override
  List<Object> get props => [message];
}

class WasteRecognitionFeedbackSubmitted extends WasteRecognitionState {
  const WasteRecognitionFeedbackSubmitted();
}

