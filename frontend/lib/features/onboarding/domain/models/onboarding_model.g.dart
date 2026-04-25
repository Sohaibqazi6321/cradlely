// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OnboardingModelAdapter extends TypeAdapter<OnboardingModel> {
  @override
  final int typeId = 0;

  @override
  OnboardingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnboardingModel(
      id: fields[0] as String,
      name: fields[1] as String,
      age: fields[2] as int,
      email: fields[3] as String,
      timezone: fields[4] as String,
      hasPartner: fields[5] as bool,
      babyDob: fields[6] as DateTime,
      multipleBirth: fields[7] as bool,
      numberOfBabies: fields[8] as int,
      deliveryType: fields[9] as String,
      painLevel: fields[10] as String,
      sleepQuality: fields[11] as String,
      preExistingConditions: (fields[12] as List).cast<String>(),
      employmentStatus: fields[13] as String,
      livingSetup: fields[14] as String,
      emotionalGoals: (fields[15] as List).cast<String>(),
      recoveryGoals: (fields[16] as List).cast<String>(),
      notificationTone: fields[17] as String,
      preferredContentFormat: fields[18] as String,
      dndStartTime: fields[19] as String,
      dndEndTime: fields[20] as String,
      enableWearableSync: fields[21] as bool,
      enableCloudSync: fields[22] as bool,
      createdAt: fields[23] as DateTime,
      updatedAt: fields[24] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, OnboardingModel obj) {
    writer
      ..writeByte(25)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.timezone)
      ..writeByte(5)
      ..write(obj.hasPartner)
      ..writeByte(6)
      ..write(obj.babyDob)
      ..writeByte(7)
      ..write(obj.multipleBirth)
      ..writeByte(8)
      ..write(obj.numberOfBabies)
      ..writeByte(9)
      ..write(obj.deliveryType)
      ..writeByte(10)
      ..write(obj.painLevel)
      ..writeByte(11)
      ..write(obj.sleepQuality)
      ..writeByte(12)
      ..write(obj.preExistingConditions)
      ..writeByte(13)
      ..write(obj.employmentStatus)
      ..writeByte(14)
      ..write(obj.livingSetup)
      ..writeByte(15)
      ..write(obj.emotionalGoals)
      ..writeByte(16)
      ..write(obj.recoveryGoals)
      ..writeByte(17)
      ..write(obj.notificationTone)
      ..writeByte(18)
      ..write(obj.preferredContentFormat)
      ..writeByte(19)
      ..write(obj.dndStartTime)
      ..writeByte(20)
      ..write(obj.dndEndTime)
      ..writeByte(21)
      ..write(obj.enableWearableSync)
      ..writeByte(22)
      ..write(obj.enableCloudSync)
      ..writeByte(23)
      ..write(obj.createdAt)
      ..writeByte(24)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnboardingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OnboardingModelImpl _$$OnboardingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      age: (json['age'] as num).toInt(),
      email: json['email'] as String,
      timezone: json['timezone'] as String? ?? 'UTC',
      hasPartner: json['hasPartner'] as bool,
      babyDob: DateTime.parse(json['babyDob'] as String),
      multipleBirth: json['multipleBirth'] as bool,
      numberOfBabies: (json['numberOfBabies'] as num).toInt(),
      deliveryType: json['deliveryType'] as String,
      painLevel: json['painLevel'] as String,
      sleepQuality: json['sleepQuality'] as String,
      preExistingConditions: (json['preExistingConditions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      employmentStatus: json['employmentStatus'] as String,
      livingSetup: json['livingSetup'] as String,
      emotionalGoals: (json['emotionalGoals'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      recoveryGoals: (json['recoveryGoals'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      notificationTone: json['notificationTone'] as String,
      preferredContentFormat: json['preferredContentFormat'] as String,
      dndStartTime: json['dndStartTime'] as String,
      dndEndTime: json['dndEndTime'] as String,
      enableWearableSync: json['enableWearableSync'] as bool,
      enableCloudSync: json['enableCloudSync'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$OnboardingModelImplToJson(
        _$OnboardingModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'age': instance.age,
      'email': instance.email,
      'timezone': instance.timezone,
      'hasPartner': instance.hasPartner,
      'babyDob': instance.babyDob.toIso8601String(),
      'multipleBirth': instance.multipleBirth,
      'numberOfBabies': instance.numberOfBabies,
      'deliveryType': instance.deliveryType,
      'painLevel': instance.painLevel,
      'sleepQuality': instance.sleepQuality,
      'preExistingConditions': instance.preExistingConditions,
      'employmentStatus': instance.employmentStatus,
      'livingSetup': instance.livingSetup,
      'emotionalGoals': instance.emotionalGoals,
      'recoveryGoals': instance.recoveryGoals,
      'notificationTone': instance.notificationTone,
      'preferredContentFormat': instance.preferredContentFormat,
      'dndStartTime': instance.dndStartTime,
      'dndEndTime': instance.dndEndTime,
      'enableWearableSync': instance.enableWearableSync,
      'enableCloudSync': instance.enableCloudSync,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
