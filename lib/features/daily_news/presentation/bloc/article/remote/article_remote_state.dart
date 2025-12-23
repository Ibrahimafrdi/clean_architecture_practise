import 'package:clean_practice/features/daily_news/domain/entities/article.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

abstract class ArticleRemoteState extends Equatable {
  final List<ArticleEntity>? article;
  final DioException? error;

  const ArticleRemoteState({this.article, this.error});

  @override
  List<Object> get props => [article ?? const [], error ?? ''];
}

class RemoteArticleLoadingState extends ArticleRemoteState {
  const RemoteArticleLoadingState();
}

class RemoteArticleDone extends ArticleRemoteState {
  const RemoteArticleDone(List<ArticleEntity> articles)
    : super(article: articles);
}

class RemoteArticleError extends ArticleRemoteState {
  const RemoteArticleError(DioException error) : super(error: error);
}
