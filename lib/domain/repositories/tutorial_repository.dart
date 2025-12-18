import '../../core/utils/result.dart';
import '../entities/tutorial.dart';

abstract class TutorialRepository {
  Future<Result<List<Tutorial>>> getTutorialsByMaterial(String materialId);
  Future<Result<Tutorial>> getTutorialById(String tutorialId);
  Future<Result<List<Tutorial>>> getFavoriteTutorials(String userId);
  Future<Result<void>> saveFavoriteTutorial(String userId, String tutorialId);
  Future<Result<void>> removeFavoriteTutorial(String userId, String tutorialId);
}

