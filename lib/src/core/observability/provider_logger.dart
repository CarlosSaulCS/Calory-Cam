import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_logger.dart';

class AppProviderLogger extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    final logger = container.read(appLoggerProvider);
    logger.fine('Provider ${provider.name ?? provider.runtimeType} updated');
  }
}
