import 'package:clean_practice/features/daily_news/data/data_source/local/app_database.dart';
import 'package:clean_practice/features/daily_news/data/data_source/remote/news_api_service.dart';
import 'package:clean_practice/core/constants/constant.dart';
import 'package:clean_practice/features/daily_news/data/repository/article_repostiory_impl.dart';
import 'package:clean_practice/features/daily_news/domain/repository/article_repository.dart';
import 'package:clean_practice/features/daily_news/domain/use_cases/get_article_usecase.dart';
import 'package:clean_practice/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  final dio = Dio(BaseOptions());
  dio.interceptors.add(
    LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ),
  );

  final database = await $FloorAppDatabase
      .databaseBuilder('app_database.db')
      .build();
  sl.registerSingleton<AppDatabase>(database);
  sl.registerSingleton<Dio>(dio);
  sl.registerSingleton<NewsApiService>(
    NewsApiService(dio, baseUrl: newsAPIBaseUrl),
  );
  sl.registerSingleton<ArticalRepository>(ArticleRepositoryImpl(sl()));
  sl.registerSingleton<GetArticleUsecase>(GetArticleUsecase(sl()));
  sl.registerFactory<RemoteArticleBloc>(() => RemoteArticleBloc(sl()));
}
