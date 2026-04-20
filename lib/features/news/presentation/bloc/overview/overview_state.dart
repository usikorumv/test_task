part of 'overview_bloc.dart';

@freezed
abstract class OverviewState with _$OverviewState {
  const factory OverviewState({
    @Default(<News>[]) List<News> news,
    @Default(<String>{}) Set<String> favoriteIds,
    NewsCategoryEnum? selectedCategory,
    @Default('') String searchQuery,
    @Default(false) bool isLoading,
    @Default(false) bool isOffline,
    String? errorMessage,
  }) = _OverviewState;

  factory OverviewState.initial() => const OverviewState();
}
