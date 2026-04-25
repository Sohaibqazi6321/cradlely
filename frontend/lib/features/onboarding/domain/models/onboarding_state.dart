/// State model for the onboarding process
class OnboardingState {
  // Demographics
  final String? name;
  final int? age;
  final DateTime? babyDob;
  final String? timezone;
  final bool? hasPartner;

  // Medical Information
  final String? deliveryType;
  final List<String>? complications;
  final int? painLevel;
  final int? sleepQuality;
  final List<String>? preExistingConditions;

  // Support Structure
  final String? livingSetup;
  final bool? multipleBirth;
  final int? numberOfBabies;
  final String? workStatus;

  // Goals
  final List<String>? emotionalGoals;
  final List<String>? recoveryGoals;
  final String? preferredTone;
  final String? contentPreference;

  // Preferences
  final bool? enableWearableSync;
  final bool? enableCloudSync;
  final String? notificationFrequency;
  final DateTime? dndStartTime;
  final DateTime? dndEndTime;

  // Status
  final bool isCompleted;

  /// Creates a new onboarding state
  const OnboardingState({
    this.name,
    this.age,
    this.babyDob,
    this.timezone,
    this.hasPartner,
    this.deliveryType,
    this.complications,
    this.painLevel,
    this.sleepQuality,
    this.preExistingConditions,
    this.livingSetup,
    this.multipleBirth,
    this.numberOfBabies,
    this.workStatus,
    this.emotionalGoals,
    this.recoveryGoals,
    this.preferredTone,
    this.contentPreference,
    this.enableWearableSync,
    this.enableCloudSync,
    this.notificationFrequency,
    this.dndStartTime,
    this.dndEndTime,
    this.isCompleted = false,
  });

  /// Creates an initial onboarding state with default values
  factory OnboardingState.initial() {
    return const OnboardingState(
      hasPartner: true,
      multipleBirth: false,
      numberOfBabies: 1,
      painLevel: 5,
      sleepQuality: 5,
      enableWearableSync: false,
      enableCloudSync: false,
      notificationFrequency: 'daily',
      complications: [],
      preExistingConditions: [],
      emotionalGoals: [],
      recoveryGoals: [],
      isCompleted: false,
    );
  }

  /// Creates a copy of this onboarding state with the given fields replaced with the new values
  OnboardingState copyWith({
    String? name,
    int? age,
    DateTime? babyDob,
    String? timezone,
    bool? hasPartner,
    String? deliveryType,
    List<String>? complications,
    int? painLevel,
    int? sleepQuality,
    List<String>? preExistingConditions,
    String? livingSetup,
    bool? multipleBirth,
    int? numberOfBabies,
    String? workStatus,
    List<String>? emotionalGoals,
    List<String>? recoveryGoals,
    String? preferredTone,
    String? contentPreference,
    bool? enableWearableSync,
    bool? enableCloudSync,
    String? notificationFrequency,
    DateTime? dndStartTime,
    DateTime? dndEndTime,
    bool? isCompleted,
  }) {
    return OnboardingState(
      name: name ?? this.name,
      age: age ?? this.age,
      babyDob: babyDob ?? this.babyDob,
      timezone: timezone ?? this.timezone,
      hasPartner: hasPartner ?? this.hasPartner,
      deliveryType: deliveryType ?? this.deliveryType,
      complications: complications ?? this.complications,
      painLevel: painLevel ?? this.painLevel,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      preExistingConditions: preExistingConditions ?? this.preExistingConditions,
      livingSetup: livingSetup ?? this.livingSetup,
      multipleBirth: multipleBirth ?? this.multipleBirth,
      numberOfBabies: numberOfBabies ?? this.numberOfBabies,
      workStatus: workStatus ?? this.workStatus,
      emotionalGoals: emotionalGoals ?? this.emotionalGoals,
      recoveryGoals: recoveryGoals ?? this.recoveryGoals,
      preferredTone: preferredTone ?? this.preferredTone,
      contentPreference: contentPreference ?? this.contentPreference,
      enableWearableSync: enableWearableSync ?? this.enableWearableSync,
      enableCloudSync: enableCloudSync ?? this.enableCloudSync,
      notificationFrequency: notificationFrequency ?? this.notificationFrequency,
      dndStartTime: dndStartTime ?? this.dndStartTime,
      dndEndTime: dndEndTime ?? this.dndEndTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  /// Converts this onboarding state to a map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'babyDob': babyDob?.millisecondsSinceEpoch,
      'timezone': timezone,
      'hasPartner': hasPartner,
      'deliveryType': deliveryType,
      'complications': complications,
      'painLevel': painLevel,
      'sleepQuality': sleepQuality,
      'preExistingConditions': preExistingConditions,
      'livingSetup': livingSetup,
      'multipleBirth': multipleBirth,
      'numberOfBabies': numberOfBabies,
      'workStatus': workStatus,
      'emotionalGoals': emotionalGoals,
      'recoveryGoals': recoveryGoals,
      'preferredTone': preferredTone,
      'contentPreference': contentPreference,
      'enableWearableSync': enableWearableSync,
      'enableCloudSync': enableCloudSync,
      'notificationFrequency': notificationFrequency,
      'dndStartTime': dndStartTime?.millisecondsSinceEpoch,
      'dndEndTime': dndEndTime?.millisecondsSinceEpoch,
      'isCompleted': isCompleted,
    };
  }

  /// Creates an onboarding state from a map
  factory OnboardingState.fromMap(Map<String, dynamic> map) {
    return OnboardingState(
      name: map['name'],
      age: map['age'],
      babyDob: map['babyDob'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['babyDob'])
          : null,
      timezone: map['timezone'],
      hasPartner: map['hasPartner'],
      deliveryType: map['deliveryType'],
      complications: map['complications'] != null
          ? List<String>.from(map['complications'])
          : null,
      painLevel: map['painLevel'],
      sleepQuality: map['sleepQuality'],
      preExistingConditions: map['preExistingConditions'] != null
          ? List<String>.from(map['preExistingConditions'])
          : null,
      livingSetup: map['livingSetup'],
      multipleBirth: map['multipleBirth'],
      numberOfBabies: map['numberOfBabies'],
      workStatus: map['workStatus'],
      emotionalGoals: map['emotionalGoals'] != null
          ? List<String>.from(map['emotionalGoals'])
          : null,
      recoveryGoals: map['recoveryGoals'] != null
          ? List<String>.from(map['recoveryGoals'])
          : null,
      preferredTone: map['preferredTone'],
      contentPreference: map['contentPreference'],
      enableWearableSync: map['enableWearableSync'],
      enableCloudSync: map['enableCloudSync'],
      notificationFrequency: map['notificationFrequency'],
      dndStartTime: map['dndStartTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['dndStartTime'])
          : null,
      dndEndTime: map['dndEndTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['dndEndTime'])
          : null,
      isCompleted: map['isCompleted'] ?? false,
    );
  }
}
