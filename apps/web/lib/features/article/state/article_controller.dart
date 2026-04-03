import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../models/article_detail.dart';

final articleProvider = FutureProvider.family<ArticleDetail, String>((ref, articleId) {
  return ref.watch(articlesRepositoryProvider).fetchArticle(articleId);
});
