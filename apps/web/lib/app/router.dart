import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/article/ui/article_detail_page.dart';
import '../features/feed/ui/feed_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const FeedPage(),
      ),
      GoRoute(
        path: '/article/:id',
        builder: (context, state) {
          final articleId = state.pathParameters['id'] ?? '';
          return ArticleDetailPage(articleId: articleId);
        },
      ),
    ],
  );
});
