part of 'app_database.dart';

@DriftAccessor(tables: [NewsTable])
class NewsDao extends DatabaseAccessor<AppDatabase> with _$NewsDaoMixin {
  NewsDao(super.db);

  Future<void> upsertNews(
    List<NewsModel> items, {
    required NewsFeedScope scope,
    String? categoryFilter,
  }) async {
    if (items.isEmpty) {
      return;
    }

    await transaction(() async {
      final scopeKey = scope.key(category: categoryFilter);
      final ids = items.map((item) => item.id).toList(growable: false);
      final existingById = <String, NewsTableData>{};

      final existing = await (select(
        newsTable,
      )..where((tbl) => tbl.id.isIn(ids))).get();
      for (final row in existing) {
        existingById[row.id] = row;
      }

      await batch((batch) {
        batch.insertAll(
          newsTable,
          items
              .map(
                (item) => _toCompanion(
                  item,
                  scopeKey: scopeKey,
                  isFavorite: existingById[item.id]?.isFavorite ?? false,
                  isFavoriteOnly:
                      existingById[item.id]?.isFavoriteOnly ?? false,
                ),
              )
              .toList(),
          mode: InsertMode.insertOrReplace,
        );
      });
    });
  }

  Future<void> replaceFeedSnapshot(
    List<NewsModel> items, {
    required NewsFeedScope scope,
    String? categoryFilter,
  }) async {
    await transaction(() async {
      final scopeKey = scope.key(category: categoryFilter);
      final now = DateTime.now();
      final ids = items.map((item) => item.id).toSet();
      final existingById = <String, NewsTableData>{};

      if (ids.isNotEmpty) {
        final existing = await (select(
          newsTable,
        )..where((tbl) => tbl.id.isIn(ids))).get();
        for (final row in existing) {
          existingById[row.id] = row;
        }
      }

      final scopeRows = await _getScopedRows(scopeKey: scopeKey);

      for (final row in scopeRows) {
        if (ids.contains(row.id)) {
          continue;
        }

        if (row.isFavorite) {
          await (update(
            newsTable,
          )..where((tbl) => tbl.id.equals(row.id))).write(
            NewsTableCompanion(
              isFavoriteOnly: const Value(true),
              updatedAt: Value(now),
            ),
          );
          continue;
        }

        await (delete(newsTable)..where((tbl) => tbl.id.equals(row.id))).go();
      }

      if (items.isEmpty) {
        return;
      }

      await batch((batch) {
        batch.insertAll(
          newsTable,
          items
              .map(
                (item) => _toCompanion(
                  item,
                  scopeKey: scopeKey,
                  isFavorite: existingById[item.id]?.isFavorite ?? false,
                  isFavoriteOnly: false,
                ),
              )
              .toList(),
          mode: InsertMode.insertOrReplace,
        );
      });
    });
  }

  Future<List<NewsModel>> getNews({
    String? categoryFilter,
    String? query,
  }) async {
    final scope = (categoryFilter != null && categoryFilter.isNotEmpty)
        ? NewsFeedScope.category
        : NewsFeedScope.home;
    final scopeKey = scope.key(category: categoryFilter);

    final selectQuery = select(newsTable)
      ..where((tbl) => tbl.isFavoriteOnly.equals(false))
      ..where((tbl) => tbl.scopeKey.equals(scopeKey));
    selectQuery.orderBy([
      (tbl) =>
          OrderingTerm(expression: tbl.publishedAt, mode: OrderingMode.desc),
    ]);

    final rows = await selectQuery.get();
    final items = rows.map(_toModel).toList();

    final normalizedQuery = query?.trim().toLowerCase() ?? '';
    if (normalizedQuery.isEmpty) {
      return items;
    }

    return items.where((item) {
      final title = item.title.toLowerCase();
      final subtitle = item.subtitle.toLowerCase();
      final content = item.content.toLowerCase();
      return title.contains(normalizedQuery) ||
          subtitle.contains(normalizedQuery) ||
          content.contains(normalizedQuery);
    }).toList();
  }

  Future<List<NewsModel>> getFavoriteNews() async {
    final query = select(newsTable)
      ..where((tbl) => tbl.isFavorite.equals(true))
      ..orderBy([
        (tbl) =>
            OrderingTerm(expression: tbl.publishedAt, mode: OrderingMode.desc),
      ]);

    final rows = await query.get();
    return rows.map(_toModel).toList();
  }

  Stream<Set<String>> watchFavoriteIds() {
    final query = select(newsTable)
      ..where((tbl) => tbl.isFavorite.equals(true));
    return query.watch().map((rows) => rows.map((row) => row.id).toSet());
  }

  Stream<List<NewsModel>> watchFavoriteNews() {
    final query = select(newsTable)
      ..where((tbl) => tbl.isFavorite.equals(true))
      ..orderBy([
        (tbl) =>
            OrderingTerm(expression: tbl.publishedAt, mode: OrderingMode.desc),
      ]);

    return query.watch().map((rows) => rows.map(_toModel).toList());
  }

  Future<void> toggleFavorite(String newsId) async {
    final row = await (select(
      newsTable,
    )..where((tbl) => tbl.id.equals(newsId))).getSingleOrNull();
    if (row == null) {
      return;
    }

    final nextIsFavorite = !row.isFavorite;
    if (!nextIsFavorite && row.isFavoriteOnly) {
      await (delete(newsTable)..where((tbl) => tbl.id.equals(newsId))).go();
      return;
    }

    await (update(newsTable)..where((tbl) => tbl.id.equals(newsId))).write(
      NewsTableCompanion(
        isFavorite: Value(nextIsFavorite),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<bool> isFavorite(String newsId) async {
    final row = await (select(
      newsTable,
    )..where((tbl) => tbl.id.equals(newsId))).getSingleOrNull();
    return row?.isFavorite ?? false;
  }

  NewsTableCompanion _toCompanion(
    NewsModel item, {
    required String scopeKey,
    required bool isFavorite,
    bool isFavoriteOnly = false,
  }) {
    return NewsTableCompanion(
      id: Value(item.id),
      scopeKey: Value(scopeKey),
      category: Value(item.category),
      title: Value(item.title),
      subtitle: Value(item.subtitle),
      imageUrl: Value(item.imageUrl),
      source: Value(item.source),
      publishedAt: Value(item.publishedAt),
      content: Value(item.content),
      url: Value(item.url),
      isFavorite: Value(isFavorite),
      isFavoriteOnly: Value(isFavoriteOnly),
      updatedAt: Value(DateTime.now()),
    );
  }

  Future<List<NewsTableData>> _getScopedRows({required String scopeKey}) {
    final query = select(newsTable)
      ..where((tbl) => tbl.scopeKey.equals(scopeKey));
    return query.get();
  }

  NewsModel _toModel(NewsTableData row) {
    return NewsModel(
      id: row.id,
      category: row.category,
      title: row.title,
      subtitle: row.subtitle,
      imageUrl: row.imageUrl,
      source: row.source,
      publishedAt: row.publishedAt,
      content: row.content,
      url: row.url,
    );
  }
}
