import 'package:clean_practice/core/resources/data_state.dart';
import 'package:clean_practice/features/daily_news/domain/entities/article.dart';

 abstract class ArticalRepository {
  Future<DataState<List<ArticleEntity>>> getNewsArticles();
}