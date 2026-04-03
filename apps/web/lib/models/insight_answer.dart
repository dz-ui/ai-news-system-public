class InsightAnswer {
  const InsightAnswer({
    required this.answer,
    required this.citations,
  });

  final String answer;
  final List<InsightCitation> citations;

  factory InsightAnswer.fromJson(Map<String, dynamic> json) {
    final rawCitations = json['citations'];
    final citations = rawCitations is List
        ? rawCitations
            .whereType<Map>()
            .map(
              (item) => InsightCitation.fromJson(
                item.map((key, value) => MapEntry(key.toString(), value)),
              ),
            )
            .toList()
        : const <InsightCitation>[];

    return InsightAnswer(
      answer: json['answer'] as String? ?? '',
      citations: citations,
    );
  }
}

class InsightCitation {
  const InsightCitation({
    required this.articleId,
    required this.chunkId,
    required this.score,
    required this.preview,
    required this.title,
    required this.source,
  });

  final String articleId;
  final String chunkId;
  final int score;
  final String preview;
  final String title;
  final String source;

  factory InsightCitation.fromJson(Map<String, dynamic> json) {
    return InsightCitation(
      articleId: json['article_id'] as String? ?? '',
      chunkId: json['chunk_id'] as String? ?? '',
      score: json['score'] as int? ?? 0,
      preview: json['preview'] as String? ?? '',
      title: json['title'] as String? ?? '',
      source: json['source'] as String? ?? '',
    );
  }
}
