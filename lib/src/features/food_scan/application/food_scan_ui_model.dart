import 'package:flutter/widgets.dart';

typedef CaptureCallback = Future<void> Function();
typedef ToggleReferenceCallback = void Function();

typedef FinishCaptureCallback = void Function();

typedef EditDetectionsCallback = void Function();

class FoodScanUiModel {
  FoodScanUiModel({
    required this.cameraPreview,
    required this.requiredShots,
    required this.step,
    required this.stepHint,
    required this.canCapture,
    this.referenceEnabled = false,
    this.onCapture,
    this.onToggleReference,
    this.onFinish,
    this.onOpenEditor,
  });

  final Widget cameraPreview;
  final int requiredShots;
  final int step;
  final String stepHint;
  final bool canCapture;
  final bool referenceEnabled;
  final CaptureCallback? onCapture;
  final ToggleReferenceCallback? onToggleReference;
  final FinishCaptureCallback? onFinish;
  final EditDetectionsCallback? onOpenEditor;
}
