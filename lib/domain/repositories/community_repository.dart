import '../../core/utils/result.dart';
import '../entities/community_post.dart';

abstract class CommunityRepository {
  Future<Result<List<CommunityPost>>> getFeed({int page = 0, int limit = 20});
  Future<Result<CommunityPost>> createPost(
    String userId,
    String content,
    List<String> imageUrls,
  );
  Future<Result<void>> likePost(String userId, String postId);
  Future<Result<void>> unlikePost(String userId, String postId);
  Future<Result<void>> commentPost(String userId, String postId, String comment);
}

