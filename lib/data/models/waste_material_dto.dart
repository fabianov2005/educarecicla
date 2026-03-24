import '../../domain/entities/waste_material.dart';

class WasteMaterialDto {
  final String id;
  final String type;
  final String name;
  final String description;
  final double? confidence;
  final String? identifiedAt;

  WasteMaterialDto({
    required this.id,
    required this.type,
    required this.name,
    required this.description,
    this.confidence,
    this.identifiedAt,
  });

  factory WasteMaterialDto.fromJson(Map<String, dynamic> json) {
    return WasteMaterialDto(
      id: json['id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      confidence: json['confidence'] as double?,
      identifiedAt: json['identified_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'description': description,
      'confidence': confidence,
      'identified_at': identifiedAt,
    };
  }

  // Transforma DTO em entidade de negócio
  WasteMaterial toEntity() {
    return WasteMaterial(
      id: id,
      type: _parseMaterialType(type),
      name: name,
      description: description,
      confidence: confidence,
      identifiedAt: identifiedAt != null ? DateTime.parse(identifiedAt!) : null,
    );
  }

  MaterialType _parseMaterialType(String type) {
    switch (type.toLowerCase()) {
      case 'plastic_pet':
        return MaterialType.plasticPet;
      case 'plastic_pp':
        return MaterialType.plasticPp;
      case 'plastic_pe':
        return MaterialType.plasticPe;
      case 'glass':
        return MaterialType.glass;
      case 'cardboard':
        return MaterialType.cardboard;
      case 'aluminum':
        return MaterialType.aluminum;
      case 'steel':
        return MaterialType.steel;
      case 'long_life_packaging':
        return MaterialType.longLifePackaging;
      case 'organic':
        return MaterialType.organic;
      default:
        return MaterialType.other;
    }
  }
}

// Builder Pattern para WasteMaterialDto
class WasteMaterialDtoBuilder {
  String? _id;
  String? _type;
  String? _name;
  String? _description;
  double? _confidence;
  String? _identifiedAt;

  WasteMaterialDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  WasteMaterialDtoBuilder withType(String type) {
    _type = type;
    return this;
  }

  WasteMaterialDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  WasteMaterialDtoBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  WasteMaterialDtoBuilder withConfidence(double confidence) {
    _confidence = confidence;
    return this;
  }

  WasteMaterialDtoBuilder withIdentifiedAt(String identifiedAt) {
    _identifiedAt = identifiedAt;
    return this;
  }

  WasteMaterialDto build() {
    if (_id == null || _type == null || _name == null || _description == null) {
      throw ArgumentError('id, type, name e description são obrigatórios');
    }
    return WasteMaterialDto(
      id: _id!,
      type: _type!,
      name: _name!,
      description: _description!,
      confidence: _confidence,
      identifiedAt: _identifiedAt,
    );
  }
}

