import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../models/insight_answer.dart';

class InsightState {
  const InsightState({
    this.isLoading = false,
    this.errorMessage,
    this.answer,
  });

  final bool isLoading;
  final String? errorMessage;
  final InsightAnswer? answer;

  InsightState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    InsightAnswer? answer,
  }) {
    return InsightState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      answer: answer ?? this.answer,
    );
  }
}

class InsightController extends StateNotifier<InsightState> {
  InsightController(this._ref) : super(const InsightState());

  final Ref _ref;

  Future<void> submit(String question) async {
    if (question.trim().isEmpty) {
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final answer = await _ref.read(insightsRepositoryProvider).ask(question);
      state = state.copyWith(
        isLoading: false,
        answer: answer,
        clearError: true,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      );
    }
  }
}

final insightControllerProvider =
    StateNotifierProvider<InsightController, InsightState>((ref) {
  return InsightController(ref);
});
