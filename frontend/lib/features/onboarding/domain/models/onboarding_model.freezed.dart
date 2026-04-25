// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OnboardingModel _$OnboardingModelFromJson(Map<String, dynamic> json) {
  return _OnboardingModel.fromJson(json);
}

/// @nodoc
mixin _$OnboardingModel {
  @HiveField(0)
  String get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;
  @HiveField(2)
  int get age => throw _privateConstructorUsedError;
  @HiveField(3)
  String get email => throw _privateConstructorUsedError;
  @HiveField(4)
  String get timezone => throw _privateConstructorUsedError;
  @HiveField(5)
  bool get hasPartner => throw _privateConstructorUsedError;
  @HiveField(6)
  DateTime get babyDob => throw _privateConstructorUsedError;
  @HiveField(7)
  bool get multipleBirth => throw _privateConstructorUsedError;
  @HiveField(8)
  int get numberOfBabies => throw _privateConstructorUsedError;
  @HiveField(9)
  String get deliveryType => throw _privateConstructorUsedError;
  @HiveField(10)
  String get painLevel => throw _privateConstructorUsedError;
  @HiveField(11)
  String get sleepQuality => throw _privateConstructorUsedError;
  @HiveField(12)
  List<String> get preExistingConditions => throw _privateConstructorUsedError;
  @HiveField(13)
  String get employmentStatus => throw _privateConstructorUsedError;
  @HiveField(14)
  String get livingSetup => throw _privateConstructorUsedError;
  @HiveField(15)
  List<String> get emotionalGoals => throw _privateConstructorUsedError;
  @HiveField(16)
  List<String> get recoveryGoals => throw _privateConstructorUsedError;
  @HiveField(17)
  String get notificationTone => throw _privateConstructorUsedError;
  @HiveField(18)
  String get preferredContentFormat => throw _privateConstructorUsedError;
  @HiveField(19)
  String get dndStartTime => throw _privateConstructorUsedError;
  @HiveField(20)
  String get dndEndTime => throw _privateConstructorUsedError;
  @HiveField(21)
  bool get enableWearableSync => throw _privateConstructorUsedError;
  @HiveField(22)
  bool get enableCloudSync => throw _privateConstructorUsedError;
  @HiveField(23)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @HiveField(24)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this OnboardingModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnboardingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnboardingModelCopyWith<OnboardingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingModelCopyWith<$Res> {
  factory $OnboardingModelCopyWith(
          OnboardingModel value, $Res Function(OnboardingModel) then) =
      _$OnboardingModelCopyWithImpl<$Res, OnboardingModel>;
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) int age,
      @HiveField(3) String email,
      @HiveField(4) String timezone,
      @HiveField(5) bool hasPartner,
      @HiveField(6) DateTime babyDob,
      @HiveField(7) bool multipleBirth,
      @HiveField(8) int numberOfBabies,
      @HiveField(9) String deliveryType,
      @HiveField(10) String painLevel,
      @HiveField(11) String sleepQuality,
      @HiveField(12) List<String> preExistingConditions,
      @HiveField(13) String employmentStatus,
      @HiveField(14) String livingSetup,
      @HiveField(15) List<String> emotionalGoals,
      @HiveField(16) List<String> recoveryGoals,
      @HiveField(17) String notificationTone,
      @HiveField(18) String preferredContentFormat,
      @HiveField(19) String dndStartTime,
      @HiveField(20) String dndEndTime,
      @HiveField(21) bool enableWearableSync,
      @HiveField(22) bool enableCloudSync,
      @HiveField(23) DateTime createdAt,
      @HiveField(24) DateTime updatedAt});
}

