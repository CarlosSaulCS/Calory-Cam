import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../food_scan/presentation/food_camera_flow.dart';
import '../../history/presentation/history_page.dart';
import '../../insights/presentation/insights_page.dart';
import '../../recipes/presentation/recipes_page.dart';
import '../../settings/presentation/settings_view.dart';
import '../application/dashboard_providers.dart';

class DashboardPage extends HookConsumerWidget {
  const DashboardPage({super.key});

  static const routePath = '/';
  static const routeName = 'dashboard';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = useState(0);
    final pages = const [
      _HomeView(),
      _ProgressView(),
      _SettingsTab(),
    ];

    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: pages[selectedIndex.value],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(FoodCameraFlow.routeLocation),
        icon: const Icon(Icons.camera_alt_outlined),
        label: const Text('Escanear'),
      ),
      bottomNavigationBar: NavigationBar(
        height: 64,
        backgroundColor: Theme.of(context).colorScheme.surface,
        selectedIndex: selectedIndex.value,
        onDestinationSelected: (value) => selectedIndex.value = value,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.timeline_outlined),
            selectedIcon: Icon(Icons.timeline_rounded),
            label: 'Progreso',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune_rounded),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}

class _HomeView extends HookConsumerWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final data = ref.watch(dashboardHomeDataProvider);
    final waterTarget = ref.watch(waterTargetProvider);
    final waterConsumed = ref.watch(waterIntakeControllerProvider);
    final waterController = ref.read(waterIntakeControllerProvider.notifier);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 128),
        children: [
          _Header(streak: data.streak),
          const SizedBox(height: 28),
          _PrimaryGoalCard(budget: data.budget),
          const SizedBox(height: 28),
          _MacroSection(macros: data.macros),
          const SizedBox(height: 24),
          _MicroSection(micros: data.micros),
          const SizedBox(height: 32),
          _FocusList(items: data.focus),
          const SizedBox(height: 32),
          _WaterAndHealthRow(
            health: data.healthScore,
            waterConsumed: waterConsumed,
            waterTarget: waterTarget,
            onDecrease: () => waterController.decrement(200),
            onIncrease: () => waterController.increment(200),
          ),
          const SizedBox(height: 32),
          _QuickActions(
            onScan: () => GoRouter.of(context).push(FoodCameraFlow.routeLocation),
            onRecipes: () => GoRouter.of(context).push(RecipesPage.routeLocation),
            onHistory: () => GoRouter.of(context).push(HistoryPage.routeLocation),
            onInsights: () => GoRouter.of(context).push(InsightsPage.routeLocation),
          ),
          const SizedBox(height: 32),
          _TipCard(message: data.tip),
          const SizedBox(height: 24),
          _EmptyMealCard(data: data.mealPreview, scheme: scheme, theme: theme),
        ],
      ),
    );
  }
}

class _ProgressView extends HookConsumerWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final data = ref.watch(dashboardProgressDataProvider);
    final selectedRange = useState(0);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 128),
        children: [
          Text('Progreso', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 24),
          _WeightAndStreakRow(weight: data.weight, streak: data.streak),
          const SizedBox(height: 28),
          _RangeSelector(
            ranges: data.ranges.map((r) => r.label).toList(),
            selected: selectedRange.value,
            onSelected: (value) => selectedRange.value = value,
          ),
          const SizedBox(height: 20),
          _GoalChartCard(data: data.weight),
          const SizedBox(height: 24),
          _MotivationCard(message: data.tip),
        ],
      ),
    );
  }
}

