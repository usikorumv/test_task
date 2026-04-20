enum NewsFeedScope { home, category }

extension NewsFeedScopeKey on NewsFeedScope {
  String key({String? category}) {
    switch (this) {
      case NewsFeedScope.home:
        return 'home';
      case NewsFeedScope.category:
        final normalized = category?.trim().toLowerCase() ?? '';
        if (normalized.isEmpty) {
          throw ArgumentError('Category is required for category feed scope');
        }
        return 'category:$normalized';
    }
  }
}
