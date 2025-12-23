import 'package:clean_practice/features/daily_news/domain/entities/article.dart';
import 'package:floor/floor.dart';

@Entity(tableName: 'articles', primaryKeys: ['id'])
class ArticalModel extends ArticleEntity {
  const ArticalModel({
    int? id,
    String? title,
    String? content,
    String? author,
    String? url,
    String? urlToImage,
    String? publishedAt,
    String? description,
  }) : super(
         id: id,
         title: title,
         content: content,
         author: author,
         url: url,
         urlToImage: urlToImage,
         publishedAt: publishedAt,
         description: description,
       );

  factory ArticalModel.fromJson(Map<String, dynamic> map) {
    return ArticalModel(
      id: map['id'] as int?,
      author: map['author']?.toString() ?? "",
      content: map['content']?.toString() ?? "",
      title: map['title']?.toString() ?? "",
      url: map['url']?.toString() ?? "",
      urlToImage: map['urlToImage']?.toString() ?? "",
      publishedAt: map['publishedAt']?.toString() ?? "",
      description: map['description']?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'author': author,
      'content': content,
      'title': title,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'description': description,
    };
  }
}
