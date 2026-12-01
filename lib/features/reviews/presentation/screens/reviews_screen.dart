import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/section_tile.dart';
import '../providers/reviews_dependencies.dart';

class ReviewsScreen extends ConsumerStatefulWidget {
  const ReviewsScreen({super.key});
  @override
  ConsumerState<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends ConsumerState<ReviewsScreen> {
  final _cutterId = TextEditingController();
  String _queryId = '';
  @override
  void dispose() {
    _cutterId.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reviews = _queryId.isEmpty
        ? null
        : ref.watch(cutterReviewsProvider(_queryId));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionTitle(
          title: 'Cutter reviews',
          subtitle: 'Enter a cutter ID to view public reviews.',
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _cutterId,
                decoration: const InputDecoration(labelText: 'Cutter ID'),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: () => setState(() => _queryId = _cutterId.text.trim()),
              child: const Text('Load'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_queryId.isEmpty)
          const EmptyState(
            title: 'Choose a cutter',
            message: 'Reviews are grouped by cutter.',
            icon: Icons.star_outline,
          )
        else
          AsyncStateView(
            value: reviews!,
            onRetry: () => ref.invalidate(cutterReviewsProvider(_queryId)),
            isEmpty: (page) => page.items.isEmpty,
            empty: const EmptyState(
              title: 'No reviews yet',
              message: 'Completed tickets can receive customer reviews.',
              icon: Icons.rate_review_outlined,
            ),
            data: (page) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.star),
                    title: Text(page.average?.toStringAsFixed(1) ?? '—'),
                    subtitle: Text('${page.count} reviews'),
                  ),
                ),
                for (final review in page.items)
                  Card(
                    child: ListTile(
                      title: Text('${review.rating} / 5'),
                      subtitle: Text(
                        review.comment.isEmpty ? 'No comment' : review.comment,
                      ),
                      trailing: Text(
                        review.createdAt
                                ?.toLocal()
                                .toString()
                                .split(' ')
                                .first ??
                            '',
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
