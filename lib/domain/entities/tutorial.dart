import 'package:equatable/equatable.dart';

class Tutorial extends Equatable {
  final String id;
  final String title;
  final String description;
  final String content;
  final List<String> imageUrls;
  final String? videoUrl;
  final String category;
  final int estimatedTime; // em minutos
  final int difficulty; // 1-5
  final List<String> materials;
  final List<String> steps;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Tutorial({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrls,
    this.videoUrl,
    required this.category,
    required this.estimatedTime,
    required this.difficulty,
    required this.materials,
    required this.steps,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        content,
        imageUrls,
        videoUrl,
        category,
        estimatedTime,
        difficulty,
        materials,
        steps,
        createdAt,
        updatedAt,
      ];
}

