import '../../domain/entities/challenge.dart';

class ChallengeDto {
  final String id;
  final String title;
  final String description;
  final String type;
  final String status;
  final int targetValue;
  final String unit;
  final String startDate;
  final String endDate;
  final int pointsReward;
  final String? badgeId;
  final List<String> participants;
  final int currentProgress;

  ChallengeDto({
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

  factory ChallengeDto.fromJson(Map<String, dynamic> json) {
    return ChallengeDto(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: json['type'] as String,
      status: json['status'] as String,
      targetValue: json['target_value'] as int,
      unit: json['unit'] as String,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      pointsReward: json['points_reward'] as int,
      badgeId: json['badge_id'] as String?,
      participants: (json['participants'] as List<dynamic>).map((e) => e as String).toList(),
      currentProgress: json['current_progress'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'status': status,
      'target_value': targetValue,
      'unit': unit,
      'start_date': startDate,
      'end_date': endDate,
      'points_reward': pointsReward,
      'badge_id': badgeId,
      'participants': participants,
      'current_progress': currentProgress,
    };
  }

  // Transforma DTO em entidade de negócio
  Challenge toEntity() {
    return Challenge(
      id: id,
      title: title,
      description: description,
      type: _parseChallengeType(type),
      status: _parseChallengeStatus(status),
      targetValue: targetValue,
      unit: unit,
      startDate: DateTime.parse(startDate),
      endDate: DateTime.parse(endDate),
      pointsReward: pointsReward,
      badgeId: badgeId,
      participants: participants,
      currentProgress: currentProgress,
    );
  }

  ChallengeType _parseChallengeType(String type) {
    switch (type.toLowerCase()) {
      case 'individual':
        return ChallengeType.individual;
      case 'community':
        return ChallengeType.community;
      default:
        return ChallengeType.individual;
    }
  }

  ChallengeStatus _parseChallengeStatus(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return ChallengeStatus.active;
      case 'completed':
        return ChallengeStatus.completed;
      case 'expired':
        return ChallengeStatus.expired;
      default:
        return ChallengeStatus.active;
    }
  }
}

// Builder Pattern para ChallengeDto
class ChallengeDtoBuilder {
  String? _id;
  String? _title;
  String? _description;
  String? _type;
  String? _status;
  int? _targetValue;
  String? _unit;
  String? _startDate;
  String? _endDate;
  int? _pointsReward;
  String? _badgeId;
  List<String> _participants = [];
  int? _currentProgress;

  ChallengeDtoBuilder withId(String id) {
    _id = id;
    return this;
  }

  ChallengeDtoBuilder withTitle(String title) {
    _title = title;
    return this;
  }

  ChallengeDtoBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  ChallengeDtoBuilder withType(String type) {
    _type = type;
    return this;
  }

  ChallengeDtoBuilder withStatus(String status) {
    _status = status;
    return this;
  }

  ChallengeDtoBuilder withTargetValue(int targetValue) {
    _targetValue = targetValue;
    return this;
  }

  ChallengeDtoBuilder withUnit(String unit) {
    _unit = unit;
    return this;
  }

  ChallengeDtoBuilder withStartDate(String startDate) {
    _startDate = startDate;
    return this;
  }

  ChallengeDtoBuilder withEndDate(String endDate) {
    _endDate = endDate;
    return this;
  }

  ChallengeDtoBuilder withPointsReward(int pointsReward) {
    _pointsReward = pointsReward;
    return this;
  }

  ChallengeDtoBuilder withBadgeId(String badgeId) {
    _badgeId = badgeId;
    return this;
  }

  ChallengeDtoBuilder withParticipants(List<String> participants) {
    _participants = participants;
    return this;
  }

  ChallengeDtoBuilder addParticipant(String participant) {
    _participants.add(participant);
    return this;
  }

  ChallengeDtoBuilder withCurrentProgress(int currentProgress) {
    _currentProgress = currentProgress;
    return this;
  }

  ChallengeDto build() {
    if (_id == null ||
        _title == null ||
        _description == null ||
        _type == null ||
        _status == null ||
        _targetValue == null ||
        _unit == null ||
        _startDate == null ||
        _endDate == null ||
        _pointsReward == null ||
        _currentProgress == null) {
      throw ArgumentError('Todos os campos obrigatórios devem ser preenchidos');
    }
    return ChallengeDto(
      id: _id!,
      title: _title!,
      description: _description!,
      type: _type!,
      status: _status!,
      targetValue: _targetValue!,
      unit: _unit!,
      startDate: _startDate!,
      endDate: _endDate!,
      pointsReward: _pointsReward!,
      badgeId: _badgeId,
      participants: _participants,
      currentProgress: _currentProgress!,
    );
  }
}

