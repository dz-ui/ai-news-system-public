import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/article_feedback.dart';

class FeedbackController extends StateNotifier<Map<String, ArticleFeedback>> {
  FeedbackController() : super(const {});

  void save({
    required String articleId,
    required String label,
    required int value,
  }) {
    state = {
      ...state,
      articleId: ArticleFeedback(
        articleId: articleId,
        label: label,
        value: value,
      ),
    };
  }
}

final feedbackControllerProvider =
    StateNotifierProvider<FeedbackController, Map<String, ArticleFeedback>>((ref) {
  return FeedbackController();
});
