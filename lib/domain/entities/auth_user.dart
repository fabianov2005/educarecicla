import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final String? token;
  final DateTime? expiresAt;

  const AuthUser({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    this.token,
    this.expiresAt,
  });

  bool get isAuthenticated => token != null && expiresAt != null && expiresAt!.isAfter(DateTime.now());

  @override
  List<Object?> get props => [id, email, name, photoUrl, token, expiresAt];
}

