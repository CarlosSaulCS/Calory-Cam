import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_settings_state.dart';

class AppPreferencesRepository {
  AppPreferencesRepository(this._preferences, this._secureStorage);

  static const _themeModeKey = 'settings.themeMode';
  static const _localeKey = 'settings.locale';
  static const _telemetryKey = 'settings.telemetryOptIn';
  static const _offlineKey = 'settings.offlineMode';
  static const _lastSyncKey = 'settings.lastSync';
  static const _encryptionKey = 'settings.encryptionKey';

  final SharedPreferences _preferences;
  final FlutterSecureStorage _secureStorage;

  Future<AppSettingsState> load() async {
    final themeIndex = _preferences.getInt(_themeModeKey);
    final savedLocale = _preferences.getString(_localeKey);
    final telemetryOptIn = _preferences.getBool(_telemetryKey) ?? false;
    final offlineMode = _preferences.getBool(_offlineKey) ?? true;
    final lastSyncEpoch = _preferences.getInt(_lastSyncKey);

    final themeMode = themeIndex != null && themeIndex >= 0 && themeIndex < ThemeMode.values.length
        ? ThemeMode.values[themeIndex]
        : ThemeMode.system;

    final locale = _parseLocale(savedLocale) ?? const Locale('es', 'MX');
    final lastSync =
        lastSyncEpoch != null ? DateTime.fromMillisecondsSinceEpoch(lastSyncEpoch) : null;

    return AppSettingsState(
      themeMode: themeMode,
      locale: locale,
      telemetryOptIn: telemetryOptIn,
      offlineModeEnabled: offlineMode,
      lastSync: lastSync,
    );
  }

  Future<void> save(AppSettingsState state) async {
    await Future.wait([
      _preferences.setInt(_themeModeKey, state.themeMode.index),
      _preferences.setString(_localeKey, _localeToString(state.locale)),
      _preferences.setBool(_telemetryKey, state.telemetryOptIn),
      _preferences.setBool(_offlineKey, state.offlineModeEnabled),
      if (state.lastSync != null)
        _preferences.setInt(_lastSyncKey, state.lastSync!.millisecondsSinceEpoch)
      else
        _preferences.remove(_lastSyncKey),
    ]);
  }

  Future<void> updateLastSync(DateTime instant) async {
    await _preferences.setInt(_lastSyncKey, instant.millisecondsSinceEpoch);
  }

  Future<String> getOrCreateEncryptionKey() async {
    final existing = await _secureStorage.read(key: _encryptionKey);
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }

    final secureKey = _generateSecureKey();
    await _secureStorage.write(key: _encryptionKey, value: secureKey);
    return secureKey;
  }

  Future<void> clearEncryptionKey() async {
    await _secureStorage.delete(key: _encryptionKey);
  }

  String _localeToString(Locale locale) {
    if ((locale.countryCode ?? '').isEmpty) {
      return locale.languageCode;
    }
    return '${locale.languageCode}_${locale.countryCode}';
  }

  Locale? _parseLocale(String? stored) {
    if (stored == null || stored.isEmpty) {
      return null;
    }
    final parts = stored.split('_');
    if (parts.length == 1) {
      return Locale(parts[0]);
    }
    return Locale(parts[0], parts[1]);
  }

  String _generateSecureKey() {
    final random = Random.secure();
    final bytes = List<int>.generate(32, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }
}
