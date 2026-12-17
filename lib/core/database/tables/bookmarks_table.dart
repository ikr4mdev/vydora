import 'package:drift/drift.dart';

class BookmarksTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 255)();
  TextColumn get url => text().unique()();
  TextColumn get faviconUrl => text().nullable().named('favicon_url')();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime).named('created_at')();
}
