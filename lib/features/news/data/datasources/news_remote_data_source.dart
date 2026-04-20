import 'package:dio/dio.dart';
import 'package:test_task/core/constants/app_constants.dart';
import 'package:test_task/features/news/data/models/news_api_models.dart';
import 'package:test_task/features/news/data/models/news_model.dart';

abstract class INewsRemoteDataSource {
  Future<List<NewsModel>> getNews({String? category, String? query});
}

class NewsRemoteDataSourceImpl implements INewsRemoteDataSource {
  final Dio _dio;

  NewsRemoteDataSourceImpl(this._dio);

  @override
  Future<List<NewsModel>> getNews({String? category, String? query}) async {
    final queryParameters = <String, dynamic>{};
    queryParameters['apiKey'] = AppConstants.newsApiKey;
    queryParameters['country'] = AppConstants.country;

    if (category != null && category.isNotEmpty) {
      queryParameters['category'] = category;
    }
    if (query != null && query.trim().isNotEmpty) {
      queryParameters['q'] = query.trim();
    }

    final response = await _dio.get<dynamic>(
      AppConstants.newsEndpoint,
      queryParameters: queryParameters,
    );

    return _parseNewsItems(response.data, requestedCategory: category);
  }

  List<NewsModel> _parseNewsItems(dynamic data, {String? requestedCategory}) {
    final rawMap = _toMap(data);
    if (rawMap == null) {
      return const <NewsModel>[];
    }

    final responseModel = NewsApiResponseModel.fromJson(rawMap);
    final status = _normalizeText(responseModel.status).toLowerCase();
    if (status != 'ok') {
      return const <NewsModel>[];
    }

    final category = _resolveCategory(requestedCategory);
    final models = <NewsModel>[];
    final articles = responseModel.articles ?? const <NewsApiArticleModel>[];
    for (final article in articles) {
      final mapped = _mapArticleToNews(article, category: category);
      if (mapped != null) {
        models.add(mapped);
      }
    }
    return models;
  }

  Map<String, dynamic>? _toMap(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }
    return null;
  }

  NewsModel? _mapArticleToNews(
    NewsApiArticleModel article, {
    required String category,
  }) {
    final title = _normalizeText(article.title);
    final url = _normalizeText(article.url);
    if (title.isEmpty || url.isEmpty) {
      return null;
    }

    final description = _normalizeText(article.description);
    final contentRaw = _normalizeText(article.content);
    final source = _normalizeText(article.source?.name);
    final publishedAtRaw = _normalizeText(article.publishedAt);
    final publishedAt =
        DateTime.tryParse(publishedAtRaw)?.toUtc() ?? DateTime.now().toUtc();

    return NewsModel(
      id: url,
      category: category,
      title: title,
      subtitle: description,
      imageUrl: _normalizeText(article.urlToImage),
      source: source,
      publishedAt: publishedAt,
      content: contentRaw.isEmpty ? description : contentRaw,
      url: url,
    );
  }

  String _normalizeText(String? value) {
    return value?.trim() ?? '';
  }

  String _resolveCategory(String? requestedCategory) {
    final normalized = requestedCategory?.trim().toLowerCase() ?? '';
    if (normalized.isEmpty) {
      return 'general';
    }
    return normalized;
  }
}
