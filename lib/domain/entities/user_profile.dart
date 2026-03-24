import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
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
  final DateTime createdAt;
  final DateTime? lastActiveAt;

  const UserProfile({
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

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        photoUrl,
        totalPoints,
        level,
        badges,
        location,
        latitude,
        longitude,
        createdAt,
        lastActiveAt,
      ];
}

