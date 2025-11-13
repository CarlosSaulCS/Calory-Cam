import 'package:freezed_annotation/freezed_annotation.dart';

import '../../catalog/domain/food_item.dart';
import '../../food_scan/domain/food_detection.dart';

part 'meal_entry.freezed.dart';
part 'meal_entry.g.dart';

@freezed
class MealEntry with _$MealEntry {
  const factory MealEntry({
    required String id,
    required DateTime consumedAt,
    required List<MealPortion> portions,
    required MealGoal goal,
    @Default(false) bool isEditable,
  }) = _MealEntry;

  factory MealEntry.fromJson(Map<String, dynamic> json) => _$MealEntryFromJson(json);
}

@freezed
class MealPortion with _$MealPortion {
  const factory MealPortion({
    required String id,
    required FoodItem food,
    required double grams,
    PortionEstimate? estimate,
  }) = _MealPortion;

  factory MealPortion.fromJson(Map<String, dynamic> json) => _$MealPortionFromJson(json);
}

@freezed
class MealGoal with _$MealGoal {
  const factory MealGoal({
    required double calories,
    required double protein,
    required double carbs,
    required double fats,
  }) = _MealGoal;

  factory MealGoal.fromJson(Map<String, dynamic> json) => _$MealGoalFromJson(json);
}
