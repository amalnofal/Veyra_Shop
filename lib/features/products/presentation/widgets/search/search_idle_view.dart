import 'package:material_ui/material_ui.dart';

import '../../../../../core/widgets/empty_state.dart';
import 'recent_searches.dart';

class SearchIdleView extends StatelessWidget {
  const SearchIdleView({
    super.key,
    required this.recent,
    required this.onTapTerm,
    required this.onClearAll,
  });

  final List<String> recent;
  final ValueChanged<String> onTapTerm;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    if (recent.isEmpty) {
      return const EmptyState(
        icon: Icons.search_rounded,
        title: 'Find your next favorite',
        message: 'Search products, brands and categories.',
      );
    }
    return RecentSearches(
      terms: recent,
      onTapTerm: onTapTerm,
      onClearAll: onClearAll,
    );
  }
}
