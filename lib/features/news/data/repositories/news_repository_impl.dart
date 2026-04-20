import 'package:dio/dio.dart';
import 'package:test_task/features/news/data/datasources/news_local_data_source.dart';
import 'package:test_task/features/news/data/datasources/news_remote_data_source.dart';
import 'package:test_task/features/news/data/models/news_feed_scope.dart';
import 'package:test_task/features/news/data/models/news_model.dart';
import 'package:test_task/features/news/domain/entities/news.dart';
import 'package:test_task/features/news/domain/repositories/news_exceptions.dart';
import 'package:test_task/features/news/domain/repositories/news_repository.dart';

class NewsRepositoryImpl implements INewsRepository {
  final INewsRemoteDataSource _remoteDataSource;
  final INewsLocalDataSource _localDataSource;
  late final Stream<Set<String>> _favoriteIdsStream = _localDataSource
      .watchFavoriteIds()
      .map((ids) => Set<String>.unmodifiable(ids))
      .distinct(_sameFavoriteIds)
      .asBroadcastStream();

  NewsRepositoryImpl(this._remoteDataSource, this._localDataSource);

  static bool _sameFavoriteIds(Set<String> previous, Set<String> next) {
    return previous.length == next.length && previous.containsAll(next);
  }

  @override
  Future<List<News>> getNews({String? category, String? query}) async {
    final normalizedQuery = query?.trim();
    final hasQuery = normalizedQuery != null && normalizedQuery.isNotEmpty;
    final hasCategory = category != null && category.isNotEmpty;

    try {
      final remoteItems = await _remoteDataSource.getNews(
        category: category,
        query: normalizedQuery,
      );
      if (hasQuery) {
        await _localDataSource.upsertNews(
          remoteItems,
          scope: hasCategory ? NewsFeedScope.category : NewsFeedScope.home,
          category: category,
        );
        return remoteItems.map((model) => model.toEntity()).toList();
      }
      await _localDataSource.replaceFeedSnapshot(
        remoteItems,
        scope: hasCategory ? NewsFeedScope.category : NewsFeedScope.home,
        category: category,
      );
      final localItems = await _localDataSource.getNews(
        category: category,
        query: normalizedQuery,
      );
      return localItems.map((model) => model.toEntity()).toList();
    } on DioException catch (error) {
      if (error.response != null) {
        throw const NewsServerException();
      }
      if (error.type == DioExceptionType.connectionError) {
        final cachedItems = await _localDataSource.getNews(
          category: category,
          query: normalizedQuery,
        );
        if (cachedItems.isNotEmpty) {
          return cachedItems.map((model) => model.toEntity()).toList();
        }
        throw const NewsOfflineException();
      }

      throw const NewsUnknownException();
    } on NewsException {
      rethrow;
    } on Exception {
      throw const NewsUnknownException();
    }
  }

  @override
  Future<List<News>> getFavoriteNews() async {
    final favorites = await _localDataSource.getFavoriteNews();
    return favorites.map((model) => model.toEntity()).toList();
  }

  @override
  Stream<Set<String>> watchFavoriteIds() {
    return _favoriteIdsStream;
  }

  @override
  Stream<List<News>> watchFavoriteNews() {
    return _localDataSource.watchFavoriteNews().map(
      (items) => items.map((model) => model.toEntity()).toList(),
    );
  }

  @override
  Future<void> toggleFavorite({required String newsId}) {
    return _localDataSource.toggleFavorite(newsId);
  }

  @override
  Future<bool> isFavorite({required String newsId}) {
    return _localDataSource.isFavorite(newsId);
  }
}
