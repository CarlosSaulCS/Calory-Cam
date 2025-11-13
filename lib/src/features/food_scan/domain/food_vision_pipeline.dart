import 'package:flutter/material.dart';

class FoodVisionPipeline {
  FoodVisionPipeline({
    required this.requiredShots,
    required this.stepDescriptions,
  }) : assert(stepDescriptions.length == requiredShots);

  final int requiredShots;
  final List<String> stepDescriptions;

  Future<void> warmup() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }

  Widget buildCameraPreview({bool referenceEnabled = true}) {
    return Stack(
      children: [
        Container(
          color: Colors.black,
          child: const Center(
            child: Icon(Icons.camera_alt_outlined, color: Colors.white54, size: 86),
          ),
        ),
        if (referenceEnabled)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Alinea con referencia (mano / moneda / plato)',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
      ],
    );
  }

  String stepHint(int step) {
    return stepDescriptions[step];
  }

  Future<void> captureShot(int step) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }
}
