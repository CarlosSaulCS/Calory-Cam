// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FoodItem _$FoodItemFromJson(Map<String, dynamic> json) {
  return _FoodItem.fromJson(json);
}

/// @nodoc
mixin _$FoodItem {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  NutritionFacts get nutrition => throw _privateConstructorUsedError;
  PortionReference get defaultPortion => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  Map<String, String> get synonyms => throw _privateConstructorUsedError;
  String? get brand => throw _privateConstructorUsedError;
  String? get origin => throw _privateConstructorUsedError;
  bool get isLatamSpecific => throw _privateConstructorUsedError;

  /// Serializes this FoodItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemCopyWith<FoodItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemCopyWith<$Res> {
  factory $FoodItemCopyWith(FoodItem value, $Res Function(FoodItem) then) =
      _$FoodItemCopyWithImpl<$Res, FoodItem>;
  @useResult
  $Res call({
    String id,
    String name,
    NutritionFacts nutrition,
    PortionReference defaultPortion,
    List<String> tags,
    Map<String, String> synonyms,
    String? brand,
    String? origin,
    bool isLatamSpecific,
  });

  $NutritionFactsCopyWith<$Res> get nutrition;
  $PortionReferenceCopyWith<$Res> get defaultPortion;
}

/// @nodoc
class _$FoodItemCopyWithImpl<$Res, $Val extends FoodItem>
    implements $FoodItemCopyWith<$Res> {
  _$FoodItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? nutrition = null,
    Object? defaultPortion = null,
    Object? tags = null,
    Object? synonyms = null,
    Object? brand = freezed,
    Object? origin = freezed,
    Object? isLatamSpecific = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            nutrition: null == nutrition
                ? _value.nutrition
                : nutrition // ignore: cast_nullable_to_non_nullable
                      as NutritionFacts,
            defaultPortion: null == defaultPortion
                ? _value.defaultPortion
                : defaultPortion // ignore: cast_nullable_to_non_nullable
                      as PortionReference,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            synonyms: null == synonyms
                ? _value.synonyms
                : synonyms // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>,
            brand: freezed == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String?,
            origin: freezed == origin
                ? _value.origin
                : origin // ignore: cast_nullable_to_non_nullable
                      as String?,
            isLatamSpecific: null == isLatamSpecific
                ? _value.isLatamSpecific
                : isLatamSpecific // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of FoodItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NutritionFactsCopyWith<$Res> get nutrition {
    return $NutritionFactsCopyWith<$Res>(_value.nutrition, (value) {
      return _then(_value.copyWith(nutrition: value) as $Val);
    });
  }

  /// Create a copy of FoodItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PortionReferenceCopyWith<$Res> get defaultPortion {
    return $PortionReferenceCopyWith<$Res>(_value.defaultPortion, (value) {
      return _then(_value.copyWith(defaultPortion: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FoodItemImplCopyWith<$Res>
    implements $FoodItemCopyWith<$Res> {
  factory _$$FoodItemImplCopyWith(
    _$FoodItemImpl value,
    $Res Function(_$FoodItemImpl) then,
  ) = __$$FoodItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    NutritionFacts nutrition,
    PortionReference defaultPortion,
    List<String> tags,
    Map<String, String> synonyms,
    String? brand,
    String? origin,
    bool isLatamSpecific,
  });

  @override
  $NutritionFactsCopyWith<$Res> get nutrition;
  @override
  $PortionReferenceCopyWith<$Res> get defaultPortion;
}

/// @nodoc
class __$$FoodItemImplCopyWithImpl<$Res>
    extends _$FoodItemCopyWithImpl<$Res, _$FoodItemImpl>
    implements _$$FoodItemImplCopyWith<$Res> {
  __$$FoodItemImplCopyWithImpl(
    _$FoodItemImpl _value,
    $Res Function(_$FoodItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? nutrition = null,
    Object? defaultPortion = null,
    Object? tags = null,
    Object? synonyms = null,
    Object? brand = freezed,
    Object? origin = freezed,
    Object? isLatamSpecific = null,
  }) {
    return _then(
      _$FoodItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        nutrition: null == nutrition
            ? _value.nutrition
            : nutrition // ignore: cast_nullable_to_non_nullable
                  as NutritionFacts,
        defaultPortion: null == defaultPortion
            ? _value.defaultPortion
            : defaultPortion // ignore: cast_nullable_to_non_nullable
                  as PortionReference,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        synonyms: null == synonyms
            ? _value._synonyms
            : synonyms // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
        brand: freezed == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String?,
        origin: freezed == origin
            ? _value.origin
            : origin // ignore: cast_nullable_to_non_nullable
                  as String?,
        isLatamSpecific: null == isLatamSpecific
            ? _value.isLatamSpecific
            : isLatamSpecific // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodItemImpl implements _FoodItem {
  const _$FoodItemImpl({
    required this.id,
    required this.name,
    required this.nutrition,
    required this.defaultPortion,
    final List<String> tags = const <String>[],
    final Map<String, String> synonyms = const <String, String>{},
    this.brand,
    this.origin,
    this.isLatamSpecific = false,
  }) : _tags = tags,
       _synonyms = synonyms;

  factory _$FoodItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final NutritionFacts nutrition;
  @override
  final PortionReference defaultPortion;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  final Map<String, String> _synonyms;
  @override
  @JsonKey()
  Map<String, String> get synonyms {
    if (_synonyms is EqualUnmodifiableMapView) return _synonyms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_synonyms);
  }

  @override
  final String? brand;
  @override
  final String? origin;
  @override
  @JsonKey()
  final bool isLatamSpecific;

  @override
  String toString() {
    return 'FoodItem(id: $id, name: $name, nutrition: $nutrition, defaultPortion: $defaultPortion, tags: $tags, synonyms: $synonyms, brand: $brand, origin: $origin, isLatamSpecific: $isLatamSpecific)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.nutrition, nutrition) ||
                other.nutrition == nutrition) &&
            (identical(other.defaultPortion, defaultPortion) ||
                other.defaultPortion == defaultPortion) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality().equals(other._synonyms, _synonyms) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.isLatamSpecific, isLatamSpecific) ||
                other.isLatamSpecific == isLatamSpecific));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    nutrition,
    defaultPortion,
    const DeepCollectionEquality().hash(_tags),
    const DeepCollectionEquality().hash(_synonyms),
    brand,
    origin,
    isLatamSpecific,
  );

  /// Create a copy of FoodItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemImplCopyWith<_$FoodItemImpl> get copyWith =>
      __$$FoodItemImplCopyWithImpl<_$FoodItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemImplToJson(this);
  }
}

