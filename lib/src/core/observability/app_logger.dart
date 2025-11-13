import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';

final appLoggerProvider = Provider<Logger>((ref) {
  Logger.root.level = Level.INFO;
  Logger.root.onRecord.listen((record) {
    // Basic print logging for early development visibility.
    // Consider integrating a structured logger in production builds.
    // ignore: avoid_print
    print(
      '[${record.level.name}] ${record.time.toIso8601String()} ${record.loggerName}: ${record.message}',
    );
    if (record.error != null) {
      // ignore: avoid_print
      print(record.error);
    }
    if (record.stackTrace != null) {
      // ignore: avoid_print
      print(record.stackTrace);
    }
  });

  return Logger('AppLife');
});
