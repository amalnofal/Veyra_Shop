import 'package:material_ui/material_ui.dart';

import '../../../../../core/widgets/loading_more_indicator.dart';

class LoadMoreFooter extends StatelessWidget {
  const LoadMoreFooter({
    super.key,
    required this.isLoading,
    required this.hasMore,
    required this.onLoadMore,
  });

  final bool isLoading;
  final bool hasMore;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const LoadingMoreIndicator();
    if (!hasMore) return const SizedBox(height: 28);

    // Also covers a short filtered list that is too short to scroll.
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: TextButton(onPressed: onLoadMore, child: const Text('Load more')),
      ),
    );
  }
}
