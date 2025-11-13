import 'package:freezed_annotation/freezed_annotation.dart';

import '../../catalog/domain/food_item.dart';

part 'food_detection.freezed.dart';
part 'food_detection.g.dart';

@freezed
class FoodDetection with _$FoodDetection {
  const factory FoodDetection({
    required String id,
    required String label,
    required double confidence,
    required PortionEstimate portion,
    NutritionFacts? nutrition,
    BoundingBox? boundingBox,
  }) = _FoodDetection;

  factory FoodDetection.fromJson(Map<String, dynamic> json) => _$FoodDetectionFromJson(json);
}

@freezed
class PortionEstimate with _$PortionEstimate {
  const factory PortionEstimate({
    required double grams,
    ConfidenceInterval? interval,
    String? reference,
  }) = _PortionEstimate;

  factory PortionEstimate.fromJson(Map<String, dynamic> json) => _$PortionEstimateFromJson(json);
}

@freezed
class ConfidenceInterval with _$ConfidenceInterval {
  const factory ConfidenceInterval({
    required double lower,
    required double upper,
    required double confidence,
  }) = _ConfidenceInterval;

  factory ConfidenceInterval.fromJson(Map<String, dynamic> json) => _$ConfidenceIntervalFromJson(json);
}

@freezed
class BoundingBox with _$BoundingBox {
  const factory BoundingBox({
    required double left,
    required double top,
    required double width,
    required double height,
  }) = _BoundingBox;

  factory BoundingBox.fromJson(Map<String, dynamic> json) => _$BoundingBoxFromJson(json);
}
