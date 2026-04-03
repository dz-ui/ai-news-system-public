List<String> parseTagList(dynamic raw) {
  if (raw is List) {
    return raw.whereType<String>().toList();
  }
  return const [];
}

class ArticleSummary {
  const ArticleSummary({
    required this.articleId,
    required this.title,
    required this.source,
    required this.publishedAt,
    required this.excerpt,
    required this.tags,
  });

  final String articleId;
  final String title;
  final String source;
  final DateTime publishedAt;
  final String excerpt;
  final List<String> tags;

  factory ArticleSummary.fromJson(Map<String, dynamic> json) {
    return ArticleSummary(
      articleId: json['article_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      source: json['source'] as String? ?? '',
      publishedAt: DateTime.tryParse(json['published_at'] as String? ?? '') ?? DateTime.now(),
      excerpt: json['excerpt'] as String? ?? '',
      tags: parseTagList(json['tags']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'article_id': articleId,
      'title': title,
      'source': source,
      'published_at': publishedAt.toIso8601String(),
      'excerpt': excerpt,
      'tags': tags,
    };
  }
}
