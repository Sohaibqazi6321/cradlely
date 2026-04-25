import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'recovery_model.freezed.dart';
part 'recovery_model.g.dart';

@freezed
class RecoveryPlanModel with _$RecoveryPlanModel {
  const factory RecoveryPlanModel({
    required String id,
    required String userId,
    required int weeksPostpartum,
    required String currentPhase,
    required List<String> recommendedActivities,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RecoveryPlanModel;

  factory RecoveryPlanModel.fromJson(Map<String, dynamic> json) =>
      _$RecoveryPlanModelFromJson(json);
}

@freezed
class RecoveryActivityModel with _$RecoveryActivityModel {
  const factory RecoveryActivityModel({
    required String id,
    required String title,
    required String description,
    required String category,
    required int durationMinutes,
    required bool isCompleted,
    DateTime? completedAt,
  }) = _RecoveryActivityModel;

  factory RecoveryActivityModel.fromJson(Map<String, dynamic> json) =>
      _$RecoveryActivityModelFromJson(json);
}

// Enums for UI representation
enum MoodLevel {
  veryLow,
  low,
  neutral,
  good,
  great,
}

enum EnergyLevel {
  exhausted,
  tired,
  moderate,
  energetic,
  veryEnergetic,
}

enum PainLevel {
  none,
  mild,
  moderate,
  severe,
  extreme,
}

enum SleepQuality {
  veryPoor,
  poor,
  fair,
  good,
  excellent,
}

enum ActivityType {
  hydration,
  pelvicFloor,
  breathing,
  stretching,
  walking,
  nutrition,
  rest,
  selfCare,
  social,
} 