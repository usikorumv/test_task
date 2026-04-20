import 'package:test_task/features/news/domain/entities/news.dart';

abstract class INewsRepository {
  Future<List<News>> getNews({String? category, String? query});

  Future<List<News>> getFavoriteNews();

  Stream<Set<String>> watchFavoriteIds();

  Stream<List<News>> watchFavoriteNews();

  Future<void> toggleFavorite({required String newsId});

  Future<bool> isFavorite({required String newsId});
}
