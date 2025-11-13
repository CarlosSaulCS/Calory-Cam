import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import '../observability/app_logger.dart';
import '../settings/app_settings_providers.dart';

final secureDatabaseProvider = FutureProvider<Database>((ref) async {
  final logger = ref.watch(appLoggerProvider);
  final settingsNotifier = ref.read(appSettingsControllerProvider.notifier);
  final encryptionKey = await settingsNotifier.ensureEncryptionKey();

  final directory = await getApplicationDocumentsDirectory();
  final path = p.join(directory.path, 'app_life.db');

  final database = await openDatabase(
    path,
    password: encryptionKey,
    version: 1,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE meal_logs (
          id TEXT PRIMARY KEY,
          payload TEXT NOT NULL,
          created_at INTEGER NOT NULL
        );
      ''');
    },
  );

  logger.info('Encrypted database opened at $path');
  return database;
});
