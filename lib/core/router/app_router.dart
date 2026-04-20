import 'package:go_router/go_router.dart';
import 'package:test_task/core/constants/route_constants.dart';
import 'package:test_task/core/router/news_shell_screen.dart';
import 'package:test_task/core/router/routes/favorites_branch.dart';
import 'package:test_task/core/router/routes/overview_branch.dart';

class AppRouter {
  final GoRouter router;

  AppRouter()
    : router = GoRouter(
        initialLocation: RouteConstants.overviewPath,
        routes: [
          StatefulShellRoute.indexedStack(
            builder: (context, state, navigationShell) {
              return NewsShellScreen(navigationShell: navigationShell);
            },
            branches: [buildOverviewBranch(), buildFavoritesBranch()],
          ),
        ],
      );
}
