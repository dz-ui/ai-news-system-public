import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/empty_state_card.dart';
import '../../../core/widgets/glass_panel.dart';
import '../state/insight_controller.dart';

class InsightPanel extends ConsumerStatefulWidget {
  const InsightPanel({super.key});

  @override
  ConsumerState<InsightPanel> createState() => _InsightPanelState();
}

class _InsightPanelState extends ConsumerState<InsightPanel> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: 'What are the strongest patterns in today\'s AI tooling news?',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(insightControllerProvider);
    final notifier = ref.read(insightControllerProvider.notifier);
    final theme = Theme.of(context);

    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Signal extraction', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Send a question to the current Python backend and inspect grounded citations.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _controller,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Ask for patterns, comparisons, or retrieval notes.',
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              FilledButton(
                onPressed: state.isLoading
                    ? null
                    : () => notifier.submit(_controller.text),
                child: Text(state.isLoading ? 'Analyzing...' : 'Analyze'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (state.errorMessage != null)
            EmptyStateCard(
              title: 'Insight request failed',
              message: state.errorMessage!,
            )
          else if (state.answer == null)
            const EmptyStateCard(
              title: 'No insight yet',
              message: 'Run a question to inspect grounded answer output from `/ask`.',
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(state.answer!.answer, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 18),
                Text('Citations', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                for (final citation in state.answer!.citations) ...[
                  InkWell(
                    onTap: () => context.go('/article/${citation.articleId}'),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${citation.title} • ${citation.source}',
                            style: theme.textTheme.labelLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(citation.preview, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}
