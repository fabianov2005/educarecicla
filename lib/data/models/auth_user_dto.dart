import '../../domain/entities/auth_user.dart';

class AuthUserDto {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final String? token;
  final String? expiresAt;

  AuthUserDto({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    this.token,
    this.expiresAt,
  });

  factory AuthUserDto.fromJson(Map<String, dynamic> json) {
    return AuthUserDto(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      photoUrl: json['photo_url'] as String?,
      token: json['token'] as String?,
      expiresAt: json['expires_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'photo_url': photoUrl,
      'token': token,
      'expires_at': expiresAt,
    };
  }

  AuthUser toEntity() {
    return AuthUser(
      id: id,
      email: email,
      name: name,
      photoUrl: photoUrl,
      token: token,
      expiresAt: expiresAt != null ? DateTime.parse(expiresAt!) : null,
    );
  }
}

class AuthUserDtoBuilder {
  String? _id;
  String? _email;
  String? _name;
  String? _photoUrl;
  String? _token;
  String? _expiresAt;

  AuthUserDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  AuthUserDtoBuilder withEmail(String email) {
    _email = email;
    return this;
  }

  AuthUserDtoBuilder withName(String name) {
    _name = name;
    return this;
  }

  AuthUserDtoBuilder withPhotoUrl(String photoUrl) {
    _photoUrl = photoUrl;
    return this;
  }

  AuthUserDtoBuilder withToken(String token) {
    _token = token;
    return this;
  }

  AuthUserDtoBuilder withExpiresAt(String expiresAt) {
    _expiresAt = expiresAt;
    return this;
  }

  AuthUserDto build() {
    if (_id == null || _email == null || _name == null) {
      throw ArgumentError('id, email e name são obrigatórios');
    }
    return AuthUserDto(
      id: _id!,
      email: _email!,
      name: _name!,
      photoUrl: _photoUrl,
      token: _token,
      expiresAt: _expiresAt,
    );
  }
}

