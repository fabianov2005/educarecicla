import '../../core/utils/result.dart';
import '../entities/challenge.dart';
import '../repositories/gamification_repository.dart';

class GetChallenges {
  final GamificationRepository repository;

  GetChallenges(this.repository);

  Future<Result<List<Challenge>>> active() {
    return repository.getActiveChallenges();
  }

  Future<Result<List<Challenge>>> userChallenges(String userId) {
    return repository.getUserChallenges(userId);
  }
}

