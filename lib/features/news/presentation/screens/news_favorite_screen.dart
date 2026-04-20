import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task/core/constants/error_codes.dart';
import 'package:test_task/core/constants/route_constants.dart';
import 'package:test_task/core/l10n/l10n_extension.dart';
import 'package:test_task/features/news/presentation/bloc/favorites/favorites_bloc.dart';
import 'package:test_task/features/news/presentation/widgets/news_list_view.dart';

class NewsFavoriteScreen extends StatefulWidget {
  const NewsFavoriteScreen({super.key});

  @override
  State<NewsFavoriteScreen> createState() => _NewsFavoriteScreenState();
}

class _NewsFavoriteScreenState extends State<NewsFavoriteScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesBloc>().add(const FavoritesEvent.started());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<FavoritesBloc, FavoritesState>(
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage &&
            current.errorMessage == ErrorCodes.generic,

        listener: (context, state) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(context.l10n.genericError)));
        },
        builder: (context, state) {
          if (state.isLoading && state.favorites.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.favorites.isEmpty) {
            return Center(
              child: Text(
                context.l10n.noFavorites,
                style: const TextStyle(fontSize: 18),
              ),
            );
          }

          return NewsListView(
            items: state.favorites,
            favoriteIds: state.favoriteIds,
            onTap: (news) {
              context.pushNamed(
                RouteConstants.favoritesDetailName,
                extra: news,
              );
            },
            onFavoriteTap: (newsId) {
              context.read<FavoritesBloc>().add(
                FavoritesEvent.favoriteToggled(newsId),
              );
            },
          );
        },
      ),
    );
  }
}
