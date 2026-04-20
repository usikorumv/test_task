part of 'detail_bloc.dart';

@freezed
abstract class DetailState with _$DetailState {
  const factory DetailState({
    required String newsId,
    @Default(false) bool isFavorite,
    String? errorMessage,
  }) = _DetailState;

  factory DetailState.initial({required String newsId}) =>
      DetailState(newsId: newsId);
}
