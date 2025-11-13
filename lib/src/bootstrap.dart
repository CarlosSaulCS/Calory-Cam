import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/bootstrap/app_startup.dart';
import 'core/observability/app_logger.dart';
import 'core/observability/provider_logger.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final container = ProviderContainer(
    observers: [AppProviderLogger()],
  );

  FlutterError.onError = (details) {
    container.read(appLoggerProvider).severe(
          details.exceptionAsString(),
          details.exception,
          details.stack,
        );
  };

  runZonedGuarded(
    () async {
      await container.read(appStartupProvider.future);

      runApp(
        UncontrolledProviderScope(
          container: container,
          child: const App(),
        ),
      );
    },
    (error, stackTrace) {
      container.read(appLoggerProvider).severe(
            'Uncaught bootstrap error',
            error,
            stackTrace,
          );
    },
  );
}
