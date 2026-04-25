// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recovery_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecoveryPlanModel _$RecoveryPlanModelFromJson(Map<String, dynamic> json) {
  return _RecoveryPlanModel.fromJson(json);
}

/// @nodoc
mixin _$RecoveryPlanModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  int get weeksPostpartum => throw _privateConstructorUsedError;
  String get currentPhase => throw _privateConstructorUsedError;
  List<String> get recommendedActivities => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this RecoveryPlanModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecoveryPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecoveryPlanModelCopyWith<RecoveryPlanModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecoveryPlanModelCopyWith<$Res> {
  factory $RecoveryPlanModelCopyWith(
          RecoveryPlanModel value, $Res Function(RecoveryPlanModel) then) =
      _$RecoveryPlanModelCopyWithImpl<$Res, RecoveryPlanModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      int weeksPostpartum,
      String currentPhase,
      List<String> recommendedActivities,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$RecoveryPlanModelCopyWithImpl<$Res, $Val extends RecoveryPlanModel>
    implements $RecoveryPlanModelCopyWith<$Res> {
  _$RecoveryPlanModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecoveryPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? weeksPostpartum = null,
    Object? currentPhase = null,
    Object? recommendedActivities = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      weeksPostpartum: null == weeksPostpartum
          ? _value.weeksPostpartum
          : weeksPostpartum // ignore: cast_nullable_to_non_nullable
              as int,
      currentPhase: null == currentPhase
          ? _value.currentPhase
          : currentPhase // ignore: cast_nullable_to_non_nullable
              as String,
      recommendedActivities: null == recommendedActivities
          ? _value.recommendedActivities
          : recommendedActivities // ignore: cast_nullable_to_non_nullable
              as List<String>,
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
abstract class _$$RecoveryPlanModelImplCopyWith<$Res>
    implements $RecoveryPlanModelCopyWith<$Res> {
  factory _$$RecoveryPlanModelImplCopyWith(_$RecoveryPlanModelImpl value,
          $Res Function(_$RecoveryPlanModelImpl) then) =
      __$$RecoveryPlanModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      int weeksPostpartum,
      String currentPhase,
      List<String> recommendedActivities,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$$RecoveryPlanModelImplCopyWithImpl<$Res>
    extends _$RecoveryPlanModelCopyWithImpl<$Res, _$RecoveryPlanModelImpl>
    implements _$$RecoveryPlanModelImplCopyWith<$Res> {
  __$$RecoveryPlanModelImplCopyWithImpl(_$RecoveryPlanModelImpl _value,
      $Res Function(_$RecoveryPlanModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RecoveryPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? weeksPostpartum = null,
    Object? currentPhase = null,
    Object? recommendedActivities = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$RecoveryPlanModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      weeksPostpartum: null == weeksPostpartum
          ? _value.weeksPostpartum
          : weeksPostpartum // ignore: cast_nullable_to_non_nullable
              as int,
      currentPhase: null == currentPhase
          ? _value.currentPhase
          : currentPhase // ignore: cast_nullable_to_non_nullable
              as String,
      recommendedActivities: null == recommendedActivities
          ? _value._recommendedActivities
          : recommendedActivities // ignore: cast_nullable_to_non_nullable
              as List<String>,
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
class _$RecoveryPlanModelImpl
    with DiagnosticableTreeMixin
    implements _RecoveryPlanModel {
  const _$RecoveryPlanModelImpl(
      {required this.id,
      required this.userId,
      required this.weeksPostpartum,
      required this.currentPhase,
      required final List<String> recommendedActivities,
      required this.createdAt,
      required this.updatedAt})
      : _recommendedActivities = recommendedActivities;

  factory _$RecoveryPlanModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecoveryPlanModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final int weeksPostpartum;
  @override
  final String currentPhase;
  final List<String> _recommendedActivities;
  @override
  List<String> get recommendedActivities {
    if (_recommendedActivities is EqualUnmodifiableListView)
      return _recommendedActivities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recommendedActivities);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RecoveryPlanModel(id: $id, userId: $userId, weeksPostpartum: $weeksPostpartum, currentPhase: $currentPhase, recommendedActivities: $recommendedActivities, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RecoveryPlanModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('userId', userId))
      ..add(DiagnosticsProperty('weeksPostpartum', weeksPostpartum))
      ..add(DiagnosticsProperty('currentPhase', currentPhase))
      ..add(DiagnosticsProperty('recommendedActivities', recommendedActivities))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecoveryPlanModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.weeksPostpartum, weeksPostpartum) ||
                other.weeksPostpartum == weeksPostpartum) &&
            (identical(other.currentPhase, currentPhase) ||
                other.currentPhase == currentPhase) &&
            const DeepCollectionEquality()
                .equals(other._recommendedActivities, _recommendedActivities) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      weeksPostpartum,
      currentPhase,
      const DeepCollectionEquality().hash(_recommendedActivities),
      createdAt,
      updatedAt);

  /// Create a copy of RecoveryPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecoveryPlanModelImplCopyWith<_$RecoveryPlanModelImpl> get copyWith =>
      __$$RecoveryPlanModelImplCopyWithImpl<_$RecoveryPlanModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecoveryPlanModelImplToJson(
      this,
    );
  }
}

abstract class _RecoveryPlanModel implements RecoveryPlanModel {
  const factory _RecoveryPlanModel(
      {required final String id,
      required final String userId,
      required final int weeksPostpartum,
      required final String currentPhase,
      required final List<String> recommendedActivities,
      required final DateTime createdAt,
      required final DateTime updatedAt}) = _$RecoveryPlanModelImpl;

  factory _RecoveryPlanModel.fromJson(Map<String, dynamic> json) =
      _$RecoveryPlanModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  int get weeksPostpartum;
  @override
  String get currentPhase;
  @override
  List<String> get recommendedActivities;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of RecoveryPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecoveryPlanModelImplCopyWith<_$RecoveryPlanModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecoveryActivityModel _$RecoveryActivityModelFromJson(
    Map<String, dynamic> json) {
  return _RecoveryActivityModel.fromJson(json);
}

/// @nodoc
mixin _$RecoveryActivityModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this RecoveryActivityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecoveryActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecoveryActivityModelCopyWith<RecoveryActivityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecoveryActivityModelCopyWith<$Res> {
  factory $RecoveryActivityModelCopyWith(RecoveryActivityModel value,
          $Res Function(RecoveryActivityModel) then) =
      _$RecoveryActivityModelCopyWithImpl<$Res, RecoveryActivityModel>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String category,
      int durationMinutes,
      bool isCompleted,
      DateTime? completedAt});
}

/// @nodoc
class _$RecoveryActivityModelCopyWithImpl<$Res,
        $Val extends RecoveryActivityModel>
    implements $RecoveryActivityModelCopyWith<$Res> {
  _$RecoveryActivityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecoveryActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? durationMinutes = null,
    Object? isCompleted = null,
    Object? completedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecoveryActivityModelImplCopyWith<$Res>
    implements $RecoveryActivityModelCopyWith<$Res> {
  factory _$$RecoveryActivityModelImplCopyWith(
          _$RecoveryActivityModelImpl value,
          $Res Function(_$RecoveryActivityModelImpl) then) =
      __$$RecoveryActivityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String category,
      int durationMinutes,
      bool isCompleted,
      DateTime? completedAt});
}

