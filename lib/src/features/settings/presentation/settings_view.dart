import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/settings/app_settings_providers.dart';

class SettingsView extends HookConsumerWidget {
  const SettingsView({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(appSettingsControllerProvider.notifier);
    final themeMode = ref.watch(themeModeProvider);
    final telemetryOptIn = ref.watch(telemetryOptInProvider);
    final offlineEnabled = ref.watch(offlineModeEnabledProvider);
    final locale = ref.watch(appLocaleProvider);
    final locales = ref.watch(supportedLocalesProvider);

    final items = <Widget>[
      _SettingsCard(
        title: 'Modo de apariencia',
        child: SegmentedButton<ThemeMode>(
          segments: const [
            ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.smartphone), label: Text('Sistema')),
            ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.wb_sunny_outlined), label: Text('Claro')),
            ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.nights_stay_outlined), label: Text('Oscuro')),
          ],
          selected: {themeMode},
          onSelectionChanged: (selection) => controller.setThemeMode(selection.first),
        ),
      ),
      const SizedBox(height: 16),
      _SettingsCard(
        title: 'Privacidad y experiencias',
        child: Column(
          children: [
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              value: telemetryOptIn,
              title: const Text('Compartir métricas anónimas'),
              subtitle: const Text('Ayuda a mejorar los modelos sin exponer PII.'),
              onChanged: controller.setTelemetryOptIn,
            ),
            const Divider(height: 0),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              value: offlineEnabled,
              title: const Text('Modo offline inteligente'),
              subtitle: const Text('Descarga segura de datos recientes y modelo comprimido.'),
              onChanged: controller.setOfflineMode,
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      _SettingsCard(
        title: 'Preferencias de idioma',
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Idioma preferido'),
          subtitle: Text(locale?.toLanguageTag() ?? 'Sistema'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showLocaleSheet(context, locales, controller),
        ),
      ),
      const SizedBox(height: 16),
      _SettingsCard(
        title: 'Transparencia',
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Panel de transparencia'),
              subtitle: const Text('Entiende cómo estimamos tus resultados.'),
              trailing: const Icon(Icons.open_in_new),
              onTap: () {},
            ),
            const Divider(height: 0),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Política de privacidad'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ],
        ),
      ),
    ];

    if (!compact) {
      items.insertAll(0, const [Text('Privacidad y ajustes', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)), SizedBox(height: 16)]);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items,
    );
  }

  void _showLocaleSheet(
    BuildContext context,
    Iterable<Locale> locales,
    AppSettingsController controller,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return ListView(
          children: [
            for (final option in locales)
              ListTile(
                title: Text(option.toLanguageTag()),
                onTap: () {
                  controller.setLocale(option);
                  Navigator.of(context).pop();
                },
              ),
          ],
        );
      },
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
