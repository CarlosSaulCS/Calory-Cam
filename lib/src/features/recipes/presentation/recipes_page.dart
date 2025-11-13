import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class RecipesPage extends HookConsumerWidget {
  const RecipesPage({super.key});

  static const routePath = 'recipes';
  static const routeName = 'recipes';
  static const routeLocation = '/recipes';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recetas inteligentes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _RecipeCard(
            title: 'Chilaquiles verdes ligeros',
            macros: '430 kcal • 28g P • 45g C • 14g G',
            servings: '2 porciones',
          ),
          _RecipeCard(
            title: 'Tacos de suadero versión light',
            macros: '510 kcal • 32g P • 52g C • 18g G',
            servings: '4 porciones',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add_outlined),
        label: const Text('Crear receta'),
      ),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({
    required this.title,
    required this.macros,
    required this.servings,
  });

  final String title;
  final String macros;
  final String servings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title, style: theme.textTheme.titleMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text(macros),
            Text(servings),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
