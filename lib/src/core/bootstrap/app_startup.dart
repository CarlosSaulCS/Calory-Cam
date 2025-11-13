import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/catalog/data/food_catalog_repository.dart';
import '../../features/food_scan/domain/food_vision_coordinator.dart';
import '../observability/app_logger.dart';
import '../settings/app_settings_providers.dart';

part 'app_startup.g.dart';

@riverpod
Future<void> appStartup(AppStartupRef ref) async {
  final logger = ref.watch(appLoggerProvider);
  logger.info('Starting bootstrap sequence');

  await ref.watch(appSettingsControllerProvider.future);

  await Future.wait([
    ref.watch(foodCatalogBootstrapProvider.future),
    ref.watch(foodVisionCoordinatorProvider.future),
  ]);

  logger.info('Bootstrap sequence finished');
}
