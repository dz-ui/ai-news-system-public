import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../core/cache/cache_store.dart';
import '../core/config/app_config.dart';
import '../core/http/api_client.dart';
import '../repositories/articles_repository.dart';
import '../repositories/insights_repository.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(baseUrl: AppConfig.baseUrl);
});

final cacheStoreProvider = Provider<CacheStore>((ref) {
  final box = Hive.box('cache');
  return CacheStore(box);
});

final articlesRepositoryProvider = Provider<ArticlesRepository>((ref) {
  return ArticlesRepository(
    ref.watch(apiClientProvider),
    ref.watch(cacheStoreProvider),
  );
});

final insightsRepositoryProvider = Provider<InsightsRepository>((ref) {
  return InsightsRepository(ref.watch(apiClientProvider));
});
