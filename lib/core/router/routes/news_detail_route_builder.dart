import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task/core/constants/route_constants.dart';
import 'package:test_task/core/di/injection_container.dart';
import 'package:test_task/features/news/domain/entities/news.dart';
import 'package:test_task/features/news/presentation/bloc/detail/detail_bloc.dart';
import 'package:test_task/features/news/presentation/screens/news_detail_screen.dart';

GoRoute buildNewsDetailRoute({
  required String routeName,
  required String invalidRedirectPath,
}) {
  return GoRoute(
    path: RouteConstants.detailSubPath,
    name: routeName,
    redirect: (context, state) {
      if (state.extra is! News) {
        return invalidRedirectPath;
      }
      return null;
    },
    builder: (context, state) {
      final news = state.extra as News;
      return BlocProvider(
        create: (_) =>
            di<DetailBloc>(param1: news.id)..add(const DetailEvent.started()),
        child: NewsDetailScreen(news: news),
      );
    },
  );
}
