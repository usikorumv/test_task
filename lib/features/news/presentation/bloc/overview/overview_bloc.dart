import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/core/constants/error_codes.dart';
import 'package:test_task/features/news/data/models/news_category_enum.dart';
import 'package:test_task/features/news/domain/entities/news.dart';
import 'package:test_task/features/news/domain/repositories/news_exceptions.dart';
import 'package:test_task/features/news/domain/repositories/news_repository.dart';

part 'overview_bloc.freezed.dart';
part 'overview_event.dart';
part 'overview_state.dart';

class OverviewBloc extends Bloc<OverviewEvent, OverviewState> {
  final INewsRepository _repository;

  StreamSubscription<Set<String>>? _favoriteIdsSubscription;
  Timer? _searchDebounceTimer;
  Completer<void>? _refreshCompleter;
  Object? _activeLoadMarker;

  OverviewBloc(this._repository) : super(OverviewState.initial()) {
    on<_Started>(_onStarted);
    on<_Refreshed>(_onRefreshed);
    on<_SearchQueryChanged>(_onSearchQueryChanged);
    on<_CategorySelected>(_onCategorySelected);
    on<_LoadRequested>(_onLoadRequested, transformer: restartable());
    on<_FavoriteToggled>(_onFavoriteToggled);
    on<_FavoriteIdsUpdated>(_onFavoriteIdsUpdated);
  }

  Future<void> refresh() {
    if (_refreshCompleter != null && !_refreshCompleter!.isCompleted) {
      return _refreshCompleter!.future;
    }

    _refreshCompleter = Completer<void>();
    add(const OverviewEvent.refreshed());
    return _refreshCompleter!.future;
  }

  Future<void> _onStarted(_Started event, Emitter<OverviewState> emit) async {
    await _favoriteIdsSubscription?.cancel();
    _favoriteIdsSubscription = _repository.watchFavoriteIds().listen((ids) {
      add(OverviewEvent.favoriteIdsUpdated(ids));
    });

    _queueLoadRequested(
      category: state.selectedCategory,
      query: state.searchQuery.trim(),
      withLoading: true,
    );
  }

  void _onRefreshed(_Refreshed event, Emitter<OverviewState> emit) {
    _queueLoadRequested(
      category: state.selectedCategory,
      query: state.searchQuery.trim(),
      withLoading: false,
    );
  }

  void _onSearchQueryChanged(
    _SearchQueryChanged event,
    Emitter<OverviewState> emit,
  ) {
    emit(
      state.copyWith(
        searchQuery: event.query,
        isOffline: false,
        errorMessage: null,
      ),
    );

    _searchDebounceTimer?.cancel();
    _searchDebounceTimer = Timer(const Duration(milliseconds: 450), () {
      _queueLoadRequested(
        category: state.selectedCategory,
        query: event.query.trim(),
        withLoading: true,
      );
    });
  }

  void _onCategorySelected(
    _CategorySelected event,
    Emitter<OverviewState> emit,
  ) {
    final query = state.searchQuery.trim();
    emit(
      state.copyWith(
        selectedCategory: event.category,
        isOffline: false,
        errorMessage: null,
      ),
    );

    _queueLoadRequested(
      category: event.category,
      query: query,
      withLoading: true,
    );
  }

  Future<void> _onFavoriteToggled(
    _FavoriteToggled event,
    Emitter<OverviewState> emit,
  ) async {
    try {
      await _repository.toggleFavorite(newsId: event.newsId);
    } on Exception {
      emit(state.copyWith(errorMessage: ErrorCodes.generic));
    }
  }

  void _onFavoriteIdsUpdated(
    _FavoriteIdsUpdated event,
    Emitter<OverviewState> emit,
  ) {
    emit(state.copyWith(favoriteIds: event.ids));
  }

  Future<void> _onLoadRequested(
    _LoadRequested event,
    Emitter<OverviewState> emit,
  ) async {
    final loadMarker = Object();
    _activeLoadMarker = loadMarker;
    final category = event.category;
    final normalizedQuery = event.query.trim();

    if (event.withLoading) {
      emit(
        state.copyWith(
          isLoading: true,
          selectedCategory: category,
          searchQuery: event.query,
          isOffline: false,
          errorMessage: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          selectedCategory: category,
          searchQuery: event.query,
          isOffline: false,
          errorMessage: null,
        ),
      );
    }

    try {
      final news = await _repository.getNews(
        category: category?.apiValue,
        query: normalizedQuery.isEmpty ? null : normalizedQuery,
      );
      if (emit.isDone) {
        return;
      }
      emit(
        state.copyWith(
          news: news,
          isLoading: false,
          selectedCategory: category,
          searchQuery: event.query,
          isOffline: false,
          errorMessage: null,
        ),
      );
    } on NewsOfflineException {
      if (emit.isDone) {
        return;
      }
      emit(
        state.copyWith(
          news: const <News>[],
          isLoading: false,
          selectedCategory: category,
          searchQuery: event.query,
          isOffline: true,
          errorMessage: ErrorCodes.offline,
        ),
      );
    } on NewsServerException {
      if (emit.isDone) {
        return;
      }
      emit(
        state.copyWith(
          isLoading: false,
          selectedCategory: category,
          searchQuery: event.query,
          isOffline: false,
          errorMessage: ErrorCodes.generic,
        ),
      );
    } on NewsUnknownException catch (_) {
      if (emit.isDone) {
        return;
      }
      emit(
        state.copyWith(
          isLoading: false,
          selectedCategory: category,
          searchQuery: event.query,
          isOffline: false,
          errorMessage: ErrorCodes.generic,
        ),
      );
    } on Exception {
      if (emit.isDone) {
        return;
      }
      emit(
        state.copyWith(
          isLoading: false,
          selectedCategory: category,
          searchQuery: event.query,
          isOffline: false,
          errorMessage: ErrorCodes.generic,
        ),
      );
    } finally {
      if (identical(_activeLoadMarker, loadMarker)) {
        _completeRefresh();
      }
    }
  }

  void _queueLoadRequested({
    required NewsCategoryEnum? category,
    required String query,
    required bool withLoading,
  }) {
    add(
      OverviewEvent.loadRequested(
        category: category,
        query: query,
        withLoading: withLoading,
      ),
    );
  }

  void _completeRefresh() {
    final completer = _refreshCompleter;
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
    _refreshCompleter = null;
  }

  @override
  Future<void> close() async {
    await _favoriteIdsSubscription?.cancel();
    _searchDebounceTimer?.cancel();
    _completeRefresh();
    return super.close();
  }
}
