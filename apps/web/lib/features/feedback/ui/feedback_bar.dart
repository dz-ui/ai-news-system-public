import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/feedback_controller.dart';

class FeedbackBar extends ConsumerWidget {
  const FeedbackBar({
    super.key,
    required this.articleId,
  });

  final String articleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedback = ref.watch(feedbackControllerProvider)[articleId];
    final currentValue = feedback?.value;
    final options = const [
      (label: 'Low signal', value: 1),
      (label: 'Useful', value: 2),
      (label: 'High signal', value: 3),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final option in options)
          ChoiceChip(
            label: Text(option.label),
            selected: currentValue == option.value,
            onSelected: (_) {
              ref.read(feedbackControllerProvider.notifier).save(
                    articleId: articleId,
                    label: option.label,
                    value: option.value,
                  );
            },
          ),
      ],
    );
  }
}
