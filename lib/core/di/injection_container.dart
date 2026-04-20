import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:test_task/core/database/app_database.dart';
import 'package:test_task/core/network/dio_client.dart';
import 'package:test_task/core/router/app_router.dart';
import 'package:test_task/features/news/data/datasources/news_local_data_source.dart';
import 'package:test_task/features/news/data/datasources/news_remote_data_source.dart';
import 'package:test_task/features/news/data/repositories/news_repository_impl.dart';
import 'package:test_task/features/news/domain/repositories/news_repository.dart';
import 'package:test_task/features/news/presentation/bloc/detail/detail_bloc.dart';
import 'package:test_task/features/news/presentation/bloc/favorites/favorites_bloc.dart';
import 'package:test_task/features/news/presentation/bloc/overview/overview_bloc.dart';

final di = GetIt.instance;

Future<void> configureDependencies() async {
  di.registerLazySingleton<DioClient>(DioClient.new);

  di.registerLazySingleton<Dio>(() => di<DioClient>().dio);
  di.registerLazySingleton<AppDatabase>(AppDatabase.new);
  di.registerLazySingleton<NewsDao>(() => NewsDao(di<AppDatabase>()));

  di.registerLazySingleton<INewsRemoteDataSource>(
    () => NewsRemoteDataSourceImpl(di<Dio>()),
  );
  di.registerLazySingleton<INewsLocalDataSource>(
    () => NewsLocalDataSourceImpl(di<NewsDao>()),
  );

  di.registerLazySingleton<INewsRepository>(
    () => NewsRepositoryImpl(
      di<INewsRemoteDataSource>(),
      di<INewsLocalDataSource>(),
    ),
  );

  di.registerFactory<OverviewBloc>(() => OverviewBloc(di<INewsRepository>()));

  di.registerFactory<FavoritesBloc>(() => FavoritesBloc(di<INewsRepository>()));

  di.registerFactoryParam<DetailBloc, String, void>(
    (newsId, _) => DetailBloc(newsId, di<INewsRepository>()),
  );

  di.registerLazySingleton<AppRouter>(AppRouter.new);
}
