import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'onboarding_model.g.dart';

@HiveType(typeId: 1)
@JsonSerializable()
class OnboardingModel {
  @HiveField(0)
  final String? id;

  // Personal Information
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final int age;
  
  @HiveField(3)
  final String timezone;
  
  @HiveField(4)
  final String? email;

  // Partner and Baby Information
  @HiveField(5)
  final bool hasPartner;
  
  @HiveField(6)
  final DateTime babyDob;
  
  @HiveField(7)
  final bool multipleBirth;
  
  @HiveField(8)
  final int numberOfBabies;

  // Delivery Information
  @HiveField(9)
  final String deliveryType; // 'vaginal', 'c_section', 'vbac'
  
  @HiveField(10)
  final List<String> complications;
  
  @HiveField(11)
  final int painLevel; // 1-10 scale
  
  @HiveField(12)
  final int sleepQuality; // 1-10 scale

  // Health Information
  @HiveField(13)
  final List<String> preExistingConditions;

  // Lifestyle Information
  @HiveField(14)
  final String employmentStatus;
  
  @HiveField(15)
  final String livingSetup;

  // Goals and Preferences
  @HiveField(16)
  final List<String> emotionalGoals;
  
  @HiveField(17)
  final List<String> recoveryGoals;

  // Notification Preferences
  @HiveField(18)
  final String notificationTone;
  
  @HiveField(19)
  final String preferredContentFormat;
  
  @HiveField(20)
  final String dndStartTime; // HH:MM format
  
  @HiveField(21)
  final String dndEndTime; // HH:MM format

  // Optional Features
  @HiveField(22)
  final bool enableWearableSync;
  
  @HiveField(23)
  final bool enableCloudSync;

  // Generated Data (received from API)
  @HiveField(24)
  final List<String>? onboardingTags;
  
  @HiveField(25)
  final Map<String, dynamic>? recoveryProfile;

  OnboardingModel({
    this.id,
    required this.name,
    required this.age,
    required this.timezone,
    this.email,
    required this.hasPartner,
    required this.babyDob,
    this.multipleBirth = false,
    this.numberOfBabies = 1,
    required this.deliveryType,
    required this.complications,
    required this.painLevel,
    required this.sleepQuality,
    required this.preExistingConditions,
    required this.employmentStatus,
    required this.livingSetup,
    required this.emotionalGoals,
    required this.recoveryGoals,
    this.notificationTone = 'default',
    this.preferredContentFormat = 'mixed',
    required this.dndStartTime,
    required this.dndEndTime,
    this.enableWearableSync = false,
    this.enableCloudSync = false,
    this.onboardingTags,
    this.recoveryProfile,
  });

  factory OnboardingModel.fromJson(Map<String, dynamic> json) => _$OnboardingModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingModelToJson(this);

  // Create a copy of the model with modified fields
  OnboardingModel copyWith({
    String? id,
    String? name,
    int? age,
    String? timezone,
    String? email,
    bool? hasPartner,
    DateTime? babyDob,
    bool? multipleBirth,
    int? numberOfBabies,
    String? deliveryType,
    List<String>? complications,
    int? painLevel,
    int? sleepQuality,
    List<String>? preExistingConditions,
    String? employmentStatus,
    String? livingSetup,
    List<String>? emotionalGoals,
    List<String>? recoveryGoals,
    String? notificationTone,
    String? preferredContentFormat,
    String? dndStartTime,
    String? dndEndTime,
    bool? enableWearableSync,
    bool? enableCloudSync,
    List<String>? onboardingTags,
    Map<String, dynamic>? recoveryProfile,
  }) {
    return OnboardingModel(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      timezone: timezone ?? this.timezone,
      email: email ?? this.email,
      hasPartner: hasPartner ?? this.hasPartner,
      babyDob: babyDob ?? this.babyDob,
      multipleBirth: multipleBirth ?? this.multipleBirth,
      numberOfBabies: numberOfBabies ?? this.numberOfBabies,
      deliveryType: deliveryType ?? this.deliveryType,
      complications: complications ?? this.complications,
      painLevel: painLevel ?? this.painLevel,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      preExistingConditions: preExistingConditions ?? this.preExistingConditions,
      employmentStatus: employmentStatus ?? this.employmentStatus,
      livingSetup: livingSetup ?? this.livingSetup,
      emotionalGoals: emotionalGoals ?? this.emotionalGoals,
      recoveryGoals: recoveryGoals ?? this.recoveryGoals,
      notificationTone: notificationTone ?? this.notificationTone,
      preferredContentFormat: preferredContentFormat ?? this.preferredContentFormat,
      dndStartTime: dndStartTime ?? this.dndStartTime,
      dndEndTime: dndEndTime ?? this.dndEndTime,
      enableWearableSync: enableWearableSync ?? this.enableWearableSync,
      enableCloudSync: enableCloudSync ?? this.enableCloudSync,
      onboardingTags: onboardingTags ?? this.onboardingTags,
      recoveryProfile: recoveryProfile ?? this.recoveryProfile,
    );
  }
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