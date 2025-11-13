// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MealEntry _$MealEntryFromJson(Map<String, dynamic> json) {
  return _MealEntry.fromJson(json);
}

/// @nodoc
mixin _$MealEntry {
  String get id => throw _privateConstructorUsedError;
  DateTime get consumedAt => throw _privateConstructorUsedError;
  List<MealPortion> get portions => throw _privateConstructorUsedError;
  MealGoal get goal => throw _privateConstructorUsedError;
  bool get isEditable => throw _privateConstructorUsedError;

  /// Serializes this MealEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealEntryCopyWith<MealEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealEntryCopyWith<$Res> {
  factory $MealEntryCopyWith(MealEntry value, $Res Function(MealEntry) then) =
      _$MealEntryCopyWithImpl<$Res, MealEntry>;
  @useResult
  $Res call({
    String id,
    DateTime consumedAt,
    List<MealPortion> portions,
    MealGoal goal,
    bool isEditable,
  });

  $MealGoalCopyWith<$Res> get goal;
}

/// @nodoc
class _$MealEntryCopyWithImpl<$Res, $Val extends MealEntry>
    implements $MealEntryCopyWith<$Res> {
  _$MealEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? consumedAt = null,
    Object? portions = null,
    Object? goal = null,
    Object? isEditable = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            consumedAt: null == consumedAt
                ? _value.consumedAt
                : consumedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            portions: null == portions
                ? _value.portions
                : portions // ignore: cast_nullable_to_non_nullable
                      as List<MealPortion>,
            goal: null == goal
                ? _value.goal
                : goal // ignore: cast_nullable_to_non_nullable
                      as MealGoal,
            isEditable: null == isEditable
                ? _value.isEditable
                : isEditable // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of MealEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MealGoalCopyWith<$Res> get goal {
    return $MealGoalCopyWith<$Res>(_value.goal, (value) {
      return _then(_value.copyWith(goal: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MealEntryImplCopyWith<$Res>
    implements $MealEntryCopyWith<$Res> {
  factory _$$MealEntryImplCopyWith(
    _$MealEntryImpl value,
    $Res Function(_$MealEntryImpl) then,
  ) = __$$MealEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime consumedAt,
    List<MealPortion> portions,
    MealGoal goal,
    bool isEditable,
  });

  @override
  $MealGoalCopyWith<$Res> get goal;
}

/// @nodoc
class __$$MealEntryImplCopyWithImpl<$Res>
    extends _$MealEntryCopyWithImpl<$Res, _$MealEntryImpl>
    implements _$$MealEntryImplCopyWith<$Res> {
  __$$MealEntryImplCopyWithImpl(
    _$MealEntryImpl _value,
    $Res Function(_$MealEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MealEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? consumedAt = null,
    Object? portions = null,
    Object? goal = null,
    Object? isEditable = null,
  }) {
    return _then(
      _$MealEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        consumedAt: null == consumedAt
            ? _value.consumedAt
            : consumedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        portions: null == portions
            ? _value._portions
            : portions // ignore: cast_nullable_to_non_nullable
                  as List<MealPortion>,
        goal: null == goal
            ? _value.goal
            : goal // ignore: cast_nullable_to_non_nullable
                  as MealGoal,
        isEditable: null == isEditable
            ? _value.isEditable
            : isEditable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MealEntryImpl implements _MealEntry {
  const _$MealEntryImpl({
    required this.id,
    required this.consumedAt,
    required final List<MealPortion> portions,
    required this.goal,
    this.isEditable = false,
  }) : _portions = portions;

  factory _$MealEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealEntryImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime consumedAt;
  final List<MealPortion> _portions;
  @override
  List<MealPortion> get portions {
    if (_portions is EqualUnmodifiableListView) return _portions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_portions);
  }

  @override
  final MealGoal goal;
  @override
  @JsonKey()
  final bool isEditable;

  @override
  String toString() {
    return 'MealEntry(id: $id, consumedAt: $consumedAt, portions: $portions, goal: $goal, isEditable: $isEditable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.consumedAt, consumedAt) ||
                other.consumedAt == consumedAt) &&
            const DeepCollectionEquality().equals(other._portions, _portions) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.isEditable, isEditable) ||
                other.isEditable == isEditable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    consumedAt,
    const DeepCollectionEquality().hash(_portions),
    goal,
    isEditable,
  );

  /// Create a copy of MealEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealEntryImplCopyWith<_$MealEntryImpl> get copyWith =>
      __$$MealEntryImplCopyWithImpl<_$MealEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealEntryImplToJson(this);
  }
}

abstract class _MealEntry implements MealEntry {
  const factory _MealEntry({
    required final String id,
    required final DateTime consumedAt,
    required final List<MealPortion> portions,
    required final MealGoal goal,
    final bool isEditable,
  }) = _$MealEntryImpl;

  factory _MealEntry.fromJson(Map<String, dynamic> json) =
      _$MealEntryImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get consumedAt;
  @override
  List<MealPortion> get portions;
  @override
  MealGoal get goal;
  @override
  bool get isEditable;

  /// Create a copy of MealEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealEntryImplCopyWith<_$MealEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MealPortion _$MealPortionFromJson(Map<String, dynamic> json) {
  return _MealPortion.fromJson(json);
}

/// @nodoc
mixin _$MealPortion {
  String get id => throw _privateConstructorUsedError;
  FoodItem get food => throw _privateConstructorUsedError;
  double get grams => throw _privateConstructorUsedError;
  PortionEstimate? get estimate => throw _privateConstructorUsedError;

  /// Serializes this MealPortion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealPortion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealPortionCopyWith<MealPortion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealPortionCopyWith<$Res> {
  factory $MealPortionCopyWith(
    MealPortion value,
    $Res Function(MealPortion) then,
  ) = _$MealPortionCopyWithImpl<$Res, MealPortion>;
  @useResult
  $Res call({
    String id,
    FoodItem food,
    double grams,
    PortionEstimate? estimate,
  });

  $FoodItemCopyWith<$Res> get food;
  $PortionEstimateCopyWith<$Res>? get estimate;
}

/// @nodoc
class _$MealPortionCopyWithImpl<$Res, $Val extends MealPortion>
    implements $MealPortionCopyWith<$Res> {
  _$MealPortionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealPortion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? food = null,
    Object? grams = null,
    Object? estimate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            food: null == food
                ? _value.food
                : food // ignore: cast_nullable_to_non_nullable
                      as FoodItem,
            grams: null == grams
                ? _value.grams
                : grams // ignore: cast_nullable_to_non_nullable
                      as double,
            estimate: freezed == estimate
                ? _value.estimate
                : estimate // ignore: cast_nullable_to_non_nullable
                      as PortionEstimate?,
          )
          as $Val,
    );
  }

  /// Create a copy of MealPortion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodItemCopyWith<$Res> get food {
    return $FoodItemCopyWith<$Res>(_value.food, (value) {
      return _then(_value.copyWith(food: value) as $Val);
    });
  }

  /// Create a copy of MealPortion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PortionEstimateCopyWith<$Res>? get estimate {
    if (_value.estimate == null) {
      return null;
    }

    return $PortionEstimateCopyWith<$Res>(_value.estimate!, (value) {
      return _then(_value.copyWith(estimate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MealPortionImplCopyWith<$Res>
    implements $MealPortionCopyWith<$Res> {
  factory _$$MealPortionImplCopyWith(
    _$MealPortionImpl value,
    $Res Function(_$MealPortionImpl) then,
  ) = __$$MealPortionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    FoodItem food,
    double grams,
    PortionEstimate? estimate,
  });

  @override
  $FoodItemCopyWith<$Res> get food;
  @override
  $PortionEstimateCopyWith<$Res>? get estimate;
}

/// @nodoc
class __$$MealPortionImplCopyWithImpl<$Res>
    extends _$MealPortionCopyWithImpl<$Res, _$MealPortionImpl>
    implements _$$MealPortionImplCopyWith<$Res> {
  __$$MealPortionImplCopyWithImpl(
    _$MealPortionImpl _value,
    $Res Function(_$MealPortionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MealPortion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? food = null,
    Object? grams = null,
    Object? estimate = freezed,
  }) {
    return _then(
      _$MealPortionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        food: null == food
            ? _value.food
            : food // ignore: cast_nullable_to_non_nullable
                  as FoodItem,
        grams: null == grams
            ? _value.grams
            : grams // ignore: cast_nullable_to_non_nullable
                  as double,
        estimate: freezed == estimate
            ? _value.estimate
            : estimate // ignore: cast_nullable_to_non_nullable
                  as PortionEstimate?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MealPortionImpl implements _MealPortion {
  const _$MealPortionImpl({
    required this.id,
    required this.food,
    required this.grams,
    this.estimate,
  });

  factory _$MealPortionImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealPortionImplFromJson(json);

  @override
  final String id;
  @override
  final FoodItem food;
  @override
  final double grams;
  @override
  final PortionEstimate? estimate;

  @override
  String toString() {
    return 'MealPortion(id: $id, food: $food, grams: $grams, estimate: $estimate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealPortionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.food, food) || other.food == food) &&
            (identical(other.grams, grams) || other.grams == grams) &&
            (identical(other.estimate, estimate) ||
                other.estimate == estimate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, food, grams, estimate);

  /// Create a copy of MealPortion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealPortionImplCopyWith<_$MealPortionImpl> get copyWith =>
      __$$MealPortionImplCopyWithImpl<_$MealPortionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealPortionImplToJson(this);
  }
}

abstract class _MealPortion implements MealPortion {
  const factory _MealPortion({
    required final String id,
    required final FoodItem food,
    required final double grams,
    final PortionEstimate? estimate,
  }) = _$MealPortionImpl;

  factory _MealPortion.fromJson(Map<String, dynamic> json) =
      _$MealPortionImpl.fromJson;

  @override
  String get id;
  @override
  FoodItem get food;
  @override
  double get grams;
  @override
  PortionEstimate? get estimate;

  /// Create a copy of MealPortion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealPortionImplCopyWith<_$MealPortionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MealGoal _$MealGoalFromJson(Map<String, dynamic> json) {
  return _MealGoal.fromJson(json);
}

/// @nodoc
mixin _$MealGoal {
  double get calories => throw _privateConstructorUsedError;
  double get protein => throw _privateConstructorUsedError;
  double get carbs => throw _privateConstructorUsedError;
  double get fats => throw _privateConstructorUsedError;

  /// Serializes this MealGoal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealGoal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealGoalCopyWith<MealGoal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealGoalCopyWith<$Res> {
  factory $MealGoalCopyWith(MealGoal value, $Res Function(MealGoal) then) =
      _$MealGoalCopyWithImpl<$Res, MealGoal>;
  @useResult
  $Res call({double calories, double protein, double carbs, double fats});
}

/// @nodoc
class _$MealGoalCopyWithImpl<$Res, $Val extends MealGoal>
    implements $MealGoalCopyWith<$Res> {
  _$MealGoalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealGoal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? calories = null,
    Object? protein = null,
    Object? carbs = null,
    Object? fats = null,
  }) {
    return _then(
      _value.copyWith(
            calories: null == calories
                ? _value.calories
                : calories // ignore: cast_nullable_to_non_nullable
                      as double,
            protein: null == protein
                ? _value.protein
                : protein // ignore: cast_nullable_to_non_nullable
                      as double,
            carbs: null == carbs
                ? _value.carbs
                : carbs // ignore: cast_nullable_to_non_nullable
                      as double,
            fats: null == fats
                ? _value.fats
                : fats // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MealGoalImplCopyWith<$Res>
    implements $MealGoalCopyWith<$Res> {
  factory _$$MealGoalImplCopyWith(
    _$MealGoalImpl value,
    $Res Function(_$MealGoalImpl) then,
  ) = __$$MealGoalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double calories, double protein, double carbs, double fats});
}

/// @nodoc
class __$$MealGoalImplCopyWithImpl<$Res>
    extends _$MealGoalCopyWithImpl<$Res, _$MealGoalImpl>
    implements _$$MealGoalImplCopyWith<$Res> {
  __$$MealGoalImplCopyWithImpl(
    _$MealGoalImpl _value,
    $Res Function(_$MealGoalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MealGoal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? calories = null,
    Object? protein = null,
    Object? carbs = null,
    Object? fats = null,
  }) {
    return _then(
      _$MealGoalImpl(
        calories: null == calories
            ? _value.calories
            : calories // ignore: cast_nullable_to_non_nullable
                  as double,
        protein: null == protein
            ? _value.protein
            : protein // ignore: cast_nullable_to_non_nullable
                  as double,
        carbs: null == carbs
            ? _value.carbs
            : carbs // ignore: cast_nullable_to_non_nullable
                  as double,
        fats: null == fats
            ? _value.fats
            : fats // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MealGoalImpl implements _MealGoal {
  const _$MealGoalImpl({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
  });

  factory _$MealGoalImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealGoalImplFromJson(json);

  @override
  final double calories;
  @override
  final double protein;
  @override
  final double carbs;
  @override
  final double fats;

  @override
  String toString() {
    return 'MealGoal(calories: $calories, protein: $protein, carbs: $carbs, fats: $fats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealGoalImpl &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.carbs, carbs) || other.carbs == carbs) &&
            (identical(other.fats, fats) || other.fats == fats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, calories, protein, carbs, fats);

  /// Create a copy of MealGoal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealGoalImplCopyWith<_$MealGoalImpl> get copyWith =>
      __$$MealGoalImplCopyWithImpl<_$MealGoalImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealGoalImplToJson(this);
  }
}

abstract class _MealGoal implements MealGoal {
  const factory _MealGoal({
    required final double calories,
    required final double protein,
    required final double carbs,
    required final double fats,
  }) = _$MealGoalImpl;

  factory _MealGoal.fromJson(Map<String, dynamic> json) =
      _$MealGoalImpl.fromJson;

  @override
  double get calories;
  @override
  double get protein;
  @override
  double get carbs;
  @override
  double get fats;

  /// Create a copy of MealGoal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealGoalImplCopyWith<_$MealGoalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