class _SettingsTab extends HookConsumerWidget {
  const _SettingsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
        children: const [
          Text('Preferencias', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
          SizedBox(height: 20),
          SettingsView(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('App Life', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(
                'Planifica la nutrición de hoy con claridad.',
                style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.25)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.local_fire_department_outlined, color: scheme.primary),
              const SizedBox(width: 8),
              Text('$streak días', style: theme.textTheme.labelLarge),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrimaryGoalCard extends StatelessWidget {
  const _PrimaryGoalCard({required this.budget});

  final CalorieBudgetData budget;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final remaining = budget.remaining;
    final consumed = budget.consumed;
    final progress = budget.progress.clamp(0, 1).toDouble();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: [
            scheme.primary.withValues(alpha: 0.12),
            scheme.surface,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Balance diario', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$remaining kcal', style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    Text('Restantes de ${budget.goal} kcal', style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              SizedBox(
                height: 80,
                width: 80,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 8,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                    Text('${(progress * 100).round()}%', style: theme.textTheme.labelLarge),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 10),
          Text('Has consumido $consumed kcal', style: theme.textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _MacroSection extends StatelessWidget {
  const _MacroSection({required this.macros});

  final List<MacroMetricData> macros;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Macronutrientes', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: macros.map((metric) => _MacroTile(metric: metric, scheme: scheme, theme: theme)).toList(),
        ),
      ],
    );
  }
}

class _MacroTile extends StatelessWidget {
  const _MacroTile({required this.metric, required this.scheme, required this.theme});

  final MacroMetricData metric;
  final ColorScheme scheme;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final progress = metric.progress.clamp(0, 1).toDouble();
    return Container(
      width: 160,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: scheme.surface,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(IconData(metric.icon, fontFamily: 'MaterialIcons'), color: scheme.primary),
          const SizedBox(height: 16),
          Text(metric.label, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text('${metric.consumed}/${metric.goal} ${metric.unit}', style: theme.textTheme.labelLarge),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(value: progress, minHeight: 6),
          ),
        ],
      ),
    );
  }
}

class _MicroSection extends StatelessWidget {
  const _MicroSection({required this.micros});

