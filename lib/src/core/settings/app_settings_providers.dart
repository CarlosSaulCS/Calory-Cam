import 'dart:async';

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../observability/app_logger.dart';
import '../storage/secure_storage_provider.dart';
import '../storage/shared_preferences_provider.dart';
import 'app_preferences_repository.dart';
import 'app_settings_state.dart';

part 'app_settings_providers.g.dart';

@riverpod
class AppSettingsController extends _$AppSettingsController {
  late final AppPreferencesRepository _repository;

  @override
  FutureOr<AppSettingsState> build() async {
    final prefs = await ref.watch(sharedPreferencesProvider.future);
    final secureStorage = ref.watch(secureStorageProvider);
    _repository = AppPreferencesRepository(prefs, secureStorage);

    final logger = ref.watch(appLoggerProvider);
    final settings = await _repository.load();
    logger.info(
      'Settings loaded with theme ${settings.themeMode.name} and locale ${settings.locale.toLanguageTag()}',
    );
    return settings;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final current = await future;
    final next = current.copyWith(themeMode: mode);
    state = AsyncValue.data(next);
    await _repository.save(next);
  }

  Future<void> setLocale(Locale locale) async {
    final current = await future;
    final next = current.copyWith(locale: locale);
    state = AsyncValue.data(next);
    await _repository.save(next);
  }

  Future<void> setOfflineMode(bool enabled) async {
    final current = await future;
    final next = current.copyWith(offlineModeEnabled: enabled);
    state = AsyncValue.data(next);
    await _repository.save(next);
  }

  Future<void> setTelemetryOptIn(bool optIn) async {
    final current = await future;
    final next = current.copyWith(telemetryOptIn: optIn);
    state = AsyncValue.data(next);
    await _repository.save(next);
  }

  Future<void> updateLastSync(DateTime instant) async {
    final current = await future;
    final next = current.copyWith(lastSync: instant);
    state = AsyncValue.data(next);
    await _repository.updateLastSync(instant);
  }

  Future<String> ensureEncryptionKey() {
    return _repository.getOrCreateEncryptionKey();
  }
}

@riverpod
ThemeMode themeMode(ThemeModeRef ref) {
  final settings = ref.watch(appSettingsControllerProvider);
  return settings.maybeWhen(
    data: (data) => data.themeMode,
    orElse: () => ThemeMode.system,
  );
}

@riverpod
Locale? appLocale(AppLocaleRef ref) {
  final settings = ref.watch(appSettingsControllerProvider);
  return settings.maybeWhen(
    data: (data) => data.locale,
    orElse: () => null,
  );
}

@riverpod
List<Locale> supportedLocales(SupportedLocalesRef ref) {
  return const [
    Locale('es', 'MX'),
    Locale('en', 'US'),
  ];
}

@riverpod
bool telemetryOptIn(TelemetryOptInRef ref) {
  final settings = ref.watch(appSettingsControllerProvider);
  return settings.maybeWhen(
    data: (data) => data.telemetryOptIn,
    orElse: () => false,
  );
}

@riverpod
bool offlineModeEnabled(OfflineModeEnabledRef ref) {
  final settings = ref.watch(appSettingsControllerProvider);
  return settings.maybeWhen(
    data: (data) => data.offlineModeEnabled,
    orElse: () => true,
  );
}
