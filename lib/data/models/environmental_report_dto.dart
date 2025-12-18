import '../../domain/entities/environmental_report.dart';

class EnvironmentalImpactDto {
  final double co2Saved;
  final double waterSaved;
  final double energySaved;
  final int jobsCreated;
  final double wasteDiverted;

  EnvironmentalImpactDto({
    required this.co2Saved,
    required this.waterSaved,
    required this.energySaved,
    required this.jobsCreated,
    required this.wasteDiverted,
  });

  factory EnvironmentalImpactDto.fromJson(Map<String, dynamic> json) {
    return EnvironmentalImpactDto(
      co2Saved: (json['co2_saved'] as num).toDouble(),
      waterSaved: (json['water_saved'] as num).toDouble(),
      energySaved: (json['energy_saved'] as num).toDouble(),
      jobsCreated: json['jobs_created'] as int,
      wasteDiverted: (json['waste_diverted'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'co2_saved': co2Saved,
      'water_saved': waterSaved,
      'energy_saved': energySaved,
      'jobs_created': jobsCreated,
      'waste_diverted': wasteDiverted,
    };
  }

  EnvironmentalImpact toEntity() {
    return EnvironmentalImpact(
      co2Saved: co2Saved,
      waterSaved: waterSaved,
      energySaved: energySaved,
      jobsCreated: jobsCreated,
      wasteDiverted: wasteDiverted,
    );
  }
}

class EnvironmentalReportDto {
  final String id;
  final String region;
  final double latitude;
  final double longitude;
  final EnvironmentalImpactDto positiveImpact;
  final EnvironmentalImpactDto negativeImpact;
  final double recyclingRate;
  final String reportDate;
  final String? lastUpdated;

  EnvironmentalReportDto({
    required this.id,
    required this.region,
    required this.latitude,
    required this.longitude,
    required this.positiveImpact,
    required this.negativeImpact,
    required this.recyclingRate,
    required this.reportDate,
    this.lastUpdated,
  });

  factory EnvironmentalReportDto.fromJson(Map<String, dynamic> json) {
    return EnvironmentalReportDto(
      id: json['id'] as String,
      region: json['region'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      positiveImpact: EnvironmentalImpactDto.fromJson(
          json['positive_impact'] as Map<String, dynamic>),
      negativeImpact: EnvironmentalImpactDto.fromJson(
          json['negative_impact'] as Map<String, dynamic>),
      recyclingRate: (json['recycling_rate'] as num).toDouble(),
      reportDate: json['report_date'] as String,
      lastUpdated: json['last_updated'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'region': region,
      'latitude': latitude,
      'longitude': longitude,
      'positive_impact': positiveImpact.toJson(),
      'negative_impact': negativeImpact.toJson(),
      'recycling_rate': recyclingRate,
      'report_date': reportDate,
      'last_updated': lastUpdated,
    };
  }

  // Transforma DTO em entidade de negócio
  EnvironmentalReport toEntity() {
    return EnvironmentalReport(
      id: id,
      region: region,
      latitude: latitude,
      longitude: longitude,
      positiveImpact: positiveImpact.toEntity(),
      negativeImpact: negativeImpact.toEntity(),
      recyclingRate: recyclingRate,
      reportDate: DateTime.parse(reportDate),
      lastUpdated: lastUpdated != null ? DateTime.parse(lastUpdated!) : null,
    );
  }
}

// Builder Pattern para EnvironmentalImpactDto
class EnvironmentalImpactDtoBuilder {
  double? _co2Saved;
  double? _waterSaved;
  double? _energySaved;
  int? _jobsCreated;
  double? _wasteDiverted;

  EnvironmentalImpactDtoBuilder withCo2Saved(double co2Saved) {
    _co2Saved = co2Saved;
    return this;
  }

  EnvironmentalImpactDtoBuilder withWaterSaved(double waterSaved) {
    _waterSaved = waterSaved;
    return this;
  }

  EnvironmentalImpactDtoBuilder withEnergySaved(double energySaved) {
    _energySaved = energySaved;
    return this;
  }

  EnvironmentalImpactDtoBuilder withJobsCreated(int jobsCreated) {
    _jobsCreated = jobsCreated;
    return this;
  }

  EnvironmentalImpactDtoBuilder withWasteDiverted(double wasteDiverted) {
    _wasteDiverted = wasteDiverted;
    return this;
  }

  EnvironmentalImpactDto build() {
    if (_co2Saved == null ||
        _waterSaved == null ||
        _energySaved == null ||
        _jobsCreated == null ||
        _wasteDiverted == null) {
      throw ArgumentError('Todos os campos são obrigatórios');
    }
    return EnvironmentalImpactDto(
      co2Saved: _co2Saved!,
      waterSaved: _waterSaved!,
      energySaved: _energySaved!,
      jobsCreated: _jobsCreated!,
      wasteDiverted: _wasteDiverted!,
    );
  }
}

// Builder Pattern para EnvironmentalReportDto
class EnvironmentalReportDtoBuilder {
  String? _id;
  String? _region;
  double? _latitude;
  double? _longitude;
  EnvironmentalImpactDto? _positiveImpact;
  EnvironmentalImpactDto? _negativeImpact;
  double? _recyclingRate;
  String? _reportDate;
  String? _lastUpdated;

  EnvironmentalReportDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  EnvironmentalReportDtoBuilder withRegion(String region) {
    _region = region;
    return this;
  }

  EnvironmentalReportDtoBuilder withLocation(double latitude, double longitude) {
    _latitude = latitude;
    _longitude = longitude;
    return this;
  }

  EnvironmentalReportDtoBuilder withPositiveImpact(EnvironmentalImpactDto impact) {
    _positiveImpact = impact;
    return this;
  }

  EnvironmentalReportDtoBuilder withNegativeImpact(EnvironmentalImpactDto impact) {
    _negativeImpact = impact;
    return this;
  }

  EnvironmentalReportDtoBuilder withRecyclingRate(double rate) {
    _recyclingRate = rate;
    return this;
  }

  EnvironmentalReportDtoBuilder withReportDate(String date) {
    _reportDate = date;
    return this;
  }

  EnvironmentalReportDtoBuilder withLastUpdated(String date) {
    _lastUpdated = date;
    return this;
  }

  EnvironmentalReportDto build() {
    if (_id == null ||
        _region == null ||
        _latitude == null ||
        _longitude == null ||
        _positiveImpact == null ||
        _negativeImpact == null ||
        _recyclingRate == null ||
        _reportDate == null) {
      throw ArgumentError('Todos os campos obrigatórios devem ser preenchidos');
    }
    return EnvironmentalReportDto(
      id: _id!,
      region: _region!,
      latitude: _latitude!,
      longitude: _longitude!,
      positiveImpact: _positiveImpact!,
      negativeImpact: _negativeImpact!,
      recyclingRate: _recyclingRate!,
      reportDate: _reportDate!,
      lastUpdated: _lastUpdated,
    );
  }
}

