import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'recovery_model.g.dart';

// Define the Recovery Plan model
@HiveType(typeId: 2)
@JsonSerializable()
class RecoveryPlanModel {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final String currentPhase;

  @HiveField(2)
  final int weeksPostpartum;

  @HiveField(3)
  final int daysPostpartum;

  @HiveField(4)
  final Map<String, List<String>> dailyActivities;

  @HiveField(5)
  final List<String> recommendedContent;

  @HiveField(6)
  final List<String> customRecommendations;

  @HiveField(7)
  final List<String> alertFlags;

  @HiveField(8)
  final String pace;

  @HiveField(9)
  final String nextMilestone;

  RecoveryPlanModel({
    required this.userId,
    required this.currentPhase,
    required this.weeksPostpartum,
    required this.daysPostpartum,
    required this.dailyActivities,
    required this.recommendedContent,
    required this.customRecommendations,
    required this.alertFlags,
    required this.pace,
    required this.nextMilestone,
  });

  factory RecoveryPlanModel.fromJson(Map<String, dynamic> json) => _$RecoveryPlanModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecoveryPlanModelToJson(this);
}

// Define the Daily Activity model
@HiveType(typeId: 3)
@JsonSerializable()
class DailyActivityModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String activityType;

  @HiveField(4)
  final int durationMinutes;

  @HiveField(5)
  final String? timeOfDay;

  @HiveField(6)
  final int? repetitions;

  @HiveField(7)
  final String? videoUrl;

  @HiveField(8)
  final String? imageUrl;

  @HiveField(9)
  final bool isCompleted;

  DailyActivityModel({
    required this.id,
    required this.title,
    required this.description,
    required this.activityType,
    required this.durationMinutes,
    this.timeOfDay,
    this.repetitions,
    this.videoUrl,
    this.imageUrl,
    this.isCompleted = false,
  });

  factory DailyActivityModel.fromJson(Map<String, dynamic> json) => _$DailyActivityModelFromJson(json);

  Map<String, dynamic> toJson() => _$DailyActivityModelToJson(this);

  // Create a copy with modified fields
  DailyActivityModel copyWith({
    String? id,
    String? title,
    String? description,
    String? activityType,
    int? durationMinutes,
    String? timeOfDay,
    int? repetitions,
    String? videoUrl,
    String? imageUrl,
    bool? isCompleted,
  }) {
    return DailyActivityModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      activityType: activityType ?? this.activityType,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      timeOfDay: timeOfDay ?? this.timeOfDay,
      repetitions: repetitions ?? this.repetitions,
      videoUrl: videoUrl ?? this.videoUrl,
      imageUrl: imageUrl ?? this.imageUrl,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

// Define the Daily Check-in model
@HiveType(typeId: 4)
@JsonSerializable()
class DailyCheckInModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final DateTime date;

  @HiveField(3)
  final String mood;

  @HiveField(4)
  final String energy;

  @HiveField(5)
  final String pain;

  @HiveField(6)
  final List<String>? painLocations;

  @HiveField(7)
  final String sleepQuality;

  @HiveField(8)
  final double sleepHours;

  @HiveField(9)
  final List<String> symptoms;

  @HiveField(10)
  final String? notes;

  @HiveField(11)
  final int hydrationGlasses;

  @HiveField(12)
  final List<String> completedActivities;

  @HiveField(13)
  final int? stepCount;

  @HiveField(14)
  final double? heartRateVariability;

  DailyCheckInModel({
    required this.id,
    required this.userId,
    required this.date,
    required this.mood,
    required this.energy,
    required this.pain,
    this.painLocations,
    required this.sleepQuality,
    required this.sleepHours,
    required this.symptoms,
    this.notes,
    required this.hydrationGlasses,
    required this.completedActivities,
    this.stepCount,
    this.heartRateVariability,
  });

  factory DailyCheckInModel.fromJson(Map<String, dynamic> json) => _$DailyCheckInModelFromJson(json);

  Map<String, dynamic> toJson() => _$DailyCheckInModelToJson(this);
}

// Define the Content Item model
@HiveType(typeId: 5)
@JsonSerializable()
class ContentItemModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String contentType;

  @HiveField(4)
  final String url;

  @HiveField(5)
  final String? thumbnailUrl;

  @HiveField(6)
  final int? durationMinutes;

  @HiveField(7)
  final bool expertReviewed;

  ContentItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.contentType,
    required this.url,
    this.thumbnailUrl,
    this.durationMinutes,
    this.expertReviewed = false,
  });

  factory ContentItemModel.fromJson(Map<String, dynamic> json) => _$ContentItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContentItemModelToJson(this);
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