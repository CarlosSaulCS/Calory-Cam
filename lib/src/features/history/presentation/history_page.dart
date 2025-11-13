import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HistoryPage extends HookConsumerWidget {
  const HistoryPage({super.key});

  static const routePath = 'history';
  static const routeName = 'history';
  static const routeLocation = '/history';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Registro #$index'),
            subtitle: const Text('Búsqueda semántica, ingredientes y macros'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          );
        },
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemCount: 12,
      ),
    );
  }
}
