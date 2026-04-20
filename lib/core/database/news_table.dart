part of 'app_database.dart';

class NewsTable extends Table {
  TextColumn get id => text()();
  TextColumn get scopeKey => text().withDefault(const Constant('home'))();
  TextColumn get category => text()();
  TextColumn get title => text()();
  TextColumn get subtitle => text()();
  TextColumn get imageUrl => text()();
  TextColumn get source => text()();
  DateTimeColumn get publishedAt => dateTime()();
  TextColumn get content => text()();
  TextColumn get url => text()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  BoolColumn get isFavoriteOnly =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
