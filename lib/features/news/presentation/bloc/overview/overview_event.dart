part of 'overview_bloc.dart';

@freezed
abstract class OverviewEvent with _$OverviewEvent {
  const factory OverviewEvent.started() = _Started;

  const factory OverviewEvent.refreshed() = _Refreshed;

  const factory OverviewEvent.searchQueryChanged(String query) =
      _SearchQueryChanged;

  const factory OverviewEvent.categorySelected(NewsCategoryEnum? category) =
      _CategorySelected;

  const factory OverviewEvent.loadRequested({
    required NewsCategoryEnum? category,
    @Default('') String query,
    @Default(true) bool withLoading,
  }) = _LoadRequested;

  const factory OverviewEvent.favoriteToggled(String newsId) = _FavoriteToggled;

  const factory OverviewEvent.favoriteIdsUpdated(Set<String> ids) =
      _FavoriteIdsUpdated;
}
