import 'package:equatable/equatable.dart';

enum ChallengeType {
  individual,
  community,
}

enum ChallengeStatus {
  active,
  completed,
  expired,
}

class Challenge extends Equatable {
  final String id;
  final String title;
  final String description;
  final ChallengeType type;
  final ChallengeStatus status;
  final int targetValue;
  final String unit; // "kg", "items", etc
  final DateTime startDate;
  final DateTime endDate;
  final int pointsReward;
  final String? badgeId;
  final List<String> participants;
  final int currentProgress;

  const Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.status,
    required this.targetValue,
    required this.unit,
    required this.startDate,
    required this.endDate,
    required this.pointsReward,
    this.badgeId,
    required this.participants,
    required this.currentProgress,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        type,
        status,
        targetValue,
        unit,
        startDate,
        endDate,
        pointsReward,
        badgeId,
        participants,
        currentProgress,
      ];
}