abstract class _FoodItem implements FoodItem {
  const factory _FoodItem({
    required final String id,
    required final String name,
    required final NutritionFacts nutrition,
    required final PortionReference defaultPortion,
    final List<String> tags,
    final Map<String, String> synonyms,
    final String? brand,
    final String? origin,
    final bool isLatamSpecific,
  }) = _$FoodItemImpl;

  factory _FoodItem.fromJson(Map<String, dynamic> json) =
      _$FoodItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  NutritionFacts get nutrition;
  @override
  PortionReference get defaultPortion;
  @override
  List<String> get tags;
  @override
  Map<String, String> get synonyms;
  @override
  String? get brand;
  @override
  String? get origin;
  @override
  bool get isLatamSpecific;

  /// Create a copy of FoodItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemImplCopyWith<_$FoodItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NutritionFacts _$NutritionFactsFromJson(Map<String, dynamic> json) {
  return _NutritionFacts.fromJson(json);
}

/// @nodoc
mixin _$NutritionFacts {
  double get calories => throw _privateConstructorUsedError;
  double get protein => throw _privateConstructorUsedError;
  double get carbs => throw _privateConstructorUsedError;
  double get fats => throw _privateConstructorUsedError;
  double get fiber => throw _privateConstructorUsedError;
  double get sugar => throw _privateConstructorUsedError;
  double get sodium => throw _privateConstructorUsedError;

  /// Serializes this NutritionFacts to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NutritionFacts
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NutritionFactsCopyWith<NutritionFacts> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NutritionFactsCopyWith<$Res> {
  factory $NutritionFactsCopyWith(
    NutritionFacts value,
    $Res Function(NutritionFacts) then,
  ) = _$NutritionFactsCopyWithImpl<$Res, NutritionFacts>;
  @useResult
  $Res call({
    double calories,
    double protein,
    double carbs,
    double fats,
    double fiber,
    double sugar,
    double sodium,
  });
}

/// @nodoc
class _$NutritionFactsCopyWithImpl<$Res, $Val extends NutritionFacts>
    implements $NutritionFactsCopyWith<$Res> {
  _$NutritionFactsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NutritionFacts
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? calories = null,
    Object? protein = null,
    Object? carbs = null,
    Object? fats = null,
    Object? fiber = null,
    Object? sugar = null,
    Object? sodium = null,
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
            fiber: null == fiber
                ? _value.fiber
                : fiber // ignore: cast_nullable_to_non_nullable
                      as double,
            sugar: null == sugar
                ? _value.sugar
                : sugar // ignore: cast_nullable_to_non_nullable
                      as double,
            sodium: null == sodium
                ? _value.sodium
                : sodium // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NutritionFactsImplCopyWith<$Res>
    implements $NutritionFactsCopyWith<$Res> {
  factory _$$NutritionFactsImplCopyWith(
    _$NutritionFactsImpl value,
    $Res Function(_$NutritionFactsImpl) then,
  ) = __$$NutritionFactsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double calories,
    double protein,
    double carbs,
    double fats,
    double fiber,
    double sugar,
    double sodium,
  });
}

