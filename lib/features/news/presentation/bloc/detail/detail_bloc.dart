import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/core/constants/error_codes.dart';
import 'package:test_task/features/news/domain/repositories/news_repository.dart';

part 'detail_bloc.freezed.dart';
part 'detail_event.dart';
part 'detail_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final INewsRepository _repository;

  StreamSubscription<Set<String>>? _favoriteIdsSubscription;

  DetailBloc(String newsId, this._repository)
    : super(DetailState.initial(newsId: newsId)) {
    on<_Started>(_onStarted);
    on<_FavoriteToggled>(_onFavoriteToggled);
    on<_FavoriteIdsUpdated>(_onFavoriteIdsUpdated);
  }

  Future<void> _onStarted(_Started event, Emitter<DetailState> emit) async {
    await _favoriteIdsSubscription?.cancel();
    _favoriteIdsSubscription = _repository.watchFavoriteIds().listen((ids) {
      add(DetailEvent.favoriteIdsUpdated(ids));
    });
  }

  Future<void> _onFavoriteToggled(
    _FavoriteToggled event,
    Emitter<DetailState> emit,
  ) async {
    try {
      await _repository.toggleFavorite(newsId: state.newsId);
    } on Exception {
      emit(state.copyWith(errorMessage: ErrorCodes.generic));
    }
  }

  void _onFavoriteIdsUpdated(
    _FavoriteIdsUpdated event,
    Emitter<DetailState> emit,
  ) {
    emit(
      state.copyWith(
        isFavorite: event.ids.contains(state.newsId),
        errorMessage: null,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _favoriteIdsSubscription?.cancel();
    return super.close();
  }
}
