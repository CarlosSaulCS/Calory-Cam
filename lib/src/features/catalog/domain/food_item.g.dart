// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FoodItemImpl _$$FoodItemImplFromJson(Map<String, dynamic> json) =>
    _$FoodItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      nutrition: NutritionFacts.fromJson(
        json['nutrition'] as Map<String, dynamic>,
      ),
      defaultPortion: PortionReference.fromJson(
        json['defaultPortion'] as Map<String, dynamic>,
      ),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      synonyms:
          (json['synonyms'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
      brand: json['brand'] as String?,
      origin: json['origin'] as String?,
      isLatamSpecific: json['isLatamSpecific'] as bool? ?? false,
    );

Map<String, dynamic> _$$FoodItemImplToJson(_$FoodItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'nutrition': instance.nutrition,
      'defaultPortion': instance.defaultPortion,
      'tags': instance.tags,
      'synonyms': instance.synonyms,
      'brand': instance.brand,
      'origin': instance.origin,
      'isLatamSpecific': instance.isLatamSpecific,
    };

_$NutritionFactsImpl _$$NutritionFactsImplFromJson(Map<String, dynamic> json) =>
    _$NutritionFactsImpl(
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fats: (json['fats'] as num).toDouble(),
      fiber: (json['fiber'] as num?)?.toDouble() ?? 0,
      sugar: (json['sugar'] as num?)?.toDouble() ?? 0,
      sodium: (json['sodium'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$NutritionFactsImplToJson(
  _$NutritionFactsImpl instance,
) => <String, dynamic>{
  'calories': instance.calories,
  'protein': instance.protein,
  'carbs': instance.carbs,
  'fats': instance.fats,
  'fiber': instance.fiber,
  'sugar': instance.sugar,
  'sodium': instance.sodium,
};

_$PortionReferenceImpl _$$PortionReferenceImplFromJson(
  Map<String, dynamic> json,
) => _$PortionReferenceImpl(
  unit: json['unit'] as String,
  quantity: (json['quantity'] as num).toDouble(),
  grams: (json['grams'] as num).toDouble(),
  visualReference: json['visualReference'] as String?,
);

Map<String, dynamic> _$$PortionReferenceImplToJson(
  _$PortionReferenceImpl instance,
) => <String, dynamic>{
  'unit': instance.unit,
  'quantity': instance.quantity,
  'grams': instance.grams,
  'visualReference': instance.visualReference,
};
