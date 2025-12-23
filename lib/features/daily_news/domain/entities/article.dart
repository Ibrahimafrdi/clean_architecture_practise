import 'package:equatable/equatable.dart';

class ArticleEntity extends Equatable {
  final int? id;
  final String? title;
  final String? content;
  final String? author;
  final String? urlToImage;
  final String? publishedAt;
  final String? url;
  final String? description;

  const ArticleEntity({
    this.id,
    this.title,
    this.content,
    this.author,
    this.urlToImage,
    this.publishedAt,
    this.url,
    this.description,
  });

  @override
  List<Object?> get props {
    return [
      id,
      title,
      content,
      author,
      urlToImage,
      publishedAt,
      url,
      description,
    ];
  }
}
