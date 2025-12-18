import 'package:equatable/equatable.dart';

enum MaterialType {
  plasticPet,
  plasticPp,
  plasticPe,
  glass,
  cardboard,
  aluminum,
  steel,
  longLifePackaging,
  organic,
  other,
}

class WasteMaterial extends Equatable {
  final String id;
  final MaterialType type;
  final String name;
  final String description;
  final double? confidence;
  final DateTime? identifiedAt;

  const WasteMaterial({
    required this.id,
    required this.type,
    required this.name,
    required this.description,
    this.confidence,
    this.identifiedAt,
  });

  @override
  List<Object?> get props => [id, type, name, description, confidence, identifiedAt];
}

