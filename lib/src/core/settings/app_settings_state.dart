import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppSettingsState extends Equatable {
  const AppSettingsState({
    this.themeMode = ThemeMode.system,
    this.locale = const Locale('es', 'MX'),
    this.telemetryOptIn = false,
    this.offlineModeEnabled = true,
    this.lastSync,
  });

  final ThemeMode themeMode;
  final Locale locale;
  final bool telemetryOptIn;
  final bool offlineModeEnabled;
  final DateTime? lastSync;

  AppSettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    bool? telemetryOptIn,
    bool? offlineModeEnabled,
    DateTime? lastSync,
  }) {
    return AppSettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      telemetryOptIn: telemetryOptIn ?? this.telemetryOptIn,
      offlineModeEnabled: offlineModeEnabled ?? this.offlineModeEnabled,
      lastSync: lastSync ?? this.lastSync,
    );
  }

  @override
  List<Object?> get props => [
        themeMode,
        locale,
        telemetryOptIn,
        offlineModeEnabled,
        lastSync,
      ];
}