/// @nodoc
class __$$NutritionFactsImplCopyWithImpl<$Res>
    extends _$NutritionFactsCopyWithImpl<$Res, _$NutritionFactsImpl>
    implements _$$NutritionFactsImplCopyWith<$Res> {
  __$$NutritionFactsImplCopyWithImpl(
    _$NutritionFactsImpl _value,
    $Res Function(_$NutritionFactsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NutritionFacts
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? calories = null,
    Object? protein = null,
    Object? carbs = null,
    Object? fats = null,
    Object? fiber = null,
    Object? sugar = null,
    Object? sodium = null,
  }) {
    return _then(
      _$NutritionFactsImpl(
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
        fiber: null == fiber
            ? _value.fiber
            : fiber // ignore: cast_nullable_to_non_nullable
                  as double,
        sugar: null == sugar
            ? _value.sugar
            : sugar // ignore: cast_nullable_to_non_nullable
                  as double,
        sodium: null == sodium
            ? _value.sodium
            : sodium // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NutritionFactsImpl implements _NutritionFacts {
  const _$NutritionFactsImpl({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    this.fiber = 0,
    this.sugar = 0,
    this.sodium = 0,
  });

  factory _$NutritionFactsImpl.fromJson(Map<String, dynamic> json) =>
      _$$NutritionFactsImplFromJson(json);

  @override
  final double calories;
  @override
  final double protein;
  @override
  final double carbs;
  @override
  final double fats;
  @override
  @JsonKey()
  final double fiber;
  @override
  @JsonKey()
  final double sugar;
  @override
  @JsonKey()
  final double sodium;

  @override
  String toString() {
    return 'NutritionFacts(calories: $calories, protein: $protein, carbs: $carbs, fats: $fats, fiber: $fiber, sugar: $sugar, sodium: $sodium)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NutritionFactsImpl &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.carbs, carbs) || other.carbs == carbs) &&
            (identical(other.fats, fats) || other.fats == fats) &&
            (identical(other.fiber, fiber) || other.fiber == fiber) &&
            (identical(other.sugar, sugar) || other.sugar == sugar) &&
            (identical(other.sodium, sodium) || other.sodium == sodium));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    calories,
    protein,
    carbs,
    fats,
    fiber,
    sugar,
    sodium,
  );

  /// Create a copy of NutritionFacts
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NutritionFactsImplCopyWith<_$NutritionFactsImpl> get copyWith =>
      __$$NutritionFactsImplCopyWithImpl<_$NutritionFactsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NutritionFactsImplToJson(this);
  }
}

abstract class _NutritionFacts implements NutritionFacts {
  const factory _NutritionFacts({
    required final double calories,
    required final double protein,
    required final double carbs,
    required final double fats,
    final double fiber,
    final double sugar,
    final double sodium,
  }) = _$NutritionFactsImpl;

  factory _NutritionFacts.fromJson(Map<String, dynamic> json) =
      _$NutritionFactsImpl.fromJson;

  @override
  double get calories;
  @override
  double get protein;
  @override
  double get carbs;
  @override
  double get fats;
  @override
  double get fiber;
  @override
  double get sugar;
  @override
  double get sodium;

  /// Create a copy of NutritionFacts
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NutritionFactsImplCopyWith<_$NutritionFactsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PortionReference _$PortionReferenceFromJson(Map<String, dynamic> json) {
  return _PortionReference.fromJson(json);
}

/// @nodoc
mixin _$PortionReference {
  String get unit => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  double get grams => throw _privateConstructorUsedError;
  String? get visualReference => throw _privateConstructorUsedError;

  /// Serializes this PortionReference to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PortionReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PortionReferenceCopyWith<PortionReference> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PortionReferenceCopyWith<$Res> {
  factory $PortionReferenceCopyWith(
    PortionReference value,
    $Res Function(PortionReference) then,
  ) = _$PortionReferenceCopyWithImpl<$Res, PortionReference>;
  @useResult
  $Res call({
    String unit,
    double quantity,
    double grams,
    String? visualReference,
  });
}

/// @nodoc
class _$PortionReferenceCopyWithImpl<$Res, $Val extends PortionReference>
    implements $PortionReferenceCopyWith<$Res> {
  _$PortionReferenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PortionReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unit = null,
    Object? quantity = null,
    Object? grams = null,
    Object? visualReference = freezed,
  }) {
    return _then(
      _value.copyWith(
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as double,
            grams: null == grams
                ? _value.grams
                : grams // ignore: cast_nullable_to_non_nullable
                      as double,
            visualReference: freezed == visualReference
                ? _value.visualReference
                : visualReference // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PortionReferenceImplCopyWith<$Res>
    implements $PortionReferenceCopyWith<$Res> {
  factory _$$PortionReferenceImplCopyWith(
    _$PortionReferenceImpl value,
    $Res Function(_$PortionReferenceImpl) then,
  ) = __$$PortionReferenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String unit,
    double quantity,
    double grams,
    String? visualReference,
  });
}

/// @nodoc
class __$$PortionReferenceImplCopyWithImpl<$Res>
    extends _$PortionReferenceCopyWithImpl<$Res, _$PortionReferenceImpl>
    implements _$$PortionReferenceImplCopyWith<$Res> {
  __$$PortionReferenceImplCopyWithImpl(
    _$PortionReferenceImpl _value,
    $Res Function(_$PortionReferenceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PortionReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unit = null,
    Object? quantity = null,
    Object? grams = null,
    Object? visualReference = freezed,
  }) {
    return _then(
      _$PortionReferenceImpl(
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as double,
        grams: null == grams
            ? _value.grams
            : grams // ignore: cast_nullable_to_non_nullable
                  as double,
        visualReference: freezed == visualReference
            ? _value.visualReference
            : visualReference // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PortionReferenceImpl implements _PortionReference {
  const _$PortionReferenceImpl({
    required this.unit,
    required this.quantity,
    required this.grams,
    this.visualReference,
  });

  factory _$PortionReferenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$PortionReferenceImplFromJson(json);

  @override
  final String unit;
  @override
  final double quantity;
  @override
  final double grams;
  @override
  final String? visualReference;

  @override
  String toString() {
    return 'PortionReference(unit: $unit, quantity: $quantity, grams: $grams, visualReference: $visualReference)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PortionReferenceImpl &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.grams, grams) || other.grams == grams) &&
            (identical(other.visualReference, visualReference) ||
                other.visualReference == visualReference));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, unit, quantity, grams, visualReference);

  /// Create a copy of PortionReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PortionReferenceImplCopyWith<_$PortionReferenceImpl> get copyWith =>
      __$$PortionReferenceImplCopyWithImpl<_$PortionReferenceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PortionReferenceImplToJson(this);
  }
}

abstract class _PortionReference implements PortionReference {
  const factory _PortionReference({
    required final String unit,
    required final double quantity,
    required final double grams,
    final String? visualReference,
  }) = _$PortionReferenceImpl;

  factory _PortionReference.fromJson(Map<String, dynamic> json) =
      _$PortionReferenceImpl.fromJson;

  @override
  String get unit;
  @override
  double get quantity;
  @override
  double get grams;
  @override
  String? get visualReference;

  /// Create a copy of PortionReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PortionReferenceImplCopyWith<_$PortionReferenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
