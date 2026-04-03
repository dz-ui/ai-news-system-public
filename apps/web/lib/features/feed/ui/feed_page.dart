import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/utils/debouncer.dart';
import '../../../core/widgets/empty_state_card.dart';
import '../../../core/widgets/glass_panel.dart';
import '../../../models/article_summary.dart';
import '../../feedback/ui/feedback_bar.dart';
import '../../insights/ui/insight_panel.dart';
import '../state/feed_controller.dart';

class FeedPage extends ConsumerStatefulWidget {
  const FeedPage({super.key});

  @override
  ConsumerState<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends ConsumerState<FeedPage> {
  late final TextEditingController _searchController;
  late final Debouncer _debouncer;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _debouncer = Debouncer(const Duration(milliseconds: 180));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedControllerProvider);
    final notifier = ref.read(feedControllerProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF7FAFF),
              Color(0xFFF3F5F8),
              Color(0xFFEAF0FF),
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 1120;
              final content = [
                _HeroSection(
                  searchController: _searchController,
                  onChanged: (value) => _debouncer.run(() => notifier.updateQuery(value)),
                  onRefresh: notifier.refresh,
                  isRefreshing: state.isRefreshing,
                  visibleCount: state.visibleArticles.length,
                  totalCount: state.articles.length,
                ),
                const SizedBox(height: 24),
                if (wide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 7,
                        child: _FeedList(
                          state: state,
                          onRetry: notifier.load,
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(
                        flex: 5,
                        child: InsightPanel(),
                      ),
                    ],
                  )
                else ...[
                  const InsightPanel(),
                  const SizedBox(height: 20),
                  _FeedList(
                    state: state,
                    onRetry: notifier.load,
                  ),
                ],
              ];

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: wide ? 32 : 18,
                  vertical: 20,
                ),
                child: DefaultTextStyle(
                  style: theme.textTheme.bodyMedium ?? const TextStyle(),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1380),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: content,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.searchController,
    required this.onChanged,
    required this.onRefresh,
    required this.isRefreshing,
    required this.visibleCount,
    required this.totalCount,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onChanged;
  final Future<void> Function() onRefresh;
  final bool isRefreshing;
  final int visibleCount;
  final int totalCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GlassPanel(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.accentSoft,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              'Web MVP • feed + grounded Q&A',
              style: theme.textTheme.labelLarge?.copyWith(color: AppColors.accent),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'AI news feed for readers, with a clean split toward future knowledge extraction.',
            style: theme.textTheme.displaySmall,
          ),
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: Text(
              'This client is wired to the current Python backend. The UI already separates feed reading from signal extraction so the same data later can fan out into a knowledge pipeline.',
              style: theme.textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 360,
                child: TextField(
                  controller: searchController,
                  onChanged: onChanged,
                  decoration: const InputDecoration(
                    hintText: 'Filter by title, source, or tag',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: isRefreshing ? null : onRefresh,
                icon: const Icon(Icons.auto_awesome_rounded),
                label: Text(isRefreshing ? 'Refreshing...' : 'Refresh feed'),
              ),
              _MetricChip(label: 'Visible', value: '$visibleCount'),
              _MetricChip(label: 'Loaded', value: '$totalCount'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          const SizedBox(width: 10),
          Text(value, style: theme.textTheme.labelLarge),
        ],
      ),
    );
  }
}

class _FeedList extends StatelessWidget {
  const _FeedList({
    required this.state,
    required this.onRetry,
  });

  final FeedState state;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.articles.isEmpty) {
      return const _LoadingList();
    }

    if (state.errorMessage != null && state.articles.isEmpty) {
      return EmptyStateCard(
        title: 'Feed is unavailable',
        message: state.errorMessage!,
        action: FilledButton(
          onPressed: onRetry,
          child: const Text('Retry'),
        ),
      );
    }

    if (state.visibleArticles.isEmpty) {
      return const EmptyStateCard(
        title: 'No matching articles',
        message: 'Adjust the filter or refresh the feed to widen the current view.',
      );
    }

    return Column(
      children: [
        for (final article in state.visibleArticles) ...[
          _ArticleCard(article: article),
          const SizedBox(height: 18),
        ],
      ],
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.article});

  final ArticleSummary article;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final published = DateFormat('MMM d, HH:mm').format(article.publishedAt.toLocal());

    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () => context.go('/article/${article.articleId}'),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.accentSoft,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(article.source, style: theme.textTheme.labelLarge),
                  ),
                  Text(published, style: theme.textTheme.bodyMedium),
                ],
              ),
              const SizedBox(height: 16),
              Text(article.title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              Text(article.excerpt, style: theme.textTheme.bodyLarge),
              if (article.tags.isNotEmpty) ...[
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final tag in article.tags) Chip(label: Text(tag)),
                  ],
                ),
              ],
              const SizedBox(height: 18),
              const Divider(height: 1),
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: Text(
                      'Local feedback draft',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: FeedbackBar(articleId: article.articleId),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingList extends StatelessWidget {
  const _LoadingList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        3,
        (_) => Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Card(
            child: SizedBox(
              height: 190,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    LinearProgressIndicator(),
                    SizedBox(height: 18),
                    LinearProgressIndicator(),
                    SizedBox(height: 12),
                    LinearProgressIndicator(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
