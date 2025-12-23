import 'package:clean_practice/core/resources/data_state.dart';
import 'package:clean_practice/features/daily_news/domain/entities/article.dart';
import 'package:clean_practice/features/daily_news/domain/use_cases/get_article_usecase.dart';
import 'package:clean_practice/features/daily_news/presentation/bloc/article/remote/article_remote_event.dart';
import 'package:clean_practice/features/daily_news/presentation/bloc/article/remote/article_remote_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RemoteArticleBloc extends Bloc<RemoteArticleEvent, ArticleRemoteState> {
  final GetArticleUsecase _getArticleUsecase;

  RemoteArticleBloc(this._getArticleUsecase)
    : super(RemoteArticleLoadingState()) {
    on<GetArticle>(_onGetArticle);
  }

  Future<void> _onGetArticle(
    GetArticle event,
    Emitter<ArticleRemoteState> emit,
  ) async {
    emit(RemoteArticleLoadingState());

    final DataState<List<ArticleEntity>> dataState = await _getArticleUsecase();

    if (dataState is DataSuccess<List<ArticleEntity>>) {
      final articles = dataState.data ?? <ArticleEntity>[];
      print('Articles fetched: ${articles.length}');
      emit(RemoteArticleDone(articles));
    } else if (dataState is DataFailed) {
      print('Error fetching articles: ${dataState.error}');
      emit(RemoteArticleError(dataState.error!));
    } else {
      emit(
        RemoteArticleError(
          DioException(
            requestOptions: RequestOptions(path: '/top-headlines'),
            error: 'Unknown error',
          ),
        ),
      );
    }
  }
}
