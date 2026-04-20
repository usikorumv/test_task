import 'package:freezed_annotation/freezed_annotation.dart';

part 'news_api_models.freezed.dart';
part 'news_api_models.g.dart';

@freezed
abstract class NewsApiResponseModel with _$NewsApiResponseModel {
  const factory NewsApiResponseModel({
    String? status,
    int? totalResults,
    List<NewsApiArticleModel>? articles,
  }) = _NewsApiResponseModel;

  factory NewsApiResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NewsApiResponseModelFromJson(json);
}

@freezed
abstract class NewsApiArticleModel with _$NewsApiArticleModel {
  const factory NewsApiArticleModel({
    NewsApiSourceModel? source,
    String? author,
    String? title,
    String? description,
    String? url,
    String? urlToImage,
    String? publishedAt,
    String? content,

  }) = _NewsApiArticleModel;

  factory NewsApiArticleModel.fromJson(Map<String, dynamic> json)
  =>_$NewsApiArticleModelFromJson(json);
}

@freezed
abstract class NewsApiSourceModel with _$NewsApiSourceModel {
  const factory NewsApiSourceModel({String? id, String? name}) =
      _NewsApiSourceModel;

  factory NewsApiSourceModel.fromJson(Map<String, dynamic> json) =>
      _$NewsApiSourceModelFromJson(json);
}