/// @nodoc
class _$OnboardingModelCopyWithImpl<$Res, $Val extends OnboardingModel>
    implements $OnboardingModelCopyWith<$Res> {
  _$OnboardingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnboardingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? age = null,
    Object? email = null,
    Object? timezone = null,
    Object? hasPartner = null,
    Object? babyDob = null,
    Object? multipleBirth = null,
    Object? numberOfBabies = null,
    Object? deliveryType = null,
    Object? painLevel = null,
    Object? sleepQuality = null,
    Object? preExistingConditions = null,
    Object? employmentStatus = null,
    Object? livingSetup = null,
    Object? emotionalGoals = null,
    Object? recoveryGoals = null,
    Object? notificationTone = null,
    Object? preferredContentFormat = null,
    Object? dndStartTime = null,
    Object? dndEndTime = null,
    Object? enableWearableSync = null,
    Object? enableCloudSync = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      hasPartner: null == hasPartner
          ? _value.hasPartner
          : hasPartner // ignore: cast_nullable_to_non_nullable
              as bool,
      babyDob: null == babyDob
          ? _value.babyDob
          : babyDob // ignore: cast_nullable_to_non_nullable
              as DateTime,
      multipleBirth: null == multipleBirth
          ? _value.multipleBirth
          : multipleBirth // ignore: cast_nullable_to_non_nullable
              as bool,
      numberOfBabies: null == numberOfBabies
          ? _value.numberOfBabies
          : numberOfBabies // ignore: cast_nullable_to_non_nullable
              as int,
      deliveryType: null == deliveryType
          ? _value.deliveryType
          : deliveryType // ignore: cast_nullable_to_non_nullable
              as String,
      painLevel: null == painLevel
          ? _value.painLevel
          : painLevel // ignore: cast_nullable_to_non_nullable
              as String,
      sleepQuality: null == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as String,
      preExistingConditions: null == preExistingConditions
          ? _value.preExistingConditions
          : preExistingConditions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      employmentStatus: null == employmentStatus
          ? _value.employmentStatus
          : employmentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      livingSetup: null == livingSetup
          ? _value.livingSetup
          : livingSetup // ignore: cast_nullable_to_non_nullable
              as String,
      emotionalGoals: null == emotionalGoals
          ? _value.emotionalGoals
          : emotionalGoals // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recoveryGoals: null == recoveryGoals
          ? _value.recoveryGoals
          : recoveryGoals // ignore: cast_nullable_to_non_nullable
              as List<String>,
      notificationTone: null == notificationTone
          ? _value.notificationTone
          : notificationTone // ignore: cast_nullable_to_non_nullable
              as String,
      preferredContentFormat: null == preferredContentFormat
          ? _value.preferredContentFormat
          : preferredContentFormat // ignore: cast_nullable_to_non_nullable
              as String,
      dndStartTime: null == dndStartTime
          ? _value.dndStartTime
          : dndStartTime // ignore: cast_nullable_to_non_nullable
              as String,
      dndEndTime: null == dndEndTime
          ? _value.dndEndTime
          : dndEndTime // ignore: cast_nullable_to_non_nullable
              as String,
      enableWearableSync: null == enableWearableSync
          ? _value.enableWearableSync
          : enableWearableSync // ignore: cast_nullable_to_non_nullable
              as bool,
      enableCloudSync: null == enableCloudSync
          ? _value.enableCloudSync
          : enableCloudSync // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingModelImplCopyWith<$Res>
    implements $OnboardingModelCopyWith<$Res> {
  factory _$$OnboardingModelImplCopyWith(_$OnboardingModelImpl value,
          $Res Function(_$OnboardingModelImpl) then) =
      __$$OnboardingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) int age,
      @HiveField(3) String email,
      @HiveField(4) String timezone,
      @HiveField(5) bool hasPartner,
      @HiveField(6) DateTime babyDob,
      @HiveField(7) bool multipleBirth,
      @HiveField(8) int numberOfBabies,
      @HiveField(9) String deliveryType,
      @HiveField(10) String painLevel,
      @HiveField(11) String sleepQuality,
      @HiveField(12) List<String> preExistingConditions,
      @HiveField(13) String employmentStatus,
      @HiveField(14) String livingSetup,
      @HiveField(15) List<String> emotionalGoals,
      @HiveField(16) List<String> recoveryGoals,
      @HiveField(17) String notificationTone,
      @HiveField(18) String preferredContentFormat,
      @HiveField(19) String dndStartTime,
      @HiveField(20) String dndEndTime,
      @HiveField(21) bool enableWearableSync,
      @HiveField(22) bool enableCloudSync,
      @HiveField(23) DateTime createdAt,
      @HiveField(24) DateTime updatedAt});
}