  final List<MicroNutrientData> micros;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Micronutrientes clave', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        Column(
          children: micros.map((metric) {
            final progress = metric.progress.clamp(0, 1).toDouble();
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Row(
                children: [
                  Icon(IconData(metric.icon, fontFamily: 'MaterialIcons'), color: scheme.onSurfaceVariant),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(metric.label, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text('${metric.current}/${metric.ceiling} ${metric.unit}', style: theme.textTheme.labelLarge),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(value: progress, minHeight: 6),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('-${metric.remaining} ${metric.unit}', style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _FocusList extends StatelessWidget {
  const _FocusList({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Enfoques del día', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 14),
        ...items.map((item) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: scheme.surface,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Row(
                children: [
                  Container(
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(item, style: theme.textTheme.bodyMedium)),
                ],
              ),
            )),
      ],
    );
  }
}

class _WaterAndHealthRow extends StatelessWidget {
  const _WaterAndHealthRow({
    required this.health,
    required this.waterConsumed,
    required this.waterTarget,
    required this.onDecrease,
    required this.onIncrease,
  });

  final HealthScoreData health;
  final int waterConsumed;
  final int waterTarget;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final waterProgress = waterTarget == 0 ? 0.0 : (waterConsumed / waterTarget).clamp(0, 2).toDouble();
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Salud metabólica', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('${health.score}/10', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LinearProgressIndicator(value: (health.score / 10).clamp(0, 1).toDouble(), minHeight: 6),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(health.summary, style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hidratación', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Text('$waterConsumed ml / $waterTarget ml', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(value: waterProgress.clamp(0, 1), minHeight: 6),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _CircularButton(icon: Icons.remove, onTap: onDecrease),
                    const SizedBox(width: 12),
                    _CircularButton(icon: Icons.add, onTap: onIncrease),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CircularButton extends StatelessWidget {
  const _CircularButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(height: 44, width: 44, child: Icon(icon)),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.onScan,
    required this.onRecipes,
    required this.onHistory,
    required this.onInsights,
  });

  final VoidCallback onScan;
  final VoidCallback onRecipes;
  final VoidCallback onHistory;
  final VoidCallback onInsights;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final actions = [
      _ActionData('Escanear comida', Icons.camera_alt_outlined, onScan),
      _ActionData('Recetas', Icons.auto_awesome_mosaic_outlined, onRecipes),
      _ActionData('Historial', Icons.history_toggle_off, onHistory),
      _ActionData('Insights', Icons.bar_chart_outlined, onInsights),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Accesos directos', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: actions.map((action) => _QuickActionButton(data: action)).toList(),
        ),
      ],
    );
  }
}

class _ActionData {
  const _ActionData(this.label, this.icon, this.onTap);
  final String label;
  final IconData icon;
  final VoidCallback onTap;
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({required this.data});
  final _ActionData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: data.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(data.icon, color: theme.colorScheme.primary),
              const SizedBox(width: 10),
              Text(data.label, style: theme.textTheme.labelLarge),
            ],
          ),
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: theme.colorScheme.surfaceContainerHighest,
      ),
      child: Row(
        children: [
          Icon(Icons.lightbulb_outline, color: theme.colorScheme.primary),
          const SizedBox(width: 16),
          Expanded(child: Text(message, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

class _EmptyMealCard extends StatelessWidget {
  const _EmptyMealCard({required this.data, required this.scheme, required this.theme});

  final MealPreviewData data;
  final ColorScheme scheme;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: [
          Text(data.placeholderEmoji, style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 18),
          Text(data.caption, style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _WeightAndStreakRow extends StatelessWidget {
  const _WeightAndStreakRow({required this.weight, required this.streak});

  final WeightProgressData weight;
  final StreakCardData streak;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Peso actual', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Text('${weight.currentWeight.toStringAsFixed(1)} kg', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text('Meta ${weight.goalWeight.toStringAsFixed(1)} kg • pesa en ${weight.nextWeighInDays} días', style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Racha activa', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Text('${streak.current}', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('Meta ${streak.goal} días', style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RangeSelector extends StatelessWidget {
  const _RangeSelector({required this.ranges, required this.selected, required this.onSelected});

  final List<String> ranges;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Wrap(
      spacing: 10,
      children: [
        for (var i = 0; i < ranges.length; i++)
          ChoiceChip(
            label: Text(ranges[i]),
            selected: selected == i,
            onSelected: (_) => onSelected(i),
            selectedColor: scheme.primary.withValues(alpha: 0.15),
          ),
      ],
    );
  }
}

class _GoalChartCard extends StatelessWidget {
  const _GoalChartCard({required this.data});

  final WeightProgressData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final min = data.series.reduce(math.min);
    final max = data.series.reduce(math.max);
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tendencia de peso', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: _MinimalChart(
              values: data.series,
              minValue: min,
              maxValue: max,
              goal: data.goalWeight,
            ),
          ),
        ],
      ),
    );
  }
}

class _MinimalChart extends StatelessWidget {
  const _MinimalChart({required this.values, required this.minValue, required this.maxValue, required this.goal});

  final List<double> values;
  final double minValue;
  final double maxValue;
  final double goal;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CustomPaint(
      painter: _ChartPainter(
        values: values,
        minValue: minValue,
        maxValue: maxValue,
        goal: goal,
        lineColor: scheme.primary,
        fillColor: scheme.primary.withValues(alpha: 0.1),
        gridColor: scheme.outlineVariant,
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  const _ChartPainter({
    required this.values,
    required this.minValue,
    required this.maxValue,
    required this.goal,
    required this.lineColor,
    required this.fillColor,
    required this.gridColor,
  });

  final List<double> values;
  final double minValue;
  final double maxValue;
  final double goal;
  final Color lineColor;
  final Color fillColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final gridPaint = Paint()..color = gridColor..strokeWidth = 1;
    const gridLines = 4;
    for (var i = 0; i <= gridLines; i++) {
      final dy = size.height * (i / gridLines);
      canvas.drawLine(Offset(0, dy), Offset(size.width, dy), gridPaint);
    }

    final goalY = _normalize(goal, minValue, maxValue, size.height);
    canvas.drawLine(Offset(0, goalY), Offset(size.width, goalY), gridPaint);

    final path = Path();
    final step = size.width / (values.length - 1);
    for (var i = 0; i < values.length; i++) {
      final dx = step * i;
      final dy = _normalize(values[i], minValue, maxValue, size.height);
      if (i == 0) {
        path.moveTo(dx, dy);
      } else {
        path.lineTo(dx, dy);
      }
    }

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, Paint()..color = fillColor);
    canvas.drawPath(path, Paint()
      ..color = lineColor
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round);
  }

  double _normalize(double value, double min, double max, double height) {
    final safeMax = max == min ? min + 1 : max;
    final normalized = (value - min) / (safeMax - min);
    return height - (normalized * height);
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.goal != goal ||
        oldDelegate.minValue != minValue ||
        oldDelegate.maxValue != maxValue;
  }
}

class _MotivationCard extends StatelessWidget {
  const _MotivationCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colorScheme.surfaceContainerHighest,
      ),
      child: Text(message, style: theme.textTheme.bodyLarge),
    );
  }
}
