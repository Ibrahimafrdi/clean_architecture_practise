import 'dart:io';
import 'package:clean_practice/core/constants/constant.dart';
import 'package:clean_practice/core/resources/data_state.dart';
import 'package:clean_practice/features/daily_news/data/data_source/remote/news_api_service.dart';
import 'package:clean_practice/features/daily_news/domain/entities/article.dart';
import 'package:clean_practice/features/daily_news/domain/repository/article_repository.dart';
import 'package:dio/dio.dart';

class ArticleRepositoryImpl extends ArticalRepository {
  final NewsApiService _newsApiService;

  ArticleRepositoryImpl(this._newsApiService);

  @override
  Future<DataState<List<ArticleEntity>>> getNewsArticles() async {
    try {
      final response = await _newsApiService.getNewsArticles(
        apiKey: apikey,
        country: "us",
        category: "business",
      );

      final statusCode = response.response.statusCode;
      if (statusCode == HttpStatus.ok || statusCode == 200) {
        // Convert each ArticalModel → ArticleEntity
        final articles = response.data.articles
            .map((model) => model as ArticleEntity)
            .toList();

        return DataSuccess(articles);
      } else {
        return DataFailed(
          DioException(
            requestOptions: response.response.requestOptions,
            response: response.response,
            type: DioExceptionType.badResponse,
            error: 'Failed to fetch articles: $statusCode',
          ),
        );
      }
    } on DioException catch (e) {
      return DataFailed(e);
    } catch (e, st) {
      return DataFailed(
        DioException(
          requestOptions: RequestOptions(path: '/top-headlines'),
          error: e.toString(),
          type: DioExceptionType.unknown,
        ),
      );
    }
  }
}
