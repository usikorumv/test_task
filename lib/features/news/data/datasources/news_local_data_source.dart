import 'package:test_task/core/database/app_database.dart';
import 'package:test_task/features/news/data/models/news_feed_scope.dart';
import 'package:test_task/features/news/data/models/news_model.dart';

abstract class INewsLocalDataSource {
  Future<void> upsertNews(
    List<NewsModel> items, {
    required NewsFeedScope scope,
    String? category,
  });

  Future<void> replaceFeedSnapshot(
    List<NewsModel> items, {
    required NewsFeedScope scope,
    String? category,
  });

  Future<List<NewsModel>> getNews({String? category, String? query});

  Future<List<NewsModel>> getFavoriteNews();

  Stream<Set<String>> watchFavoriteIds();

  Stream<List<NewsModel>> watchFavoriteNews();

  Future<void> toggleFavorite(String newsId);

  Future<bool> isFavorite(String newsId);
}

class NewsLocalDataSourceImpl implements INewsLocalDataSource {
  final NewsDao _dao;

  NewsLocalDataSourceImpl(this._dao);

  @override
  Future<void> upsertNews(
    List<NewsModel> items, {
    required NewsFeedScope scope,
    String? category,
  }) {
    return _dao.upsertNews(items, scope: scope, categoryFilter: category);
  }

  @override
  Future<void> replaceFeedSnapshot(
    List<NewsModel> items, {
    required NewsFeedScope scope,
    String? category,
  }) {
    return _dao.replaceFeedSnapshot(
      items,
      scope: scope,
      categoryFilter: category,
    );
  }

  @override
  Future<List<NewsModel>> getNews({String? category, String? query}) {
    return _dao.getNews(categoryFilter: category, query: query);
  }

  @override
  Future<List<NewsModel>> getFavoriteNews() => _dao.getFavoriteNews();

  @override
  Stream<Set<String>> watchFavoriteIds() => _dao.watchFavoriteIds();

  @override
  Stream<List<NewsModel>> watchFavoriteNews() => _dao.watchFavoriteNews();

  @override
  Future<void> toggleFavorite(String newsId) => _dao.toggleFavorite(newsId);

  @override
  Future<bool> isFavorite(String newsId) => _dao.isFavorite(newsId);
}
