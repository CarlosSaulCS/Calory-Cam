// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_detection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FoodDetection _$FoodDetectionFromJson(Map<String, dynamic> json) {
  return _FoodDetection.fromJson(json);
}

/// @nodoc
mixin _$FoodDetection {
  String get id => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  PortionEstimate get portion => throw _privateConstructorUsedError;
  NutritionFacts? get nutrition => throw _privateConstructorUsedError;
  BoundingBox? get boundingBox => throw _privateConstructorUsedError;

  /// Serializes this FoodDetection to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodDetectionCopyWith<FoodDetection> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodDetectionCopyWith<$Res> {
  factory $FoodDetectionCopyWith(
    FoodDetection value,
    $Res Function(FoodDetection) then,
  ) = _$FoodDetectionCopyWithImpl<$Res, FoodDetection>;
  @useResult
  $Res call({
    String id,
    String label,
    double confidence,
    PortionEstimate portion,
    NutritionFacts? nutrition,
    BoundingBox? boundingBox,
  });

  $PortionEstimateCopyWith<$Res> get portion;
  $NutritionFactsCopyWith<$Res>? get nutrition;
  $BoundingBoxCopyWith<$Res>? get boundingBox;
}

/// @nodoc
class _$FoodDetectionCopyWithImpl<$Res, $Val extends FoodDetection>
    implements $FoodDetectionCopyWith<$Res> {
  _$FoodDetectionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? confidence = null,
    Object? portion = null,
    Object? nutrition = freezed,
    Object? boundingBox = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
            portion: null == portion
                ? _value.portion
                : portion // ignore: cast_nullable_to_non_nullable
                      as PortionEstimate,
            nutrition: freezed == nutrition
                ? _value.nutrition
                : nutrition // ignore: cast_nullable_to_non_nullable
                      as NutritionFacts?,
            boundingBox: freezed == boundingBox
                ? _value.boundingBox
                : boundingBox // ignore: cast_nullable_to_non_nullable
                      as BoundingBox?,
          )
          as $Val,
    );
  }

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PortionEstimateCopyWith<$Res> get portion {
    return $PortionEstimateCopyWith<$Res>(_value.portion, (value) {
      return _then(_value.copyWith(portion: value) as $Val);
    });
  }

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NutritionFactsCopyWith<$Res>? get nutrition {
    if (_value.nutrition == null) {
      return null;
    }

    return $NutritionFactsCopyWith<$Res>(_value.nutrition!, (value) {
      return _then(_value.copyWith(nutrition: value) as $Val);
    });
  }

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BoundingBoxCopyWith<$Res>? get boundingBox {
    if (_value.boundingBox == null) {
      return null;
    }

    return $BoundingBoxCopyWith<$Res>(_value.boundingBox!, (value) {
      return _then(_value.copyWith(boundingBox: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FoodDetectionImplCopyWith<$Res>
    implements $FoodDetectionCopyWith<$Res> {
  factory _$$FoodDetectionImplCopyWith(
    _$FoodDetectionImpl value,
    $Res Function(_$FoodDetectionImpl) then,
  ) = __$$FoodDetectionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String label,
    double confidence,
    PortionEstimate portion,
    NutritionFacts? nutrition,
    BoundingBox? boundingBox,
  });

  @override
  $PortionEstimateCopyWith<$Res> get portion;
  @override
  $NutritionFactsCopyWith<$Res>? get nutrition;
  @override
  $BoundingBoxCopyWith<$Res>? get boundingBox;
}

/// @nodoc
class __$$FoodDetectionImplCopyWithImpl<$Res>
    extends _$FoodDetectionCopyWithImpl<$Res, _$FoodDetectionImpl>
    implements _$$FoodDetectionImplCopyWith<$Res> {
  __$$FoodDetectionImplCopyWithImpl(
    _$FoodDetectionImpl _value,
    $Res Function(_$FoodDetectionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? confidence = null,
    Object? portion = null,
    Object? nutrition = freezed,
    Object? boundingBox = freezed,
  }) {
    return _then(
      _$FoodDetectionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        portion: null == portion
            ? _value.portion
            : portion // ignore: cast_nullable_to_non_nullable
                  as PortionEstimate,
        nutrition: freezed == nutrition
            ? _value.nutrition
            : nutrition // ignore: cast_nullable_to_non_nullable
                  as NutritionFacts?,
        boundingBox: freezed == boundingBox
            ? _value.boundingBox
            : boundingBox // ignore: cast_nullable_to_non_nullable
                  as BoundingBox?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodDetectionImpl implements _FoodDetection {
  const _$FoodDetectionImpl({
    required this.id,
    required this.label,
    required this.confidence,
    required this.portion,
    this.nutrition,
    this.boundingBox,
  });

  factory _$FoodDetectionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodDetectionImplFromJson(json);

  @override
  final String id;
  @override
  final String label;
  @override
  final double confidence;
  @override
  final PortionEstimate portion;
  @override
  final NutritionFacts? nutrition;
  @override
  final BoundingBox? boundingBox;

  @override
  String toString() {
    return 'FoodDetection(id: $id, label: $label, confidence: $confidence, portion: $portion, nutrition: $nutrition, boundingBox: $boundingBox)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodDetectionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.portion, portion) || other.portion == portion) &&
            (identical(other.nutrition, nutrition) ||
                other.nutrition == nutrition) &&
            (identical(other.boundingBox, boundingBox) ||
                other.boundingBox == boundingBox));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    label,
    confidence,
    portion,
    nutrition,
    boundingBox,
  );

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodDetectionImplCopyWith<_$FoodDetectionImpl> get copyWith =>
      __$$FoodDetectionImplCopyWithImpl<_$FoodDetectionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodDetectionImplToJson(this);
  }
}

abstract class _FoodDetection implements FoodDetection {
  const factory _FoodDetection({
    required final String id,
    required final String label,
    required final double confidence,
    required final PortionEstimate portion,
    final NutritionFacts? nutrition,
    final BoundingBox? boundingBox,
  }) = _$FoodDetectionImpl;

  factory _FoodDetection.fromJson(Map<String, dynamic> json) =
      _$FoodDetectionImpl.fromJson;

  @override
  String get id;
  @override
  String get label;
  @override
  double get confidence;
  @override
  PortionEstimate get portion;
  @override
  NutritionFacts? get nutrition;
  @override
  BoundingBox? get boundingBox;

  /// Create a copy of FoodDetection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodDetectionImplCopyWith<_$FoodDetectionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PortionEstimate _$PortionEstimateFromJson(Map<String, dynamic> json) {
  return _PortionEstimate.fromJson(json);
}

/// @nodoc
mixin _$PortionEstimate {
  double get grams => throw _privateConstructorUsedError;
  ConfidenceInterval? get interval => throw _privateConstructorUsedError;
  String? get reference => throw _privateConstructorUsedError;

  /// Serializes this PortionEstimate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PortionEstimate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PortionEstimateCopyWith<PortionEstimate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PortionEstimateCopyWith<$Res> {
  factory $PortionEstimateCopyWith(
    PortionEstimate value,
    $Res Function(PortionEstimate) then,
  ) = _$PortionEstimateCopyWithImpl<$Res, PortionEstimate>;
  @useResult
  $Res call({double grams, ConfidenceInterval? interval, String? reference});

  $ConfidenceIntervalCopyWith<$Res>? get interval;
}

/// @nodoc
class _$PortionEstimateCopyWithImpl<$Res, $Val extends PortionEstimate>
    implements $PortionEstimateCopyWith<$Res> {
  _$PortionEstimateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PortionEstimate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? grams = null,
    Object? interval = freezed,
    Object? reference = freezed,
  }) {
    return _then(
      _value.copyWith(
            grams: null == grams
                ? _value.grams
                : grams // ignore: cast_nullable_to_non_nullable
                      as double,
            interval: freezed == interval
                ? _value.interval
                : interval // ignore: cast_nullable_to_non_nullable
                      as ConfidenceInterval?,
            reference: freezed == reference
                ? _value.reference
                : reference // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PortionEstimate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ConfidenceIntervalCopyWith<$Res>? get interval {
    if (_value.interval == null) {
      return null;
    }

    return $ConfidenceIntervalCopyWith<$Res>(_value.interval!, (value) {
      return _then(_value.copyWith(interval: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PortionEstimateImplCopyWith<$Res>
    implements $PortionEstimateCopyWith<$Res> {
  factory _$$PortionEstimateImplCopyWith(
    _$PortionEstimateImpl value,
    $Res Function(_$PortionEstimateImpl) then,
  ) = __$$PortionEstimateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double grams, ConfidenceInterval? interval, String? reference});

  @override
  $ConfidenceIntervalCopyWith<$Res>? get interval;
}

/// @nodoc
class __$$PortionEstimateImplCopyWithImpl<$Res>
    extends _$PortionEstimateCopyWithImpl<$Res, _$PortionEstimateImpl>
    implements _$$PortionEstimateImplCopyWith<$Res> {
  __$$PortionEstimateImplCopyWithImpl(
    _$PortionEstimateImpl _value,
    $Res Function(_$PortionEstimateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PortionEstimate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? grams = null,
    Object? interval = freezed,
    Object? reference = freezed,
  }) {
    return _then(
      _$PortionEstimateImpl(
        grams: null == grams
            ? _value.grams
            : grams // ignore: cast_nullable_to_non_nullable
                  as double,
        interval: freezed == interval
            ? _value.interval
            : interval // ignore: cast_nullable_to_non_nullable
                  as ConfidenceInterval?,
        reference: freezed == reference
            ? _value.reference
            : reference // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PortionEstimateImpl implements _PortionEstimate {
  const _$PortionEstimateImpl({
    required this.grams,
    this.interval,
    this.reference,
  });

  factory _$PortionEstimateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PortionEstimateImplFromJson(json);

  @override
  final double grams;
  @override
  final ConfidenceInterval? interval;
  @override
  final String? reference;

  @override
  String toString() {
    return 'PortionEstimate(grams: $grams, interval: $interval, reference: $reference)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PortionEstimateImpl &&
            (identical(other.grams, grams) || other.grams == grams) &&
            (identical(other.interval, interval) ||
                other.interval == interval) &&
            (identical(other.reference, reference) ||
                other.reference == reference));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, grams, interval, reference);

  /// Create a copy of PortionEstimate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PortionEstimateImplCopyWith<_$PortionEstimateImpl> get copyWith =>
      __$$PortionEstimateImplCopyWithImpl<_$PortionEstimateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PortionEstimateImplToJson(this);
  }
}

abstract class _PortionEstimate implements PortionEstimate {
  const factory _PortionEstimate({
    required final double grams,
    final ConfidenceInterval? interval,
    final String? reference,
  }) = _$PortionEstimateImpl;

  factory _PortionEstimate.fromJson(Map<String, dynamic> json) =
      _$PortionEstimateImpl.fromJson;

  @override
  double get grams;
  @override
  ConfidenceInterval? get interval;
  @override
  String? get reference;

  /// Create a copy of PortionEstimate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PortionEstimateImplCopyWith<_$PortionEstimateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConfidenceInterval _$ConfidenceIntervalFromJson(Map<String, dynamic> json) {
  return _ConfidenceInterval.fromJson(json);
}

/// @nodoc
mixin _$ConfidenceInterval {
  double get lower => throw _privateConstructorUsedError;
  double get upper => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;

  /// Serializes this ConfidenceInterval to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConfidenceInterval
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConfidenceIntervalCopyWith<ConfidenceInterval> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConfidenceIntervalCopyWith<$Res> {
  factory $ConfidenceIntervalCopyWith(
    ConfidenceInterval value,
    $Res Function(ConfidenceInterval) then,
  ) = _$ConfidenceIntervalCopyWithImpl<$Res, ConfidenceInterval>;
  @useResult
  $Res call({double lower, double upper, double confidence});
}

/// @nodoc
class _$ConfidenceIntervalCopyWithImpl<$Res, $Val extends ConfidenceInterval>
    implements $ConfidenceIntervalCopyWith<$Res> {
  _$ConfidenceIntervalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConfidenceInterval
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lower = null,
    Object? upper = null,
    Object? confidence = null,
  }) {
    return _then(
      _value.copyWith(
            lower: null == lower
                ? _value.lower
                : lower // ignore: cast_nullable_to_non_nullable
                      as double,
            upper: null == upper
                ? _value.upper
                : upper // ignore: cast_nullable_to_non_nullable
                      as double,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConfidenceIntervalImplCopyWith<$Res>
    implements $ConfidenceIntervalCopyWith<$Res> {
  factory _$$ConfidenceIntervalImplCopyWith(
    _$ConfidenceIntervalImpl value,
    $Res Function(_$ConfidenceIntervalImpl) then,
  ) = __$$ConfidenceIntervalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double lower, double upper, double confidence});
}

/// @nodoc
class __$$ConfidenceIntervalImplCopyWithImpl<$Res>
    extends _$ConfidenceIntervalCopyWithImpl<$Res, _$ConfidenceIntervalImpl>
    implements _$$ConfidenceIntervalImplCopyWith<$Res> {
  __$$ConfidenceIntervalImplCopyWithImpl(
    _$ConfidenceIntervalImpl _value,
    $Res Function(_$ConfidenceIntervalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConfidenceInterval
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lower = null,
    Object? upper = null,
    Object? confidence = null,
  }) {
    return _then(
      _$ConfidenceIntervalImpl(
        lower: null == lower
            ? _value.lower
            : lower // ignore: cast_nullable_to_non_nullable
                  as double,
        upper: null == upper
            ? _value.upper
            : upper // ignore: cast_nullable_to_non_nullable
                  as double,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConfidenceIntervalImpl implements _ConfidenceInterval {
  const _$ConfidenceIntervalImpl({
    required this.lower,
    required this.upper,
    required this.confidence,
  });

  factory _$ConfidenceIntervalImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConfidenceIntervalImplFromJson(json);

  @override
  final double lower;
  @override
  final double upper;
  @override
  final double confidence;

  @override
  String toString() {
    return 'ConfidenceInterval(lower: $lower, upper: $upper, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConfidenceIntervalImpl &&
            (identical(other.lower, lower) || other.lower == lower) &&
            (identical(other.upper, upper) || other.upper == upper) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lower, upper, confidence);

  /// Create a copy of ConfidenceInterval
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConfidenceIntervalImplCopyWith<_$ConfidenceIntervalImpl> get copyWith =>
      __$$ConfidenceIntervalImplCopyWithImpl<_$ConfidenceIntervalImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConfidenceIntervalImplToJson(this);
  }
}

abstract class _ConfidenceInterval implements ConfidenceInterval {
  const factory _ConfidenceInterval({
    required final double lower,
    required final double upper,
    required final double confidence,
  }) = _$ConfidenceIntervalImpl;

  factory _ConfidenceInterval.fromJson(Map<String, dynamic> json) =
      _$ConfidenceIntervalImpl.fromJson;

  @override
  double get lower;
  @override
  double get upper;
  @override
  double get confidence;

  /// Create a copy of ConfidenceInterval
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConfidenceIntervalImplCopyWith<_$ConfidenceIntervalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BoundingBox _$BoundingBoxFromJson(Map<String, dynamic> json) {
  return _BoundingBox.fromJson(json);
}

/// @nodoc
mixin _$BoundingBox {
  double get left => throw _privateConstructorUsedError;
  double get top => throw _privateConstructorUsedError;
  double get width => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;

  /// Serializes this BoundingBox to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BoundingBoxCopyWith<BoundingBox> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BoundingBoxCopyWith<$Res> {
  factory $BoundingBoxCopyWith(
    BoundingBox value,
    $Res Function(BoundingBox) then,
  ) = _$BoundingBoxCopyWithImpl<$Res, BoundingBox>;
  @useResult
  $Res call({double left, double top, double width, double height});
}

/// @nodoc
class _$BoundingBoxCopyWithImpl<$Res, $Val extends BoundingBox>
    implements $BoundingBoxCopyWith<$Res> {
  _$BoundingBoxCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? left = null,
    Object? top = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(
      _value.copyWith(
            left: null == left
                ? _value.left
                : left // ignore: cast_nullable_to_non_nullable
                      as double,
            top: null == top
                ? _value.top
                : top // ignore: cast_nullable_to_non_nullable
                      as double,
            width: null == width
                ? _value.width
                : width // ignore: cast_nullable_to_non_nullable
                      as double,
            height: null == height
                ? _value.height
                : height // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BoundingBoxImplCopyWith<$Res>
    implements $BoundingBoxCopyWith<$Res> {
  factory _$$BoundingBoxImplCopyWith(
    _$BoundingBoxImpl value,
    $Res Function(_$BoundingBoxImpl) then,
  ) = __$$BoundingBoxImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double left, double top, double width, double height});
}

/// @nodoc
class __$$BoundingBoxImplCopyWithImpl<$Res>
    extends _$BoundingBoxCopyWithImpl<$Res, _$BoundingBoxImpl>
    implements _$$BoundingBoxImplCopyWith<$Res> {
  __$$BoundingBoxImplCopyWithImpl(
    _$BoundingBoxImpl _value,
    $Res Function(_$BoundingBoxImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? left = null,
    Object? top = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(
      _$BoundingBoxImpl(
        left: null == left
            ? _value.left
            : left // ignore: cast_nullable_to_non_nullable
                  as double,
        top: null == top
            ? _value.top
            : top // ignore: cast_nullable_to_non_nullable
                  as double,
        width: null == width
            ? _value.width
            : width // ignore: cast_nullable_to_non_nullable
                  as double,
        height: null == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BoundingBoxImpl implements _BoundingBox {
  const _$BoundingBoxImpl({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  factory _$BoundingBoxImpl.fromJson(Map<String, dynamic> json) =>
      _$$BoundingBoxImplFromJson(json);

  @override
  final double left;
  @override
  final double top;
  @override
  final double width;
  @override
  final double height;

  @override
  String toString() {
    return 'BoundingBox(left: $left, top: $top, width: $width, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BoundingBoxImpl &&
            (identical(other.left, left) || other.left == left) &&
            (identical(other.top, top) || other.top == top) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, left, top, width, height);

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BoundingBoxImplCopyWith<_$BoundingBoxImpl> get copyWith =>
      __$$BoundingBoxImplCopyWithImpl<_$BoundingBoxImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BoundingBoxImplToJson(this);
  }
}

abstract class _BoundingBox implements BoundingBox {
  const factory _BoundingBox({
    required final double left,
    required final double top,
    required final double width,
    required final double height,
  }) = _$BoundingBoxImpl;

  factory _BoundingBox.fromJson(Map<String, dynamic> json) =
      _$BoundingBoxImpl.fromJson;

  @override
  double get left;
  @override
  double get top;
  @override
  double get width;
  @override
  double get height;

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BoundingBoxImplCopyWith<_$BoundingBoxImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