/// @nodoc
class __$$RecoveryActivityModelImplCopyWithImpl<$Res>
    extends _$RecoveryActivityModelCopyWithImpl<$Res,
        _$RecoveryActivityModelImpl>
    implements _$$RecoveryActivityModelImplCopyWith<$Res> {
  __$$RecoveryActivityModelImplCopyWithImpl(_$RecoveryActivityModelImpl _value,
      $Res Function(_$RecoveryActivityModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RecoveryActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? durationMinutes = null,
    Object? isCompleted = null,
    Object? completedAt = freezed,
  }) {
    return _then(_$RecoveryActivityModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecoveryActivityModelImpl
    with DiagnosticableTreeMixin
    implements _RecoveryActivityModel {
  const _$RecoveryActivityModelImpl(
      {required this.id,
      required this.title,
      required this.description,
      required this.category,
      required this.durationMinutes,
      required this.isCompleted,
      this.completedAt});

  factory _$RecoveryActivityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecoveryActivityModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String category;
  @override
  final int durationMinutes;
  @override
  final bool isCompleted;
  @override
  final DateTime? completedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RecoveryActivityModel(id: $id, title: $title, description: $description, category: $category, durationMinutes: $durationMinutes, isCompleted: $isCompleted, completedAt: $completedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RecoveryActivityModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('title', title))
      ..add(DiagnosticsProperty('description', description))
      ..add(DiagnosticsProperty('category', category))
      ..add(DiagnosticsProperty('durationMinutes', durationMinutes))
      ..add(DiagnosticsProperty('isCompleted', isCompleted))
      ..add(DiagnosticsProperty('completedAt', completedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecoveryActivityModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, description, category,
      durationMinutes, isCompleted, completedAt);

  /// Create a copy of RecoveryActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecoveryActivityModelImplCopyWith<_$RecoveryActivityModelImpl>
      get copyWith => __$$RecoveryActivityModelImplCopyWithImpl<
          _$RecoveryActivityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecoveryActivityModelImplToJson(
      this,
    );
  }
}

abstract class _RecoveryActivityModel implements RecoveryActivityModel {
  const factory _RecoveryActivityModel(
      {required final String id,
      required final String title,
      required final String description,
      required final String category,
      required final int durationMinutes,
      required final bool isCompleted,
      final DateTime? completedAt}) = _$RecoveryActivityModelImpl;

  factory _RecoveryActivityModel.fromJson(Map<String, dynamic> json) =
      _$RecoveryActivityModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get category;
  @override
  int get durationMinutes;
  @override
  bool get isCompleted;
  @override
  DateTime? get completedAt;

  /// Create a copy of RecoveryActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecoveryActivityModelImplCopyWith<_$RecoveryActivityModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
