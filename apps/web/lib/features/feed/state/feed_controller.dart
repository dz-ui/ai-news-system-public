import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../models/article_summary.dart';

class FeedState {
  const FeedState({
    this.isLoading = false,
    this.isRefreshing = false,
    this.errorMessage,
    this.query = '',
    this.articles = const [],
  });

  final bool isLoading;
  final bool isRefreshing;
  final String? errorMessage;
  final String query;
  final List<ArticleSummary> articles;

  List<ArticleSummary> get visibleArticles {
    if (query.trim().isEmpty) {
      return articles;
    }

    final normalized = query.trim().toLowerCase();
    return articles.where((article) {
      final haystack = [
        article.title,
        article.source,
        article.excerpt,
        article.tags.join(' '),
      ].join(' ').toLowerCase();
      return haystack.contains(normalized);
    }).toList();
  }

  FeedState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
    String? query,
    List<ArticleSummary>? articles,
  }) {
    return FeedState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      query: query ?? this.query,
      articles: articles ?? this.articles,
    );
  }
}

class FeedController extends StateNotifier<FeedState> {
  FeedController(this._ref) : super(const FeedState());

  final Ref _ref;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final articles = await _ref.read(articlesRepositoryProvider).fetchFeed();
      state = state.copyWith(
        isLoading: false,
        articles: articles,
        clearError: true,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      );
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      final articles = await _ref.read(articlesRepositoryProvider).fetchFeed();
      state = state.copyWith(
        isRefreshing: false,
        articles: articles,
        clearError: true,
      );
    } catch (error) {
      state = state.copyWith(
        isRefreshing: false,
        errorMessage: error.toString(),
      );
    }
  }

  void updateQuery(String query) {
    state = state.copyWith(query: query);
  }
}

final feedControllerProvider =
    StateNotifierProvider<FeedController, FeedState>((ref) {
  final controller = FeedController(ref);
  controller.load();
  return controller;
});
