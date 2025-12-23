import 'package:clean_practice/core/resources/data_state.dart';
import 'package:clean_practice/core/usecase/usecase.dart';
import 'package:clean_practice/features/daily_news/domain/entities/article.dart';
import 'package:clean_practice/features/daily_news/domain/repository/article_repository.dart';

class GetArticleUsecase
    implements UseCase<DataState<List<ArticleEntity>>, void> {
  final ArticalRepository repository;

  GetArticleUsecase(this.repository);

  @override
  Future<DataState<List<ArticleEntity>>> call({void params}) {
    return repository.getNewsArticles();
  }
}
