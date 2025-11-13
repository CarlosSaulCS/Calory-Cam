// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MealEntryImpl _$$MealEntryImplFromJson(Map<String, dynamic> json) =>
    _$MealEntryImpl(
      id: json['id'] as String,
      consumedAt: DateTime.parse(json['consumedAt'] as String),
      portions: (json['portions'] as List<dynamic>)
          .map((e) => MealPortion.fromJson(e as Map<String, dynamic>))
          .toList(),
      goal: MealGoal.fromJson(json['goal'] as Map<String, dynamic>),
      isEditable: json['isEditable'] as bool? ?? false,
    );

Map<String, dynamic> _$$MealEntryImplToJson(_$MealEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'consumedAt': instance.consumedAt.toIso8601String(),
      'portions': instance.portions,
      'goal': instance.goal,
      'isEditable': instance.isEditable,
    };

_$MealPortionImpl _$$MealPortionImplFromJson(Map<String, dynamic> json) =>
    _$MealPortionImpl(
      id: json['id'] as String,
      food: FoodItem.fromJson(json['food'] as Map<String, dynamic>),
      grams: (json['grams'] as num).toDouble(),
      estimate: json['estimate'] == null
          ? null
          : PortionEstimate.fromJson(json['estimate'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MealPortionImplToJson(_$MealPortionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'food': instance.food,
      'grams': instance.grams,
      'estimate': instance.estimate,
    };

_$MealGoalImpl _$$MealGoalImplFromJson(Map<String, dynamic> json) =>
    _$MealGoalImpl(
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fats: (json['fats'] as num).toDouble(),
    );

Map<String, dynamic> _$$MealGoalImplToJson(_$MealGoalImpl instance) =>
    <String, dynamic>{
      'calories': instance.calories,
      'protein': instance.protein,
      'carbs': instance.carbs,
      'fats': instance.fats,
    };
