import 'package:equatable/equatable.dart';

class CollectionPoint extends Equatable {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final List<String> acceptedMaterials;
  final String? phone;
  final String? email;
  final Map<String, String>? openingHours; // {"monday": "08:00-18:00"}
  final String? website;
  final double? distance; // em metros

  const CollectionPoint({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.acceptedMaterials,
    this.phone,
    this.email,
    this.openingHours,
    this.website,
    this.distance,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        address,
        latitude,
        longitude,
        acceptedMaterials,
        phone,
        email,
        openingHours,
        website,
        distance,
      ];
}

