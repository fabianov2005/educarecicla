import '../../domain/entities/user_profile.dart';

class UserProfileDto {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final int totalPoints;
  final int level;
  final List<String> badges;
  final String? location;
  final double? latitude;
  final double? longitude;
  final String createdAt;
  final String? lastActiveAt;

  UserProfileDto({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.totalPoints,
    required this.level,
    required this.badges,
    this.location,
    this.latitude,
    this.longitude,
    required this.createdAt,
    this.lastActiveAt,
  });

  factory UserProfileDto.fromJson(Map<String, dynamic> json) {
    return UserProfileDto(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      photoUrl: json['photo_url'] as String?,
      totalPoints: json['total_points'] as int,
      level: json['level'] as int,
      badges: (json['badges'] as List<dynamic>).map((e) => e as String).toList(),
      location: json['location'] as String?,
      latitude: json['latitude'] != null ? (json['latitude'] as num).toDouble() : null,
      longitude: json['longitude'] != null ? (json['longitude'] as num).toDouble() : null,
      createdAt: json['created_at'] as String,
      lastActiveAt: json['last_active_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photo_url': photoUrl,
      'total_points': totalPoints,
      'level': level,
      'badges': badges,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'created_at': createdAt,
      'last_active_at': lastActiveAt,
    };
  }

  // Transforma DTO em entidade de negócio
  UserProfile toEntity() {
    return UserProfile(
      id: id,
      name: name,
      email: email,
      photoUrl: photoUrl,
      totalPoints: totalPoints,
      level: level,
      badges: badges,
      location: location,
      latitude: latitude,
      longitude: longitude,
      createdAt: DateTime.parse(createdAt),
      lastActiveAt: lastActiveAt != null ? DateTime.parse(lastActiveAt!) : null,
    );
  }
}

// Builder Pattern para UserProfileDto
class UserProfileDtoBuilder {
  String? _id;
  String? _name;
  String? _email;
  String? _photoUrl;
  int? _totalPoints;
  int? _level;
  List<String> _badges = [];
  String? _location;
  double? _latitude;
  double? _longitude;
  String? _createdAt;
  String? _lastActiveAt;

  UserProfileDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  UserProfileDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  UserProfileDtoBuilder withEmail(String email) {
    _email = email;
    return this;
  }

  UserProfileDtoBuilder withPhotoUrl(String photoUrl) {
    _photoUrl = photoUrl;
    return this;
  }

  UserProfileDtoBuilder withTotalPoints(int totalPoints) {
    _totalPoints = totalPoints;
    return this;
  }

  UserProfileDtoBuilder withLevel(int level) {
    _level = level;
    return this;
  }

  UserProfileDtoBuilder withBadges(List<String> badges) {
    _badges = badges;
    return this;
  }

  UserProfileDtoBuilder addBadge(String badge) {
    _badges.add(badge);
    return this;
  }

  UserProfileDtoBuilder withLocation(String location) {
    _location = location;
    return this;
  }

  UserProfileDtoBuilder withCoordinates(double latitude, double longitude) {
    _latitude = latitude;
    _longitude = longitude;
    return this;
  }

  UserProfileDtoBuilder withCreatedAt(String createdAt) {
    _createdAt = createdAt;
    return this;
  }

  UserProfileDtoBuilder withLastActiveAt(String lastActiveAt) {
    _lastActiveAt = lastActiveAt;
    return this;
  }

  UserProfileDto build() {
    if (_id == null ||
        _name == null ||
        _email == null ||
        _totalPoints == null ||
        _level == null ||
        _createdAt == null) {
      throw ArgumentError(
          'id, name, email, totalPoints, level e createdAt são obrigatórios');
    }
    return UserProfileDto(
      id: _id!,
      name: _name!,
      email: _email!,
      photoUrl: _photoUrl,
      totalPoints: _totalPoints!,
      level: _level!,
      badges: _badges,
      location: _location,
      latitude: _latitude,
      longitude: _longitude,
      createdAt: _createdAt!,
      lastActiveAt: _lastActiveAt,
    );
  }
}

