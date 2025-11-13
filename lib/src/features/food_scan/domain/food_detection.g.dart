// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_detection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FoodDetectionImpl _$$FoodDetectionImplFromJson(Map<String, dynamic> json) =>
    _$FoodDetectionImpl(
      id: json['id'] as String,
      label: json['label'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      portion: PortionEstimate.fromJson(
        json['portion'] as Map<String, dynamic>,
      ),
      nutrition: json['nutrition'] == null
          ? null
          : NutritionFacts.fromJson(json['nutrition'] as Map<String, dynamic>),
      boundingBox: json['boundingBox'] == null
          ? null
          : BoundingBox.fromJson(json['boundingBox'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$FoodDetectionImplToJson(_$FoodDetectionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'confidence': instance.confidence,
      'portion': instance.portion,
      'nutrition': instance.nutrition,
      'boundingBox': instance.boundingBox,
    };

_$PortionEstimateImpl _$$PortionEstimateImplFromJson(
  Map<String, dynamic> json,
) => _$PortionEstimateImpl(
  grams: (json['grams'] as num).toDouble(),
  interval: json['interval'] == null
      ? null
      : ConfidenceInterval.fromJson(json['interval'] as Map<String, dynamic>),
  reference: json['reference'] as String?,
);

Map<String, dynamic> _$$PortionEstimateImplToJson(
  _$PortionEstimateImpl instance,
) => <String, dynamic>{
  'grams': instance.grams,
  'interval': instance.interval,
  'reference': instance.reference,
};

_$ConfidenceIntervalImpl _$$ConfidenceIntervalImplFromJson(
  Map<String, dynamic> json,
) => _$ConfidenceIntervalImpl(
  lower: (json['lower'] as num).toDouble(),
  upper: (json['upper'] as num).toDouble(),
  confidence: (json['confidence'] as num).toDouble(),
);

Map<String, dynamic> _$$ConfidenceIntervalImplToJson(
  _$ConfidenceIntervalImpl instance,
) => <String, dynamic>{
  'lower': instance.lower,
  'upper': instance.upper,
  'confidence': instance.confidence,
};

_$BoundingBoxImpl _$$BoundingBoxImplFromJson(Map<String, dynamic> json) =>
    _$BoundingBoxImpl(
      left: (json['left'] as num).toDouble(),
      top: (json['top'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
    );

Map<String, dynamic> _$$BoundingBoxImplToJson(_$BoundingBoxImpl instance) =>
    <String, dynamic>{
      'left': instance.left,
      'top': instance.top,
      'width': instance.width,
      'height': instance.height,
    };
