class ArticleFeedback {
  const ArticleFeedback({
    required this.articleId,
    required this.label,
    required this.value,
  });

  final String articleId;
  final String label;
  final int value;
}
