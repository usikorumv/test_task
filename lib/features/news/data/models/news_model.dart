import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test_task/features/news/domain/entities/news.dart';

part 'news_model.freezed.dart';
part 'news_model.g.dart';

@freezed
abstract class NewsModel with _$NewsModel {
  const factory NewsModel({
    required String id,
    required String category,


    required String title,
    required String subtitle,
    required String imageUrl,
    required String source,
    required DateTime publishedAt,
    required String content,
    required String url,
  }) = _NewsModel;

  factory NewsModel.fromJson(Map<String, dynamic> json) =>
      _$NewsModelFromJson(json);
}

extension NewsModelMapper on NewsModel {
  News toEntity() {
    return News(
      id: id,
      category: category,
      title: title,
      subtitle: subtitle,
      imageUrl: imageUrl,
      source: source,
      publishedAt: publishedAt,
      content: content,
      url: url,
    );
  }
}
