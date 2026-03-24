import '../../core/utils/result.dart';
import '../entities/collection_point.dart';

abstract class CollectionPointRepository {
  Future<Result<List<CollectionPoint>>> getNearbyCollectionPoints(
    double latitude,
    double longitude,
    double radiusInKm,
  );
  Future<Result<List<CollectionPoint>>> getCollectionPointsByMaterial(
    String materialType,
    double latitude,
    double longitude,
  );
}