/// @nodoc
class __$$OnboardingModelImplCopyWithImpl<$Res>
    extends _$OnboardingModelCopyWithImpl<$Res, _$OnboardingModelImpl>
    implements _$$OnboardingModelImplCopyWith<$Res> {
  __$$OnboardingModelImplCopyWithImpl(
      _$OnboardingModelImpl _value, $Res Function(_$OnboardingModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnboardingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? age = null,
    Object? email = null,
    Object? timezone = null,
    Object? hasPartner = null,
    Object? babyDob = null,
    Object? multipleBirth = null,
    Object? numberOfBabies = null,
    Object? deliveryType = null,
    Object? painLevel = null,
    Object? sleepQuality = null,
    Object? preExistingConditions = null,
    Object? employmentStatus = null,
    Object? livingSetup = null,
    Object? emotionalGoals = null,
    Object? recoveryGoals = null,
    Object? notificationTone = null,
    Object? preferredContentFormat = null,
    Object? dndStartTime = null,
    Object? dndEndTime = null,
    Object? enableWearableSync = null,
    Object? enableCloudSync = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$OnboardingModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      hasPartner: null == hasPartner
          ? _value.hasPartner
          : hasPartner // ignore: cast_nullable_to_non_nullable
              as bool,
      babyDob: null == babyDob
          ? _value.babyDob
          : babyDob // ignore: cast_nullable_to_non_nullable
              as DateTime,
      multipleBirth: null == multipleBirth
          ? _value.multipleBirth
          : multipleBirth // ignore: cast_nullable_to_non_nullable
              as bool,
      numberOfBabies: null == numberOfBabies
          ? _value.numberOfBabies
          : numberOfBabies // ignore: cast_nullable_to_non_nullable
              as int,
      deliveryType: null == deliveryType
          ? _value.deliveryType
          : deliveryType // ignore: cast_nullable_to_non_nullable
              as String,
      painLevel: null == painLevel
          ? _value.painLevel
          : painLevel // ignore: cast_nullable_to_non_nullable
              as String,
      sleepQuality: null == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as String,
      preExistingConditions: null == preExistingConditions
          ? _value._preExistingConditions
          : preExistingConditions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      employmentStatus: null == employmentStatus
          ? _value.employmentStatus
          : employmentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      livingSetup: null == livingSetup
          ? _value.livingSetup
          : livingSetup // ignore: cast_nullable_to_non_nullable
              as String,
      emotionalGoals: null == emotionalGoals
          ? _value._emotionalGoals
          : emotionalGoals // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recoveryGoals: null == recoveryGoals
          ? _value._recoveryGoals
          : recoveryGoals // ignore: cast_nullable_to_non_nullable
              as List<String>,
      notificationTone: null == notificationTone
          ? _value.notificationTone
          : notificationTone // ignore: cast_nullable_to_non_nullable
              as String,
      preferredContentFormat: null == preferredContentFormat
          ? _value.preferredContentFormat
          : preferredContentFormat // ignore: cast_nullable_to_non_nullable
              as String,
      dndStartTime: null == dndStartTime
          ? _value.dndStartTime
          : dndStartTime // ignore: cast_nullable_to_non_nullable
              as String,
      dndEndTime: null == dndEndTime
          ? _value.dndEndTime
          : dndEndTime // ignore: cast_nullable_to_non_nullable
              as String,
      enableWearableSync: null == enableWearableSync
          ? _value.enableWearableSync
          : enableWearableSync // ignore: cast_nullable_to_non_nullable
              as bool,
      enableCloudSync: null == enableCloudSync
          ? _value.enableCloudSync
          : enableCloudSync // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingModelImpl implements _OnboardingModel {
  const _$OnboardingModelImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.name,
      @HiveField(2) required this.age,
      @HiveField(3) required this.email,
      @HiveField(4) this.timezone = 'UTC',
      @HiveField(5) required this.hasPartner,
      @HiveField(6) required this.babyDob,
      @HiveField(7) required this.multipleBirth,
      @HiveField(8) required this.numberOfBabies,
      @HiveField(9) required this.deliveryType,
      @HiveField(10) required this.painLevel,
      @HiveField(11) required this.sleepQuality,
      @HiveField(12) required final List<String> preExistingConditions,
      @HiveField(13) required this.employmentStatus,
      @HiveField(14) required this.livingSetup,
      @HiveField(15) required final List<String> emotionalGoals,
      @HiveField(16) required final List<String> recoveryGoals,
      @HiveField(17) required this.notificationTone,
      @HiveField(18) required this.preferredContentFormat,
      @HiveField(19) required this.dndStartTime,
      @HiveField(20) required this.dndEndTime,
      @HiveField(21) required this.enableWearableSync,
      @HiveField(22) required this.enableCloudSync,
      @HiveField(23) required this.createdAt,
      @HiveField(24) required this.updatedAt})
      : _preExistingConditions = preExistingConditions,
        _emotionalGoals = emotionalGoals,
        _recoveryGoals = recoveryGoals;

  factory _$OnboardingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingModelImplFromJson(json);

  @override
  @HiveField(0)
  final String id;
  @override
  @HiveField(1)
  final String name;
  @override
  @HiveField(2)
  final int age;
  @override
  @HiveField(3)
  final String email;
  @override
  @JsonKey()
  @HiveField(4)
  final String timezone;
  @override
  @HiveField(5)
  final bool hasPartner;
  @override
  @HiveField(6)
  final DateTime babyDob;
  @override
  @HiveField(7)
  final bool multipleBirth;
  @override
  @HiveField(8)
  final int numberOfBabies;
  @override
  @HiveField(9)
  final String deliveryType;
  @override
  @HiveField(10)
  final String painLevel;
  @override
  @HiveField(11)
  final String sleepQuality;
  final List<String> _preExistingConditions;
  @override
  @HiveField(12)
  List<String> get preExistingConditions {
    if (_preExistingConditions is EqualUnmodifiableListView)
      return _preExistingConditions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_preExistingConditions);
  }

  @override
  @HiveField(13)
  final String employmentStatus;
  @override
  @HiveField(14)
  final String livingSetup;
  final List<String> _emotionalGoals;
  @override
  @HiveField(15)
  List<String> get emotionalGoals {
    if (_emotionalGoals is EqualUnmodifiableListView) return _emotionalGoals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_emotionalGoals);
  }

  final List<String> _recoveryGoals;
  @override
  @HiveField(16)
  List<String> get recoveryGoals {
    if (_recoveryGoals is EqualUnmodifiableListView) return _recoveryGoals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recoveryGoals);
  }

  @override
  @HiveField(17)
  final String notificationTone;
  @override
  @HiveField(18)
  final String preferredContentFormat;
  @override
  @HiveField(19)
  final String dndStartTime;
  @override
  @HiveField(20)
  final String dndEndTime;
  @override
  @HiveField(21)
  final bool enableWearableSync;
  @override
  @HiveField(22)
  final bool enableCloudSync;
  @override
  @HiveField(23)
  final DateTime createdAt;
  @override
  @HiveField(24)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'OnboardingModel(id: $id, name: $name, age: $age, email: $email, timezone: $timezone, hasPartner: $hasPartner, babyDob: $babyDob, multipleBirth: $multipleBirth, numberOfBabies: $numberOfBabies, deliveryType: $deliveryType, painLevel: $painLevel, sleepQuality: $sleepQuality, preExistingConditions: $preExistingConditions, employmentStatus: $employmentStatus, livingSetup: $livingSetup, emotionalGoals: $emotionalGoals, recoveryGoals: $recoveryGoals, notificationTone: $notificationTone, preferredContentFormat: $preferredContentFormat, dndStartTime: $dndStartTime, dndEndTime: $dndEndTime, enableWearableSync: $enableWearableSync, enableCloudSync: $enableCloudSync, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.hasPartner, hasPartner) ||
                other.hasPartner == hasPartner) &&
            (identical(other.babyDob, babyDob) || other.babyDob == babyDob) &&
            (identical(other.multipleBirth, multipleBirth) ||
                other.multipleBirth == multipleBirth) &&
            (identical(other.numberOfBabies, numberOfBabies) ||
                other.numberOfBabies == numberOfBabies) &&
            (identical(other.deliveryType, deliveryType) ||
                other.deliveryType == deliveryType) &&
            (identical(other.painLevel, painLevel) ||
                other.painLevel == painLevel) &&
            (identical(other.sleepQuality, sleepQuality) ||
                other.sleepQuality == sleepQuality) &&
            const DeepCollectionEquality()
                .equals(other._preExistingConditions, _preExistingConditions) &&
            (identical(other.employmentStatus, employmentStatus) ||
                other.employmentStatus == employmentStatus) &&
            (identical(other.livingSetup, livingSetup) ||
                other.livingSetup == livingSetup) &&
            const DeepCollectionEquality()
                .equals(other._emotionalGoals, _emotionalGoals) &&
            const DeepCollectionEquality()
                .equals(other._recoveryGoals, _recoveryGoals) &&
            (identical(other.notificationTone, notificationTone) ||
                other.notificationTone == notificationTone) &&
            (identical(other.preferredContentFormat, preferredContentFormat) ||
                other.preferredContentFormat == preferredContentFormat) &&
            (identical(other.dndStartTime, dndStartTime) ||
                other.dndStartTime == dndStartTime) &&
            (identical(other.dndEndTime, dndEndTime) ||
                other.dndEndTime == dndEndTime) &&
            (identical(other.enableWearableSync, enableWearableSync) ||
                other.enableWearableSync == enableWearableSync) &&
            (identical(other.enableCloudSync, enableCloudSync) ||
                other.enableCloudSync == enableCloudSync) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        age,
        email,
        timezone,
        hasPartner,
        babyDob,
        multipleBirth,
        numberOfBabies,
        deliveryType,
        painLevel,
        sleepQuality,
        const DeepCollectionEquality().hash(_preExistingConditions),
        employmentStatus,
        livingSetup,
        const DeepCollectionEquality().hash(_emotionalGoals),
        const DeepCollectionEquality().hash(_recoveryGoals),
        notificationTone,
        preferredContentFormat,
        dndStartTime,
        dndEndTime,
        enableWearableSync,
        enableCloudSync,
        createdAt,
        updatedAt
      ]);

  /// Create a copy of OnboardingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingModelImplCopyWith<_$OnboardingModelImpl> get copyWith =>
      __$$OnboardingModelImplCopyWithImpl<_$OnboardingModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingModelImplToJson(
      this,
    );
  }
}

