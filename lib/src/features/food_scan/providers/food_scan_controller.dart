import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../application/food_scan_ui_model.dart';
import '../domain/food_vision_coordinator.dart';

part 'food_scan_controller.g.dart';

@riverpod
class FoodScanController extends _$FoodScanController {
  late FoodVisionCoordinator _coordinator;
  int _step = 0;

  @override
  FutureOr<FoodScanUiModel> build() async {
    _coordinator = await ref.watch(foodVisionCoordinatorProvider.future);
    _step = 0;
    return _coordinator.buildUiModel(
      step: _step,
      onCapture: capture,
      onToggleReference: _toggleReference,
      onFinish: _finishCapture,
    );
  }

  Future<void> capture() async {
    final ui = state;
    state = const AsyncValue.loading();
    try {
      await _coordinator.capture(_step);
      _step++;
      if (_step >= _coordinator.requiredShots) {
        state = AsyncValue.data(
          _coordinator.buildUiModel(
            step: _coordinator.requiredShots - 1,
            onCapture: null,
            onToggleReference: _toggleReference,
            onFinish: _finishCapture,
          ),
        );
      } else {
        state = AsyncValue.data(
          _coordinator.buildUiModel(
            step: _step,
            onCapture: capture,
            onToggleReference: _toggleReference,
            onFinish: _finishCapture,
          ),
        );
      }
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      rethrow;
    } finally {
      if (ui is AsyncLoading) {
        // swallow to simplify sample.
      }
    }
  }

  void _toggleReference() {
    _coordinator.toggleReference();
    state = AsyncValue.data(
      _coordinator.buildUiModel(
        step: _step.clamp(0, _coordinator.requiredShots - 1),
        onCapture: _step >= _coordinator.requiredShots ? null : capture,
        onToggleReference: _toggleReference,
        onFinish: _finishCapture,
      ),
    );
  }

  void _finishCapture() {
    // Placeholder for navigation to review/edit flow.
  }

  void retry() {
    ref.invalidateSelf();
  }
}
