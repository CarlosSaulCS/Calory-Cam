// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$themeModeHash() => r'a968711f440e86cbd50e597913320449e6610e70';

/// See also [themeMode].
@ProviderFor(themeMode)
final themeModeProvider = AutoDisposeProvider<ThemeMode>.internal(
  themeMode,
  name: r'themeModeProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$themeModeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ThemeModeRef = AutoDisposeProviderRef<ThemeMode>;
String _$appLocaleHash() => r'eba8b774c375c1383333c4c549645e1f259b6555';

/// See also [appLocale].
@ProviderFor(appLocale)
final appLocaleProvider = AutoDisposeProvider<Locale?>.internal(
  appLocale,
  name: r'appLocaleProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$appLocaleHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppLocaleRef = AutoDisposeProviderRef<Locale?>;
String _$supportedLocalesHash() => r'10b710a897404a73438b6adadc05bf8032ef912c';

/// See also [supportedLocales].
@ProviderFor(supportedLocales)
final supportedLocalesProvider = AutoDisposeProvider<List<Locale>>.internal(
  supportedLocales,
  name: r'supportedLocalesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$supportedLocalesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SupportedLocalesRef = AutoDisposeProviderRef<List<Locale>>;
String _$telemetryOptInHash() => r'209dc50717f8a61e6fcceb0745d1b752eef7bb4a';

/// See also [telemetryOptIn].
@ProviderFor(telemetryOptIn)
final telemetryOptInProvider = AutoDisposeProvider<bool>.internal(
  telemetryOptIn,
  name: r'telemetryOptInProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$telemetryOptInHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TelemetryOptInRef = AutoDisposeProviderRef<bool>;
String _$offlineModeEnabledHash() =>
    r'67bbd181394ec2e0ac62e3eae285ccb5996960f1';

/// See also [offlineModeEnabled].
@ProviderFor(offlineModeEnabled)
final offlineModeEnabledProvider = AutoDisposeProvider<bool>.internal(
  offlineModeEnabled,
  name: r'offlineModeEnabledProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$offlineModeEnabledHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef OfflineModeEnabledRef = AutoDisposeProviderRef<bool>;
String _$appSettingsControllerHash() =>
    r'e0c9048a39122bd963ed4f94c2b2dc87afe1705c';

/// See also [AppSettingsController].
@ProviderFor(AppSettingsController)
final appSettingsControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      AppSettingsController,
      AppSettingsState
    >.internal(
      AppSettingsController.new,
      name: r'appSettingsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$appSettingsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$AppSettingsController = AutoDisposeAsyncNotifier<AppSettingsState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
