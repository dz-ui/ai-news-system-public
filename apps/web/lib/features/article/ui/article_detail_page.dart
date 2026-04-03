import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/empty_state_card.dart';
import '../../feedback/ui/feedback_bar.dart';
import '../state/article_controller.dart';

class ArticleDetailPage extends ConsumerWidget {
  const ArticleDetailPage({
    super.key,
    required this.articleId,
  });

  final String articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final article = ref.watch(articleProvider(articleId));
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.go('/'),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text('Article'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: article.when(
              data: (item) {
                final published = DateFormat('MMM d, yyyy • HH:mm').format(
                  item.publishedAt.toLocal(),
                );
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: theme.textTheme.headlineMedium),
                        const SizedBox(height: 12),
                        Text(
                          '${item.source} • $published',
                          style: theme.textTheme.bodyMedium,
                        ),
                        if (item.tags.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              for (final tag in item.tags) Chip(label: Text(tag)),
                            ],
                          ),
                        ],
                        const SizedBox(height: 24),
                        Text(item.body, style: theme.textTheme.bodyLarge),
                        const SizedBox(height: 24),
                        const Divider(height: 1),
                        const SizedBox(height: 18),
                        Text('Reader feedback draft', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 12),
                        FeedbackBar(articleId: item.articleId),
                      ],
                    ),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => EmptyStateCard(
                title: 'Article unavailable',
                message: error.toString(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
