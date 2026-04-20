part of 'favorites_bloc.dart';

@freezed
abstract class FavoritesEvent with _$FavoritesEvent {
  const factory FavoritesEvent.started() = _Started;

  const factory FavoritesEvent.favoriteNewsUpdated(List<News> items) =
      _FavoriteNewsUpdated;

  const factory FavoritesEvent.favoriteIdsUpdated(Set<String> ids) =
      _FavoriteIdsUpdated;

  const factory FavoritesEvent.favoriteToggled(String newsId) =
      _FavoriteToggled;
}
