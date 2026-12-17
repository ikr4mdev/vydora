import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/core/database/app_database.dart';

late AppDatabase database;

void main() {
  setUp(() {
    database = AppDatabase.forTesting(
      NativeDatabase.memory(),
    );
  });

  tearDown(() async {
    await database.close();
  });

  test('database opens successfully', () {
    expect(database, isNotNull);
  });

  test('inserts and retrieves a bookmark', () async {
    await database
        .into(database.bookmarksTable)
        .insert(
          BookmarksTableCompanion.insert(
            title: "GitHub",
            url: "https://github.com",
          ),
        );

    final bookmarks = await database.select(database.bookmarksTable).get();

    expect(bookmarks.length, 1);
    expect(bookmarks.first.title, "GitHub");
    expect(bookmarks.first.url, "https://github.com");
  });
}
