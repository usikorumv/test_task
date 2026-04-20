import 'package:flutter/material.dart';
import 'package:test_task/features/news/domain/entities/news.dart';
import 'package:test_task/features/news/presentation/widgets/news_card.dart';

class NewsListView extends StatelessWidget {
  final List<News> items;
  final Set<String> favoriteIds;
  final ValueChanged<News> onTap;
  final ValueChanged<String> onFavoriteTap;
  final ScrollPhysics? physics;

  const NewsListView({
    required this.items,
    required this.favoriteIds,
    required this.onTap,
    required this.onFavoriteTap,
    this.physics,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(physics: physics,
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return NewsCard(
          news: item,
          onTap: () => onTap(item),
          showFavoriteButton: true,
          isFavorite: favoriteIds.contains(item.id),
          onFavoriteTap: () => onFavoriteTap(item.id),
        );
      },
    );
  }
}
