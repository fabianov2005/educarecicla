import '../../core/utils/result.dart';
import '../entities/environmental_report.dart';
import '../repositories/environmental_report_repository.dart';

class GetEnvironmentalReport {
  final EnvironmentalReportRepository repository;

  GetEnvironmentalReport(this.repository);

  Future<Result<EnvironmentalReport>> byLocation(
    double latitude,
    double longitude,
  ) {
    return repository.getReportByLocation(latitude, longitude);
  }

  Future<Result<EnvironmentalReport>> byRegion(String region) {
    return repository.getReportByRegion(region);
  }
}

