import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';

import '../../../core/observability/app_logger.dart';
import '../../meals/domain/meal_entry.dart';

final mealLogRepositoryProvider = Provider<MealLogRepository>((ref) {
  final logger = ref.watch(appLoggerProvider);
  return MealLogRepository(logger: logger);
});

class MealLogRepository {
  MealLogRepository({required this.logger});

  final Logger logger;

  Future<void> saveEntry(MealEntry entry) async {
    // Placeholder: database access deferred until runtime.
    logger.info('Save meal entry ${entry.id}');
  }

  Future<List<MealEntry>> getLatest({int limit = 50}) async {
    // Placeholder: return empty list.
    return [];
  }
}
