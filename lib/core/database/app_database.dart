import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:test_task/features/news/data/models/news_feed_scope.dart';
import 'package:test_task/features/news/data/models/news_model.dart';

part 'news_table.dart';
part 'news_dao.dart';
part 'app_database.g.dart';

@DriftDatabase(tables: [NewsTable], daos: [NewsDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
    : super(
        driftDatabase(
          name: 'news_app.sqlite',
          native: const DriftNativeOptions(),
        ),
      );

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await customStatement(
          'ALTER TABLE news_table ADD COLUMN is_favorite_only INTEGER NOT NULL DEFAULT 0',
        );
      }
      if (from < 3) {
        await customStatement(
          "ALTER TABLE news_table ADD COLUMN scope_key TEXT NOT NULL DEFAULT 'home'",
        );
      }
    },
  );
}
