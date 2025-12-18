import '../../domain/entities/community_post.dart';

class CommunityPostDto {
  final String id;
  final String userId;
  final String userName;
  final String? userPhotoUrl;
  final String content;
  final List<String> imageUrls;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final String createdAt;
  final String? updatedAt;

  CommunityPostDto({
    required this.id,
    required this.userId,
    required this.userName,
    this.userPhotoUrl,
    required this.content,
    required this.imageUrls,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
    required this.createdAt,
    this.updatedAt,
  });

  factory CommunityPostDto.fromJson(Map<String, dynamic> json) {
    return CommunityPostDto(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      userName: json['user_name'] as String,
      userPhotoUrl: json['user_photo_url'] as String?,
      content: json['content'] as String,
      imageUrls: (json['image_urls'] as List<dynamic>).map((e) => e as String).toList(),
      likesCount: json['likes_count'] as int,
      commentsCount: json['comments_count'] as int,
      isLiked: json['is_liked'] as bool,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'user_name': userName,
      'user_photo_url': userPhotoUrl,
      'content': content,
      'image_urls': imageUrls,
      'likes_count': likesCount,
      'comments_count': commentsCount,
      'is_liked': isLiked,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  // Transforma DTO em entidade de negócio
  CommunityPost toEntity() {
    return CommunityPost(
      id: id,
      userId: userId,
      userName: userName,
      userPhotoUrl: userPhotoUrl,
      content: content,
      imageUrls: imageUrls,
      likesCount: likesCount,
      commentsCount: commentsCount,
      isLiked: isLiked,
      createdAt: DateTime.parse(createdAt),
      updatedAt: updatedAt != null ? DateTime.parse(updatedAt!) : null,
    );
  }
}

// Builder Pattern para CommunityPostDto
class CommunityPostDtoBuilder {
  String? _id;
  String? _userId;
  String? _userName;
  String? _userPhotoUrl;
  String? _content;
  List<String> _imageUrls = [];
  int? _likesCount;
  int? _commentsCount;
  bool? _isLiked;
  String? _createdAt;
  String? _updatedAt;

  CommunityPostDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  CommunityPostDtoBuilder withUserId(String userId) {
    _userId = userId;
    return this;
  }

  CommunityPostDtoBuilder withUserName(String userName) {
    _userName = userName;
    return this;
  }

  CommunityPostDtoBuilder withUserPhotoUrl(String userPhotoUrl) {
    _userPhotoUrl = userPhotoUrl;
    return this;
  }

  CommunityPostDtoBuilder withContent(String content) {
    _content = content;
    return this;
  }

  CommunityPostDtoBuilder withImageUrls(List<String> imageUrls) {
    _imageUrls = imageUrls;
    return this;
  }

  CommunityPostDtoBuilder addImageUrl(String imageUrl) {
    _imageUrls.add(imageUrl);
    return this;
  }

  CommunityPostDtoBuilder withLikesCount(int likesCount) {
    _likesCount = likesCount;
    return this;
  }

  CommunityPostDtoBuilder withCommentsCount(int commentsCount) {
    _commentsCount = commentsCount;
    return this;
  }

  CommunityPostDtoBuilder withIsLiked(bool isLiked) {
    _isLiked = isLiked;
    return this;
  }

  CommunityPostDtoBuilder withCreatedAt(String createdAt) {
    _createdAt = createdAt;
    return this;
  }

  CommunityPostDtoBuilder withUpdatedAt(String updatedAt) {
    _updatedAt = updatedAt;
    return this;
  }

  CommunityPostDto build() {
    if (_id == null ||
        _userId == null ||
        _userName == null ||
        _content == null ||
        _likesCount == null ||
        _commentsCount == null ||
        _isLiked == null ||
        _createdAt == null) {
      throw ArgumentError('Todos os campos obrigatórios devem ser preenchidos');
    }
    return CommunityPostDto(
      id: _id!,
      userId: _userId!,
      userName: _userName!,
      userPhotoUrl: _userPhotoUrl,
      content: _content!,
      imageUrls: _imageUrls,
      likesCount: _likesCount!,
      commentsCount: _commentsCount!,
      isLiked: _isLiked!,
      createdAt: _createdAt!,
      updatedAt: _updatedAt,
    );
  }
}

