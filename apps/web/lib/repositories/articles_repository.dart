import '../core/cache/cache_store.dart';
import '../core/http/api_client.dart';
import '../models/article_detail.dart';
import '../models/article_summary.dart';

class ArticlesRepository {
  ArticlesRepository(this._apiClient, this._cacheStore);

  final ApiClient _apiClient;
  final CacheStore _cacheStore;

  Future<List<ArticleSummary>> fetchFeed() async {
    try {
      final response = await _apiClient.getJsonList('/articles');
      final items = response
          .whereType<Map>()
          .map((item) => item.map((key, value) => MapEntry(key.toString(), value)))
          .map(ArticleSummary.fromJson)
          .toList();
      await _cacheStore.saveFeedJson(items.map((item) => item.toJson()).toList());
      return items;
    } catch (_) {
      final cached = _cacheStore.loadFeedJson();
      if (cached != null) {
        return cached.map(ArticleSummary.fromJson).toList();
      }
      rethrow;
    }
  }

  Future<ArticleDetail> fetchArticle(String articleId) async {
    final response = await _apiClient.getJson('/articles/$articleId');
    if (response['found'] == false) {
      throw StateError('Article $articleId not found');
    }
    return ArticleDetail.fromJson(response);
  }
}
