import '../../core/utils/result.dart';
import '../entities/environmental_report.dart';

abstract class EnvironmentalReportRepository {
  Future<Result<EnvironmentalReport>> getReportByLocation(
    double latitude,
    double longitude,
  );
  Future<Result<EnvironmentalReport>> getReportByRegion(String region);
}

