import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task/core/constants/route_constants.dart';
import 'package:test_task/core/di/injection_container.dart';
import 'package:test_task/core/router/routes/news_detail_route_builder.dart';
import 'package:test_task/features/news/presentation/bloc/overview/overview_bloc.dart';
import 'package:test_task/features/news/presentation/screens/news_overview_screen.dart';

StatefulShellBranch buildOverviewBranch() {
  return StatefulShellBranch(
    routes: [
      GoRoute(
        path: RouteConstants.overviewPath,
        name: RouteConstants.overviewName,
        pageBuilder: (context, state) => NoTransitionPage(
          child: BlocProvider(
            create: (_) => di<OverviewBloc>(),
            child: const NewsOverviewScreen(),
          ),
        ),
        routes: [
          buildNewsDetailRoute(
            routeName: RouteConstants.newsDetailName,
            invalidRedirectPath: RouteConstants.overviewPath,
          ),
        ],
      ),
    ],
  );
}
