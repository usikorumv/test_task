import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/core/constants/error_codes.dart';
import 'package:test_task/features/news/domain/entities/news.dart';
import 'package:test_task/features/news/domain/repositories/news_repository.dart';

part 'favorites_bloc.freezed.dart';
part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final INewsRepository _repository;

  StreamSubscription<List<News>>? _favoriteNewsSubscription;
  StreamSubscription<Set<String>>? _favoriteIdsSubscription;

  FavoritesBloc(this._repository) : super(FavoritesState.initial()) {
    on<_Started>(_onStarted);
    on<_FavoriteNewsUpdated>(_onFavoriteNewsUpdated);
    on<_FavoriteIdsUpdated>(_onFavoriteIdsUpdated);
    on<_FavoriteToggled>(_onFavoriteToggled);
  }

  Future<void> _onStarted(_Started event, Emitter<FavoritesState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    await _favoriteNewsSubscription?.cancel();
    await _favoriteIdsSubscription?.cancel();

    _favoriteNewsSubscription = _repository.watchFavoriteNews().listen((items) {
      add(FavoritesEvent.favoriteNewsUpdated(items));
    });

    _favoriteIdsSubscription = _repository.watchFavoriteIds().listen((ids) {
      add(FavoritesEvent.favoriteIdsUpdated(ids));
    });
  }

  void _onFavoriteNewsUpdated(
    _FavoriteNewsUpdated event,
    Emitter<FavoritesState> emit,
  ) {
    emit(
      state.copyWith(
        favorites: event.items,
        isLoading: false,
        errorMessage: null,
      ),
    );
  }

  void _onFavoriteIdsUpdated(
    _FavoriteIdsUpdated event,
    Emitter<FavoritesState> emit,
  ) {
    emit(state.copyWith(favoriteIds: event.ids));
  }

  Future<void> _onFavoriteToggled(
    _FavoriteToggled event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      await _repository.toggleFavorite(newsId: event.newsId);
    } on Exception {
      emit(state.copyWith(errorMessage: ErrorCodes.generic));
    }
  }

  @override
  Future<void> close() async {
    await _favoriteNewsSubscription?.cancel();
    await _favoriteIdsSubscription?.cancel();
    return super.close();
  }
}
