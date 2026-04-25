import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'onboarding_model.freezed.dart';
part 'onboarding_model.g.dart';

@freezed
@HiveType(typeId: 0)
class OnboardingModel with _$OnboardingModel {
  const factory OnboardingModel({
    @HiveField(0) required String id,
    @HiveField(1) required String name,
    @HiveField(2) required int age,
    @HiveField(3) required String email,
    @HiveField(4) @Default('UTC') String timezone,
    @HiveField(5) required bool hasPartner,
    @HiveField(6) required DateTime babyDob,
    @HiveField(7) required bool multipleBirth,
    @HiveField(8) required int numberOfBabies,
    @HiveField(9) required String deliveryType,
    @HiveField(10) required String painLevel,
    @HiveField(11) required String sleepQuality,
    @HiveField(12) required List<String> preExistingConditions,
    @HiveField(13) required String employmentStatus,
    @HiveField(14) required String livingSetup,
    @HiveField(15) required List<String> emotionalGoals,
    @HiveField(16) required List<String> recoveryGoals,
    @HiveField(17) required String notificationTone,
    @HiveField(18) required String preferredContentFormat,
    @HiveField(19) required String dndStartTime,
    @HiveField(20) required String dndEndTime,
    @HiveField(21) required bool enableWearableSync,
    @HiveField(22) required bool enableCloudSync,
    @HiveField(23) required DateTime createdAt,
    @HiveField(24) required DateTime updatedAt,
  }) = _OnboardingModel;

  factory OnboardingModel.fromJson(Map<String, dynamic> json) =>
      _$OnboardingModelFromJson(json);
}

// Enums for UI representation
enum DeliveryType {
  vaginal,
  cSection,
  vbac,
}

enum PreExistingCondition {
  none,
  diabetes,
  pcos,
  depression,
  anxiety,
  hypertension,
}

enum EmploymentStatus {
  fullTime,
  partTime,
  selfEmployed,
  onLeave,
  notEmployed,
}

enum LivingSetup {
  withPartner,
  withFamily,
  single,
  other,
}

enum ContentFormat {
  text,
  audio,
  video,
  mixed,
} 