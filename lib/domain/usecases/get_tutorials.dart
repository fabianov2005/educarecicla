import '../../core/utils/result.dart';
import '../entities/tutorial.dart';
import '../repositories/tutorial_repository.dart';

class GetTutorials {
  final TutorialRepository repository;

  GetTutorials(this.repository);

  Future<Result<List<Tutorial>>> byMaterial(String materialId) {
    return repository.getTutorialsByMaterial(materialId);
  }

  Future<Result<Tutorial>> byId(String tutorialId) {
    return repository.getTutorialById(tutorialId);
  }

  Future<Result<List<Tutorial>>> favorites(String userId) {
    return repository.getFavoriteTutorials(userId);
  }
}

