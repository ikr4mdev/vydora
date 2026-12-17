import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'tables/bookmarks_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [BookmarksTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase.forTesting(super.executor);
  AppDatabase()
    : super(
        driftDatabase(
          name: 'vydora_database',
          native: const DriftNativeOptions(
            databaseDirectory: getApplicationSupportDirectory,
          ),
        ),
      );

  @override
  int get schemaVersion => 1;
}
