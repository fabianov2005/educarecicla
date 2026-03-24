import 'package:equatable/equatable.dart';

class EnvironmentalImpact extends Equatable {
  final double co2Saved; // em kg
  final double waterSaved; // em litros
  final double energySaved; // em kWh
  final int jobsCreated;
  final double wasteDiverted; // em kg

  const EnvironmentalImpact({
    required this.co2Saved,
    required this.waterSaved,
    required this.energySaved,
    required this.jobsCreated,
    required this.wasteDiverted,
  });

  @override
  List<Object?> get props => [
        co2Saved,
        waterSaved,
        energySaved,
        jobsCreated,
        wasteDiverted,
      ];
}

class EnvironmentalReport extends Equatable {
  final String id;
  final String region;
  final double latitude;
  final double longitude;
  final EnvironmentalImpact positiveImpact;
  final EnvironmentalImpact negativeImpact;
  final double recyclingRate; // porcentagem
  final DateTime reportDate;
  final DateTime? lastUpdated;

  const EnvironmentalReport({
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

  @override
  List<Object?> get props => [
        id,
        region,
        latitude,
        longitude,
        positiveImpact,
        negativeImpact,
        recyclingRate,
        reportDate,
        lastUpdated,
      ];
}

