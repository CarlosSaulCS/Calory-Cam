import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';

import '../../../core/observability/app_logger.dart';
import '../domain/food_item.dart';

final foodCatalogRepositoryProvider = Provider<FoodCatalogRepository>((ref) {
  final logger = ref.watch(appLoggerProvider);
  final repository = FoodCatalogRepository(logger: logger);
  return repository;
});

final foodCatalogBootstrapProvider = FutureProvider<void>((ref) async {
  final repository = ref.watch(foodCatalogRepositoryProvider);
  await repository.ensureSeeded();
});

class FoodCatalogRepository {
  FoodCatalogRepository({required this.logger});

  final Logger logger;

  List<FoodItem> _catalog = const [];

  Future<void> ensureSeeded() async {
    if (_catalog.isNotEmpty) {
      return;
    }

    try {
      final jsonString = await rootBundle.loadString('assets/data/foods_latam_seed.json');
      final data = jsonDecode(jsonString) as List<dynamic>;
      _catalog = data
          .map((raw) => FoodItem.fromJson(raw as Map<String, dynamic>))
          .toList(growable: false);
      logger.info('Loaded ${_catalog.length} food catalog items');
    } catch (error, stackTrace) {
      logger.severe('Failed to seed food catalog', error, stackTrace);
      rethrow;
    }
  }

  Future<List<FoodItem>> search(String query) async {
    await ensureSeeded();
    final normalized = query.toLowerCase();
    return _catalog
        .where(
          (item) => item.name.toLowerCase().contains(normalized) ||
              item.synonyms.values.any((synonym) => synonym.toLowerCase().contains(normalized)),
        )
        .toList(growable: false);
  }

  Future<FoodItem?> findById(String id) async {
    await ensureSeeded();
    try {
      return _catalog.firstWhere((item) => item.id == id);
    } on StateError {
      return null;
    }
  }
}
