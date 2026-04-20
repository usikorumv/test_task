// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_api_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NewsApiResponseModel _$NewsApiResponseModelFromJson(
  Map<String, dynamic> json,
) => _NewsApiResponseModel(
  status: json['status'] as String?,
  totalResults: (json['totalResults'] as num?)?.toInt(),
  articles: (json['articles'] as List<dynamic>?)
      ?.map((e) => NewsApiArticleModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NewsApiResponseModelToJson(
  _NewsApiResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'totalResults': instance.totalResults,
  'articles': instance.articles,
};

_NewsApiArticleModel _$NewsApiArticleModelFromJson(Map<String, dynamic> json) =>
    _NewsApiArticleModel(
      source: json['source'] == null
          ? null
          : NewsApiSourceModel.fromJson(json['source'] as Map<String, dynamic>),
      author: json['author'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      url: json['url'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] as String?,
      content: json['content'] as String?,
    );

Map<String, dynamic> _$NewsApiArticleModelToJson(
  _NewsApiArticleModel instance,
) => <String, dynamic>{
  'source': instance.source,
  'author': instance.author,
  'title': instance.title,
  'description': instance.description,
  'url': instance.url,
  'urlToImage': instance.urlToImage,
  'publishedAt': instance.publishedAt,
  'content': instance.content,
};

_NewsApiSourceModel _$NewsApiSourceModelFromJson(Map<String, dynamic> json) =>
    _NewsApiSourceModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$NewsApiSourceModelToJson(_NewsApiSourceModel instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
