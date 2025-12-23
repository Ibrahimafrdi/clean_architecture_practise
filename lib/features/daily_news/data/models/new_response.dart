import 'package:clean_practice/features/daily_news/data/models/articel.dart';

class NewsResponse {
  final String? status;
  final int? totalResults;
  final List<ArticalModel> articles;

  NewsResponse({this.status, this.totalResults, required this.articles});

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: (json['articles'] as List)
          .map((e) => ArticalModel.fromJson(e))
          .toList(),
    );
  }
}
