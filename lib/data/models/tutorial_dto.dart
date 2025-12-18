import '../../domain/entities/tutorial.dart';

class TutorialDto {
  final String id;
  final String title;
  final String description;
  final String content;
  final List<String> imageUrls;
  final String? videoUrl;
  final String category;
  final int estimatedTime;
  final int difficulty;
  final List<String> materials;
  final List<String> steps;
  final String createdAt;
  final String? updatedAt;

  TutorialDto({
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

  factory TutorialDto.fromJson(Map<String, dynamic> json) {
    return TutorialDto(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      content: json['content'] as String,
      imageUrls: (json['image_urls'] as List<dynamic>).map((e) => e as String).toList(),
      videoUrl: json['video_url'] as String?,
      category: json['category'] as String,
      estimatedTime: json['estimated_time'] as int,
      difficulty: json['difficulty'] as int,
      materials: (json['materials'] as List<dynamic>).map((e) => e as String).toList(),
      steps: (json['steps'] as List<dynamic>).map((e) => e as String).toList(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'content': content,
      'image_urls': imageUrls,
      'video_url': videoUrl,
      'category': category,
      'estimated_time': estimatedTime,
      'difficulty': difficulty,
      'materials': materials,
      'steps': steps,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  // Transforma DTO em entidade de negócio
  Tutorial toEntity() {
    return Tutorial(
      id: id,
      title: title,
      description: description,
      content: content,
      imageUrls: imageUrls,
      videoUrl: videoUrl,
      category: category,
      estimatedTime: estimatedTime,
      difficulty: difficulty,
      materials: materials,
      steps: steps,
      createdAt: DateTime.parse(createdAt),
      updatedAt: updatedAt != null ? DateTime.parse(updatedAt!) : null,
    );
  }
}

// Builder Pattern para TutorialDto
class TutorialDtoBuilder {
  String? _id;
  String? _title;
  String? _description;
  String? _content;
  List<String> _imageUrls = [];
  String? _videoUrl;
  String? _category;
  int? _estimatedTime;
  int? _difficulty;
  List<String> _materials = [];
  List<String> _steps = [];
  String? _createdAt;
  String? _updatedAt;

  TutorialDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  TutorialDtoBuilder withTitle(String title) {
    _title = title;
    return this;
  }

  TutorialDtoBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  TutorialDtoBuilder withContent(String content) {
    _content = content;
    return this;
  }

  TutorialDtoBuilder withImageUrls(List<String> imageUrls) {
    _imageUrls = imageUrls;
    return this;
  }

  TutorialDtoBuilder addImageUrl(String imageUrl) {
    _imageUrls.add(imageUrl);
    return this;
  }

  TutorialDtoBuilder withVideoUrl(String videoUrl) {
    _videoUrl = videoUrl;
    return this;
  }

  TutorialDtoBuilder withCategory(String category) {
    _category = category;
    return this;
  }

  TutorialDtoBuilder withEstimatedTime(int estimatedTime) {
    _estimatedTime = estimatedTime;
    return this;
  }

  TutorialDtoBuilder withDifficulty(int difficulty) {
    _difficulty = difficulty;
    return this;
  }

  TutorialDtoBuilder withMaterials(List<String> materials) {
    _materials = materials;
    return this;
  }

  TutorialDtoBuilder addMaterial(String material) {
    _materials.add(material);
    return this;
  }

  TutorialDtoBuilder withSteps(List<String> steps) {
    _steps = steps;
    return this;
  }

  TutorialDtoBuilder addStep(String step) {
    _steps.add(step);
    return this;
  }

  TutorialDtoBuilder withCreatedAt(String createdAt) {
    _createdAt = createdAt;
    return this;
  }

  TutorialDtoBuilder withUpdatedAt(String updatedAt) {
    _updatedAt = updatedAt;
    return this;
  }

  TutorialDto build() {
    if (_id == null ||
        _title == null ||
        _description == null ||
        _content == null ||
        _category == null ||
        _estimatedTime == null ||
        _difficulty == null ||
        _createdAt == null) {
      throw ArgumentError(
          'id, title, description, content, category, estimatedTime, difficulty e createdAt são obrigatórios');
    }
    return TutorialDto(
      id: _id!,
      title: _title!,
      description: _description!,
      content: _content!,
      imageUrls: _imageUrls,
      videoUrl: _videoUrl,
      category: _category!,
      estimatedTime: _estimatedTime!,
      difficulty: _difficulty!,
      materials: _materials,
      steps: _steps,
      createdAt: _createdAt!,
      updatedAt: _updatedAt,
    );
  }
}

