import '../../core/utils/result.dart';
import '../entities/challenge.dart';
import '../entities/user_profile.dart';

abstract class GamificationRepository {
  Future<Result<List<Challenge>>> getActiveChallenges();
  Future<Result<List<Challenge>>> getUserChallenges(String userId);
  Future<Result<Challenge>> joinChallenge(String userId, String challengeId);
  Future<Result<void>> recordRecyclingAction(
    String userId,
    String materialId,
    double quantity,
  );
  Future<Result<List<UserProfile>>> getRanking({
    String? region,
    String? period, // 'weekly', 'monthly', 'yearly'
  });
  Future<Result<UserProfile>> getUserProfile(String userId);
}