abstract class _OnboardingModel implements OnboardingModel {
  const factory _OnboardingModel(
          {@HiveField(0) required final String id,
          @HiveField(1) required final String name,
          @HiveField(2) required final int age,
          @HiveField(3) required final String email,
          @HiveField(4) final String timezone,
          @HiveField(5) required final bool hasPartner,
          @HiveField(6) required final DateTime babyDob,
          @HiveField(7) required final bool multipleBirth,
          @HiveField(8) required final int numberOfBabies,
          @HiveField(9) required final String deliveryType,
          @HiveField(10) required final String painLevel,
          @HiveField(11) required final String sleepQuality,
          @HiveField(12) required final List<String> preExistingConditions,
          @HiveField(13) required final String employmentStatus,
          @HiveField(14) required final String livingSetup,
          @HiveField(15) required final List<String> emotionalGoals,
          @HiveField(16) required final List<String> recoveryGoals,
          @HiveField(17) required final String notificationTone,
          @HiveField(18) required final String preferredContentFormat,
          @HiveField(19) required final String dndStartTime,
          @HiveField(20) required final String dndEndTime,
          @HiveField(21) required final bool enableWearableSync,
          @HiveField(22) required final bool enableCloudSync,
          @HiveField(23) required final DateTime createdAt,
          @HiveField(24) required final DateTime updatedAt}) =
      _$OnboardingModelImpl;

