import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/food_scan_ui_model.dart';
import 'food_vision_pipeline.dart';

final foodVisionCoordinatorProvider = FutureProvider<FoodVisionCoordinator>((ref) async {
  final pipeline = FoodVisionPipeline(
    requiredShots: 3,
    stepDescriptions: const [
      'Foto 1: toma desde arriba para ver distribución en el plato.',
      'Foto 2: 45° con la referencia (mano/moneda) visible.',
      'Foto 3: lateral para estimar altura/volumen.',
    ],
  );
  await pipeline.warmup();
  return FoodVisionCoordinator(pipeline);
});

class FoodVisionCoordinator {
  FoodVisionCoordinator(this._pipeline);

  final FoodVisionPipeline _pipeline;
  bool _referenceEnabled = true;

  int get requiredShots => _pipeline.requiredShots;
  bool get referenceEnabled => _referenceEnabled;

  FoodScanUiModel buildUiModel({
    required int step,
    required CaptureCallback? onCapture,
    required ToggleReferenceCallback? onToggleReference,
    required FinishCaptureCallback? onFinish,
  }) {
    return FoodScanUiModel(
      cameraPreview: _pipeline.buildCameraPreview(referenceEnabled: _referenceEnabled),
      requiredShots: _pipeline.requiredShots,
      step: step,
      stepHint: _pipeline.stepHint(step),
      canCapture: true,
      referenceEnabled: _referenceEnabled,
      onCapture: onCapture,
      onToggleReference: onToggleReference,
      onFinish: onFinish,
    );
  }

  Future<void> capture(int step) async {
    await _pipeline.captureShot(step);
  }

  void toggleReference() {
    _referenceEnabled = !_referenceEnabled;
  }
}
