import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'settings_view.dart';

class SettingsPage extends HookConsumerWidget {
  const SettingsPage({super.key});

  static const routePath = 'settings';
  static const routeName = 'settings';
  static const routeLocation = '/settings';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacidad y ajustes')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: SettingsView(),
      ),
    );
  }
}
