import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/waste_material.dart';
import '../../../domain/usecases/recognize_waste.dart';
import '../../../core/utils/result.dart';

part 'waste_recognition_event.dart';
part 'waste_recognition_state.dart';

class WasteRecognitionBloc
    extends Bloc<WasteRecognitionEvent, WasteRecognitionState> {
  final RecognizeWaste recognizeWaste;

  WasteRecognitionBloc({required this.recognizeWaste})
      : super(WasteRecognitionInitial()) {
    on<RecognizeFromImage>(_onRecognizeFromImage);
    on<RecognizeFromBarcode>(_onRecognizeFromBarcode);
    on<SubmitFeedback>(_onSubmitFeedback);
  }

  Future<void> _onRecognizeFromImage(
    RecognizeFromImage event,
    Emitter<WasteRecognitionState> emit,
  ) async {
    emit(WasteRecognitionLoading());
    
    final result = await recognizeWaste.fromImage(event.imagePath);
    
    result.when(
      success: (material) => emit(WasteRecognitionSuccess(material)),
      error: (failure) => emit(WasteRecognitionError(failure.message)),
    );
  }

  Future<void> _onRecognizeFromBarcode(
    RecognizeFromBarcode event,
    Emitter<WasteRecognitionState> emit,
  ) async {
    emit(WasteRecognitionLoading());
    
    final result = await recognizeWaste.fromBarcode(event.barcode);
    
    result.when(
      success: (material) => emit(WasteRecognitionSuccess(material)),
      error: (failure) => emit(WasteRecognitionError(failure.message)),
    );
  }

  Future<void> _onSubmitFeedback(
    SubmitFeedback event,
    Emitter<WasteRecognitionState> emit,
  ) async {
    // Implementar lógica de feedback
    emit(const WasteRecognitionFeedbackSubmitted());
  }
}

