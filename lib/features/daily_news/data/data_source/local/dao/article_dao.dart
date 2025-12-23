import 'package:clean_practice/features/daily_news/data/models/articel.dart';
import 'package:floor/floor.dart';

@dao
abstract class ArticleDao {
  @Insert()
  Future<void> insertArticle(ArticalModel article);

  @delete
  Future<void> deleteArticle(ArticalModel articleModel);

  @Query('SELECT * FROM articles')
  Future<List<ArticalModel>> getArticles();
}
