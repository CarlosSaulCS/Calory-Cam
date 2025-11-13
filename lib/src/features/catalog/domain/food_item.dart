import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_item.freezed.dart';
part 'food_item.g.dart';

@freezed
class FoodItem with _$FoodItem {
  const factory FoodItem({
    required String id,
    required String name,
    required NutritionFacts nutrition,
    required PortionReference defaultPortion,
    @Default(<String>[]) List<String> tags,
    @Default(<String, String>{}) Map<String, String> synonyms,
    String? brand,
    String? origin,
    @Default(false) bool isLatamSpecific,
  }) = _FoodItem;

  factory FoodItem.fromJson(Map<String, dynamic> json) => _$FoodItemFromJson(json);
}

@freezed
class NutritionFacts with _$NutritionFacts {
  const factory NutritionFacts({
    required double calories,
    required double protein,
    required double carbs,
    required double fats,
    @Default(0) double fiber,
    @Default(0) double sugar,
    @Default(0) double sodium,
  }) = _NutritionFacts;

  factory NutritionFacts.fromJson(Map<String, dynamic> json) => _$NutritionFactsFromJson(json);
}

@freezed
class PortionReference with _$PortionReference {
  const factory PortionReference({
    required String unit,
    required double quantity,
    required double grams,
    String? visualReference,
  }) = _PortionReference;

  factory PortionReference.fromJson(Map<String, dynamic> json) => _$PortionReferenceFromJson(json);
}
