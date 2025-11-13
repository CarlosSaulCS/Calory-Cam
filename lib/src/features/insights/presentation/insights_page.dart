import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class InsightsPage extends HookConsumerWidget {
  const InsightsPage({super.key});

  static const routePath = 'insights';
  static const routeName = 'insights';
  static const routeLocation = '/insights';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Insights & Reportes')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Resumen semanal', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Adherencia 82%', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text('Las comidas con mejor proteína: pechuga asada, huevos a la mexicana'),
                  const SizedBox(height: 8),
                  Text('Momentos de mayor consumo calórico: 8:00 pm - 10:00 pm'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
