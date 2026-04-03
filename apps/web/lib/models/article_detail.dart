import 'article_summary.dart';

class ArticleDetail extends ArticleSummary {
  const ArticleDetail({
    required super.articleId,
    required super.title,
    required super.source,
    required super.publishedAt,
    required super.excerpt,
    required super.tags,
    required this.body,
  });

  final String body;

  factory ArticleDetail.fromJson(Map<String, dynamic> json) {
    final body = json['body'] as String? ?? '';
    return ArticleDetail(
      articleId: json['article_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      source: json['source'] as String? ?? '',
      publishedAt: DateTime.tryParse(json['published_at'] as String? ?? '') ?? DateTime.now(),
      excerpt: body.length <= 220 ? body : '${body.substring(0, 220)}...',
      tags: parseTagList(json['tags']),
      body: body,
    );
  }
}