  factory _OnboardingModel.fromJson(Map<String, dynamic> json) =
      _$OnboardingModelImpl.fromJson;

  @override
  @HiveField(0)
  String get id;
  @override
  @HiveField(1)
  String get name;
  @override
  @HiveField(2)
  int get age;
  @override
  @HiveField(3)
  String get email;
  @override
  @HiveField(4)
  String get timezone;
  @override
  @HiveField(5)
  bool get hasPartner;
  @override
  @HiveField(6)
  DateTime get babyDob;
  @override
  @HiveField(7)
  bool get multipleBirth;
  @override
  @HiveField(8)
  int get numberOfBabies;
  @override
  @HiveField(9)
  String get deliveryType;
  @override
  @HiveField(10)
  String get painLevel;
  @override
  @HiveField(11)
  String get sleepQuality;
  @override
  @HiveField(12)
  List<String> get preExistingConditions;
  @override
  @HiveField(13)
  String get employmentStatus;
  @override
  @HiveField(14)
  String get livingSetup;
  @override
  @HiveField(15)
  List<String> get emotionalGoals;
  @override
  @HiveField(16)
  List<String> get recoveryGoals;
  @override
  @HiveField(17)
  String get notificationTone;
  @override
  @HiveField(18)
  String get preferredContentFormat;
  @override
  @HiveField(19)
  String get dndStartTime;
  @override
  @HiveField(20)
  String get dndEndTime;
  @override
  @HiveField(21)
  bool get enableWearableSync;
  @override
  @HiveField(22)
  bool get enableCloudSync;
  @override
  @HiveField(23)
  DateTime get createdAt;
  @override
  @HiveField(24)
  DateTime get updatedAt;

  /// Create a copy of OnboardingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnboardingModelImplCopyWith<_$OnboardingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
