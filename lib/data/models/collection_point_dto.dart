import '../../domain/entities/collection_point.dart';

class CollectionPointDto {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final List<String> acceptedMaterials;
  final String? phone;
  final String? email;
  final Map<String, String>? openingHours;
  final String? website;
  final double? distance;

  CollectionPointDto({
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

  factory CollectionPointDto.fromJson(Map<String, dynamic> json) {
    return CollectionPointDto(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      acceptedMaterials: (json['accepted_materials'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      openingHours: json['opening_hours'] != null
          ? Map<String, String>.from(json['opening_hours'] as Map)
          : null,
      website: json['website'] as String?,
      distance: json['distance'] != null ? (json['distance'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'accepted_materials': acceptedMaterials,
      'phone': phone,
      'email': email,
      'opening_hours': openingHours,
      'website': website,
      'distance': distance,
    };
  }

  // Transforma DTO em entidade de negócio
  CollectionPoint toEntity() {
    return CollectionPoint(
      id: id,
      name: name,
      address: address,
      latitude: latitude,
      longitude: longitude,
      acceptedMaterials: acceptedMaterials,
      phone: phone,
      email: email,
      openingHours: openingHours,
      website: website,
      distance: distance,
    );
  }
}

// Builder Pattern para CollectionPointDto
class CollectionPointDtoBuilder {
  String? _id;
  String? _name;
  String? _address;
  double? _latitude;
  double? _longitude;
  List<String> _acceptedMaterials = [];
  String? _phone;
  String? _email;
  Map<String, String>? _openingHours;
  String? _website;
  double? _distance;

  CollectionPointDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  CollectionPointDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  CollectionPointDtoBuilder withAddress(String address) {
    _address = address;
    return this;
  }

  CollectionPointDtoBuilder withLocation(double latitude, double longitude) {
    _latitude = latitude;
    _longitude = longitude;
    return this;
  }

  CollectionPointDtoBuilder withAcceptedMaterials(List<String> materials) {
    _acceptedMaterials = materials;
    return this;
  }

  CollectionPointDtoBuilder addAcceptedMaterial(String material) {
    _acceptedMaterials.add(material);
    return this;
  }

  CollectionPointDtoBuilder withPhone(String phone) {
    _phone = phone;
    return this;
  }

  CollectionPointDtoBuilder withEmail(String email) {
    _email = email;
    return this;
  }

  CollectionPointDtoBuilder withOpeningHours(Map<String, String> hours) {
    _openingHours = hours;
    return this;
  }

  CollectionPointDtoBuilder withWebsite(String website) {
    _website = website;
    return this;
  }

  CollectionPointDtoBuilder withDistance(double distance) {
    _distance = distance;
    return this;
  }

  CollectionPointDto build() {
    if (_id == null ||
        _name == null ||
        _address == null ||
        _latitude == null ||
        _longitude == null ||
        _acceptedMaterials.isEmpty) {
      throw ArgumentError(
          'id, name, address, latitude, longitude e acceptedMaterials são obrigatórios');
    }
    return CollectionPointDto(
      id: _id!,
      name: _name!,
      address: _address!,
      latitude: _latitude!,
      longitude: _longitude!,
      acceptedMaterials: _acceptedMaterials,
      phone: _phone,
      email: _email,
      openingHours: _openingHours,
      website: _website,
      distance: _distance,
    );
  }
}

