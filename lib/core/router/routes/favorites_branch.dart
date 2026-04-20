import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task/core/constants/route_constants.dart';
import 'package:test_task/core/di/injection_container.dart';
import 'package:test_task/core/router/routes/news_detail_route_builder.dart';
import 'package:test_task/features/news/presentation/bloc/favorites/favorites_bloc.dart';
import 'package:test_task/features/news/presentation/screens/news_favorite_screen.dart';

StatefulShellBranch buildFavoritesBranch() {
  return StatefulShellBranch(
    routes: [
      GoRoute(
        path: RouteConstants.favoritesPath,
        name: RouteConstants.favoritesName,
        pageBuilder: (context, state) => NoTransitionPage(
          child: BlocProvider(
            create: (_) => di<FavoritesBloc>(),
            child: const NewsFavoriteScreen(),
          ),
        ),
        routes: [
          buildNewsDetailRoute(
            routeName: RouteConstants.favoritesDetailName,
            invalidRedirectPath: RouteConstants.favoritesPath,
          ),
        ],
      ),
    ],
  );
}
