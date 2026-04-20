part of 'detail_bloc.dart';

@freezed
abstract class DetailEvent with _$DetailEvent {
  const factory DetailEvent.started() = _Started;

  const factory DetailEvent.favoriteToggled() = _FavoriteToggled;

  const factory DetailEvent.favoriteIdsUpdated(Set<String> ids) =
      _FavoriteIdsUpdated;
}
