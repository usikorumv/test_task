part of 'favorites_bloc.dart';

@freezed
abstract class FavoritesState with _$FavoritesState {
  const factory FavoritesState({
    @Default(<News>[]) List<News> favorites,
    @Default(<String>{}) Set<String> favoriteIds,
    @Default(true) bool isLoading,
    String? errorMessage,
  }) = _FavoritesState;

  factory FavoritesState.initial() => const FavoritesState();
}
