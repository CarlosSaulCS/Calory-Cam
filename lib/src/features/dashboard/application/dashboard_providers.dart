import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

@immutable
class DashboardDayData {
  const DashboardDayData({required this.date, required this.hasLog});

  final DateTime date;
  final bool hasLog;
}

@immutable
class CalorieBudgetData {
  const CalorieBudgetData({required this.goal, required this.consumed});

  final int goal;
  final int consumed;

  int get remaining => (goal - consumed).clamp(0, goal);
  double get progress => goal == 0 ? 0 : consumed / goal;
}

@immutable
class MacroMetricData {
  const MacroMetricData({
    required this.label,
    required this.goal,
    required this.consumed,
    required this.unit,
    required this.icon,
  });

  final String label;
  final int goal;
  final int consumed;
  final String unit;
  final int icon;

  int get remaining => (goal - consumed).clamp(0, goal);
  double get progress => goal == 0 ? 0 : consumed / goal;
}

@immutable
class MicroNutrientData {
  const MicroNutrientData({
    required this.label,
    required this.ceiling,
    required this.current,
    required this.unit,
    required this.icon,
  });

  final String label;
  final int ceiling;
  final int current;
  final String unit;
  final int icon;

  int get remaining => (ceiling - current).clamp(0, ceiling);
  double get progress => ceiling == 0 ? 0 : current / ceiling;
}

@immutable
class HealthScoreData {
  const HealthScoreData({required this.score, required this.summary});

  final int score; // 0 - 10
  final String summary;
}

@immutable
class WaterReminderData {
  const WaterReminderData({required this.targetMl});

  final int targetMl;
}

@immutable
class MealPreviewData {
  const MealPreviewData({
    required this.title,
    required this.caption,
    required this.placeholderEmoji,
  });

  final String title;
  final String caption;
  final String placeholderEmoji;
}

@immutable
class DashboardHomeData {
  const DashboardHomeData({
    required this.streak,
    required this.budget,
    required this.week,
    required this.macros,
    required this.micros,
    required this.healthScore,
    required this.water,
    required this.mealPreview,
    required this.tip,
    required this.focus,
  });

  final int streak;
  final CalorieBudgetData budget;
  final List<DashboardDayData> week;
  final List<MacroMetricData> macros;
  final List<MicroNutrientData> micros;
  final HealthScoreData healthScore;
  final WaterReminderData water;
  final MealPreviewData mealPreview;
  final String tip;
  final List<String> focus;
}

@immutable
class StreakCardData {
  const StreakCardData({required this.current, required this.goal});

  final int current;
  final int goal;
}

@immutable
class WeightProgressData {
  const WeightProgressData({
    required this.currentWeight,
    required this.goalWeight,
    required this.nextWeighInDays,
    required this.series,
  });

  final double currentWeight;
  final double goalWeight;
  final int nextWeighInDays;
  final List<double> series;
}

@immutable
class ProgressTimeRangeData {
  const ProgressTimeRangeData({required this.label});

  final String label;
}

@immutable
class ProgressOverviewData {
  const ProgressOverviewData({
    required this.weight,
    required this.streak,
    required this.tip,
    required this.ranges,
  });

  final WeightProgressData weight;
  final StreakCardData streak;
  final String tip;
  final List<ProgressTimeRangeData> ranges;
}

DashboardHomeData _buildHomeData() {
  final now = DateTime.now();
  final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
  final week = List.generate(7, (index) {
    final date = startOfWeek.add(Duration(days: index));
    return DashboardDayData(date: date, hasLog: index < now.weekday);
  });

  return DashboardHomeData(
    streak: 6,
    budget: const CalorieBudgetData(goal: 2400, consumed: 195),
    week: week,
    macros: const [
      MacroMetricData(
        label: 'Proteína',
        goal: 120,
        consumed: 63,
        unit: 'g',
        icon: 0xf57f,
      ),
      MacroMetricData(
        label: 'Carbohidratos',
        goal: 230,
        consumed: 118,
        unit: 'g',
        icon: 0xea31,
      ),
      MacroMetricData(
        label: 'Grasas',
        goal: 60,
        consumed: 24,
        unit: 'g',
        icon: 0xf580,
      ),
    ],
    micros: const [
      MicroNutrientData(
        label: 'Fibra',
        ceiling: 38,
        current: 14,
        unit: 'g',
        icon: 0xe3f7,
      ),
      MicroNutrientData(
        label: 'Azúcar',
        ceiling: 45,
        current: 18,
        unit: 'g',
        icon: 0xe4f0,
      ),
      MicroNutrientData(
        label: 'Sodio',
        ceiling: 2300,
        current: 920,
        unit: 'mg',
        icon: 0xf6ae,
      ),
    ],
    healthScore: const HealthScoreData(
      score: 0,
      summary:
          "Carbs y grasas están en rango. Falta proteína y calorías, podrías retrasar la recuperación muscular.",
    ),
    water: const WaterReminderData(targetMl: 2400),
    mealPreview: const MealPreviewData(
      title: 'Agrega tu primera comida del día',
      caption:
          'Toca el botón + para subir una foto y Cal AI la analizará en segundos.',
      placeholderEmoji: '🥗',
    ),
    tip:
        'Respaldamos tu progreso con planes flexibles. Mañana, prioriza proteína en el desayuno.',
    focus: const [
      'Registrar el desayuno antes de las 10:00 am.',
      'Agregar 600 ml de agua a lo largo de la mañana.',
      'Tomar una foto del snack de la tarde para clasificarlo.',
    ],
  );
}

ProgressOverviewData _buildProgressData() {
  return const ProgressOverviewData(
    weight: WeightProgressData(
      currentWeight: 80,
      goalWeight: 77,
      nextWeighInDays: 7,
      series: [81.3, 81.0, 80.8, 80.6, 80.3, 80.1, 80.0],
    ),
    streak: StreakCardData(current: 0, goal: 21),
    tip:
        'Seguir registrando con constancia los próximos 7 días desbloqueará recomendaciones personalizadas basadas en tus hábitos.',
    ranges: [
      ProgressTimeRangeData(label: '90 días'),
      ProgressTimeRangeData(label: '6 meses'),
      ProgressTimeRangeData(label: '1 año'),
      ProgressTimeRangeData(label: 'Siempre'),
    ],
  );
}

final dashboardHomeDataProvider = Provider<DashboardHomeData>(
  (ref) => _buildHomeData(),
);
final dashboardProgressDataProvider = Provider<ProgressOverviewData>(
  (ref) => _buildProgressData(),
);

class WaterIntakeController extends StateNotifier<int> {
  WaterIntakeController({required this.target}) : super(0);

  final int target;

  void increment(int step) {
    state = (state + step).clamp(0, target * 2);
  }

  void decrement(int step) {
    state = (state - step).clamp(0, target * 2);
  }
}

final waterIntakeControllerProvider =
    StateNotifierProvider<WaterIntakeController, int>((ref) {
      final data = ref.watch(dashboardHomeDataProvider);
      return WaterIntakeController(target: data.water.targetMl);
    });

final waterTargetProvider = Provider<int>((ref) {
  final data = ref.watch(dashboardHomeDataProvider);
  return data.water.targetMl;
});
