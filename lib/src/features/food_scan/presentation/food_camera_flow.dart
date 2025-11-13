import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/food_scan_ui_model.dart';
import '../providers/food_scan_controller.dart';

class FoodCameraFlow extends HookConsumerWidget {
  const FoodCameraFlow({super.key});

  static const routePath = 'scan';
  static const routeName = 'food-scan';
  static const routeLocation = '/scan';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(foodScanControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear comida'),
      ),
      body: state.when(
        loading: () => const _CameraPreparationView(),
        error: (error, _) => _ScanErrorView(error: error.toString()),
        data: (uiModel) => _FoodScanContent(uiModel: uiModel),
      ),
    );
  }
}

class _CameraPreparationView extends StatelessWidget {
  const _CameraPreparationView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(
            'Preparando cámara y modelo on-device...',
            style: theme.textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ScanErrorView extends ConsumerWidget {
  const _ScanErrorView({required this.error});

  final String error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ups, no se pudo iniciar la captura', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(error, style: theme.textTheme.bodyMedium),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: () => ref.read(foodScanControllerProvider.notifier).retry(),
            icon: const Icon(Icons.refresh),
            label: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }
}

class _FoodScanContent extends StatelessWidget {
  const _FoodScanContent({required this.uiModel});

  final FoodScanUiModel uiModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Expanded(
          child: uiModel.cameraPreview,
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Paso ${uiModel.step + 1} de ${uiModel.requiredShots}', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(uiModel.stepHint, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: uiModel.canCapture
                          ? () => uiModel.onCapture?.call()
                          : null,
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text('Capturar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: uiModel.onToggleReference,
                    icon: Icon(
                      uiModel.referenceEnabled ? Icons.visibility_off : Icons.visibility,
                    ),
                    tooltip: 'Referencia tamaño',
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

